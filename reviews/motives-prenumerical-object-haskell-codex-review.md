---
reviewer: codex (gpt-5.5)
type: haskell
paper: motives-prenumerical-object
date: 2026-07-06T01:56:38Z
---

Reading additional input from stdin...
OpenAI Codex v0.142.5
--------
workdir: /Users/mlong/Documents/Development/mathematics-physical-representation
model: gpt-5.5
provider: openai
approval: never
sandbox: danger-full-access
reasoning effort: xhigh
reasoning summaries: none
session id: 019f3524-4877-7b70-968a-48ce4b012576
--------
user
You are given the Haskell source (all modules of one topic concatenated) accompanying a mathematics paper. Review ONLY this stdin content; do not read other files. Assess: type safety, whether the property/verification/proof functions genuinely test the paper's theorems, missing coverage, idiomatic style. Be concise (<40 lines). End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
{-|
Module      : Core
Description : Core structures for "Motives as the Pre-Numerical Object"
Copyright   : (c) Matthew Long, 2026
License     : MIT
Maintainer  : matthew@yonedaai.com
Stability   : experimental

Executable models of the structural facts used in the paper
/Motives as the Pre-Numerical Object: Betti, de Rham, and Hodge Realizations
of Physical Information/ (Rung III of the modular library).

The point is not to "compute motives" (impossible in general) but to make the
few genuinely checkable structural statements executable:

  * Tate twists and multiplicativity of the period exponent under tensor
    product  (Definition of Tate twist; Appendix B multiplicativity).
  * The Kummer class map @x |-> log x@ as a homomorphism
    @F^x (x) Q -> Ext^1@, i.e. @log(xy) = log x + log y@ matching the Baer
    sum of extensions  (Proposition "Kummer motive is a classified extension").
  * The lower-triangular unipotent shape of the period matrices of the Kummer
    and dilogarithm motives, with prescribed diagonal twist levels
    (Examples: Kummer motive; dilogarithm motive).
  * Recurrence of constants through a shared submotive
    (Proposition "recurrence via shared motives").

All code is @base@-only so it compiles under @-Wall -Wextra@ with no external
dependencies.
-}
module Core
  ( -- * Weights and Tate twists
    Weight(..)
  , TateTwist(..)
  , unitMotive
  , lefschetz
  , tensorTate
  , periodExponent
    -- * The multiplicative group F^x modelled by prime factorisation
  , Rat
  , mulRat
  , factorize
  , logVector
  , combine
    -- * Kummer classes (Ext^1(Q(0),Q(1)) = F^x (x) Q)
  , KummerClass(..)
  , kummerClass
  , baerSum
    -- * Period matrices
  , PeriodType(..)
  , twistLevel
  , kummerPeriodMatrix
  , dilogPeriodMatrix
  , isLowerTriangular
  , diagonal
  , diagonalExponents
  , triangularDetExponent
    -- * Motives and shared periods
  , Motive(..)
  , periodsOf
  , isSubMotive
  , sharedPeriods
  ) where

import Data.List (sortBy, intersect)

-- ---------------------------------------------------------------------------
-- Weights and Tate twists
-- ---------------------------------------------------------------------------

-- | The weight grading of the library (transcendental depth / loop order).
newtype Weight = Weight Int
  deriving (Eq, Ord, Show)

-- | A Tate twist @Q(n)@, the pure motive with period @(2*pi*i)^n@.
--   The single field is the twist level @n@.
newtype TateTwist = TateTwist Int
  deriving (Eq, Ord, Show)

-- | @Q(0)@, the unit motive (period @1@).
unitMotive :: TateTwist
unitMotive = TateTwist 0

-- | @Q(1)@, the Tate/Lefschetz motive (period @2*pi*i@).
lefschetz :: TateTwist
lefschetz = TateTwist 1

-- | Tensor product of Tate twists adds levels: @Q(m) (x) Q(n) = Q(m+n)@.
tensorTate :: TateTwist -> TateTwist -> TateTwist
tensorTate (TateTwist m) (TateTwist n) = TateTwist (m + n)

-- | The exponent @n@ of @2*pi*i@ in the period @(2*pi*i)^n@ of @Q(n)@.
periodExponent :: TateTwist -> Int
periodExponent (TateTwist n) = n

-- ---------------------------------------------------------------------------
-- The multiplicative group F^x, modelled for F = Q by prime factorisation.
-- An element x in Q^x is a pair (num, den) of positive integers; its image
-- under log in F^x (x) Q is the vector of prime valuations (finite support).
-- ---------------------------------------------------------------------------

-- | A positive rational represented as @(numerator, denominator)@.
type Rat = (Integer, Integer)

-- | Multiplication in @Q^x@ (no reduction needed: valuations handle it).
mulRat :: Rat -> Rat -> Rat
mulRat (a, b) (c, d) = (a * c, b * d)

-- | Prime factorisation of a positive integer as @(prime, exponent)@ pairs.
factorize :: Integer -> [(Integer, Integer)]
factorize n
  | n < 1     = error "factorize: expects a positive integer"
  | otherwise = go 2 n
  where
    go :: Integer -> Integer -> [(Integer, Integer)]
    go _ 1 = []
    go d m
      | d * d > m      = [(m, 1)]
      | m `mod` d == 0 = let (e, m') = strip d m 0 in (d, e) : go (d + 1) m'
      | otherwise      = go (d + 1) m
    strip :: Integer -> Integer -> Integer -> (Integer, Integer)
    strip d m e
      | m `mod` d == 0 = strip d (m `div` d) (e + 1)
      | otherwise      = (e, m)

-- | Image of @x in Q^x@ under @log@ in @F^x (x) Q@: the normalised vector of
--   prime valuations, positive from the numerator and negative from the
--   denominator.
logVector :: Rat -> [(Integer, Integer)]
logVector (num, den) =
  combine (factorize num) (map neg (factorize den))
  where neg (p, e) = (p, negate e)

-- | Add two valuation vectors, dropping zero exponents and sorting by prime.
combine :: [(Integer, Integer)] -> [(Integer, Integer)]
        -> [(Integer, Integer)]
combine xs ys = normalize (xs ++ ys)
  where
    normalize :: [(Integer, Integer)] -> [(Integer, Integer)]
    normalize = sortBy cmpKey . filter ((/= 0) . snd) . foldr ins []
    ins :: (Integer, Integer) -> [(Integer, Integer)] -> [(Integer, Integer)]
    ins (p, e) acc = case lookup p acc of
      Just e' -> (p, e + e') : filter ((/= p) . fst) acc
      Nothing -> (p, e) : acc
    cmpKey :: (Integer, Integer) -> (Integer, Integer) -> Ordering
    cmpKey (a, _) (b, _) = compare a b

-- ---------------------------------------------------------------------------
-- Kummer classes: Ext^1_{MTM(F)}(Q(0), Q(1)) = F^x (x) Q
-- ---------------------------------------------------------------------------

-- | The class in @Ext^1(Q(0),Q(1))@ attached to @x in F^x@, represented by
--   its valuation vector (its period is @log x@).
newtype KummerClass = KummerClass { classVector :: [(Integer, Integer)] }
  deriving (Eq, Show)

-- | The Kummer class of a rational @x@ (the extension whose period is
--   @log x@).
kummerClass :: Rat -> KummerClass
kummerClass = KummerClass . logVector

-- | The Baer sum of extension classes, i.e. the group law on
--   @Ext^1(Q(0),Q(1))@.  Matches multiplication of @x@ under @log@.
baerSum :: KummerClass -> KummerClass -> KummerClass
baerSum (KummerClass u) (KummerClass v) = KummerClass (combine u v)

-- ---------------------------------------------------------------------------
-- Period matrices (symbolic entries)
-- ---------------------------------------------------------------------------

-- | Symbolic type of a period-matrix entry.  We only track enough structure
--   to check triangularity and diagonal twist levels.
data PeriodType
  = PZero                       -- ^ structural zero (above the diagonal)
  | POne                        -- ^ the rational unit (period of @Q(0)@)
  | PTwoPiI Int                 -- ^ @(2*pi*i)^n@ (period of @Q(n)@)
  | PLog Rat                    -- ^ @log x@
  | PLogOneMinus Rat            -- ^ @log(1 - x)@
  | PDilog Rat                  -- ^ @Li_2(x)@
  deriving (Eq, Show)

-- | Twist level of a period entry: the exponent @n@ of @2*pi*i@, so @Q(n)@ has
--   twist level @n@.  (Its motivic/Hodge weight is @-2n@ -- do not conflate the
--   two gradings; see the paper's Remark "two gradings".)
twistLevel :: PeriodType -> Int
twistLevel PZero            = 0
twistLevel POne             = 0
twistLevel (PTwoPiI n)      = n
twistLevel (PLog _)         = 0
twistLevel (PLogOneMinus _) = 0
twistLevel (PDilog _)       = 2

-- | Period matrix of the Kummer motive @H_1(G_m, {1,x})@:
--   @[[1,0],[log x, 2*pi*i]]@.
kummerPeriodMatrix :: Rat -> [[PeriodType]]
kummerPeriodMatrix x =
  [ [ POne    , PZero      ]
  , [ PLog x  , PTwoPiI 1  ]
  ]

-- | Period matrix of the dilogarithm motive: unipotent lower triangular with
--   diagonal @(2*pi*i)^0, (2*pi*i)^1, (2*pi*i)^2@.
dilogPeriodMatrix :: Rat -> [[PeriodType]]
dilogPeriodMatrix x =
  [ [ POne             , PZero      , PZero     ]
  , [ PLogOneMinus x   , PTwoPiI 1  , PZero     ]
  , [ PDilog x         , PLog x     , PTwoPiI 2 ]
  ]

-- | Is every entry strictly above the main diagonal a structural zero?
isLowerTriangular :: [[PeriodType]] -> Bool
isLowerTriangular m =
  and [ isZero (entry i j) | i <- idx, j <- idx, j > i ]
  where
    n      = length m
    idx    = [0 .. n - 1]
    entry i j = (m !! i) !! j
    isZero PZero = True
    isZero _     = False

-- | The main diagonal of a (square) matrix.
diagonal :: [[PeriodType]] -> [PeriodType]
diagonal m = [ (m !! i) !! i | i <- [0 .. length m - 1] ]

-- | Weight exponents down the diagonal (records the twist-level tower of a motive).
diagonalExponents :: [[PeriodType]] -> [Int]
diagonalExponents = map twistLevel . diagonal

-- | Determinant twist-level sum of a triangular matrix: the sum of diagonal
--   twist levels.  For the Kummer matrix this is @1@ (determinant
--   @2*pi*i@, the Legendre-type relation for a weight-one extension).
triangularDetExponent :: [[PeriodType]] -> Int
triangularDetExponent = sum . diagonalExponents

-- ---------------------------------------------------------------------------
-- Motives and shared periods (recurrence of constants)
-- ---------------------------------------------------------------------------

-- | A crude model of a motive as the set of period-generator tags it
--   realises.  Enough to state that a shared submotive forces shared periods.
data Motive = Motive
  { motiveName :: String
  , periodGens :: [String]
  } deriving (Eq, Show)

-- | The period generators realised by a motive.
periodsOf :: Motive -> [String]
periodsOf = periodGens

-- | @N@ is a submotive of @M@ when its period generators are among @M@'s.
isSubMotive :: Motive -> Motive -> Bool
isSubMotive n m = all (`elem` periodGens m) (periodGens n)

-- | Period generators common to two motives (their shared constants).
sharedPeriods :: Motive -> Motive -> [String]
sharedPeriods a b = periodGens a `intersect` periodGens b
{-|
Module      : Main
Description : Demonstrations and verification entry point (Rung III)
Copyright   : (c) Matthew Long, 2026
License     : MIT
Maintainer  : matthew@yonedaai.com
Stability   : experimental

Entry point for the formal companion to
/Motives as the Pre-Numerical Object/.  Prints worked demonstrations
(the Kummer motive, the dilogarithm motive, recurrence through a shared
submotive), then runs the property and equational-reasoning batteries.
Exits non-zero if any verification fails.
-}
module Main (main) where

import Core
import Properties (runAllProperties)
import Proofs (runAllProofs)
import System.Exit (exitFailure, exitSuccess)

-- | Render a valuation vector as a readable "log" expression.
showLog :: [(Integer, Integer)] -> String
showLog [] = "0"
showLog v  = unwords [ show e ++ "*log(" ++ show p ++ ")" | (p, e) <- v ]

demoKummer :: IO ()
demoKummer = do
  putStrLn "--- Demonstration 1: the Kummer motive H_1(G_m,{1,x}) ---"
  let x = (6, 1) :: Rat
  putStrLn $ "  x = 6,  period = log x,  class in F^x (x) Q = "
             ++ showLog (classVector (kummerClass x))
  putStrLn $ "  period matrix (types) = " ++ show (kummerPeriodMatrix x)
  putStrLn $ "  diagonal twist levels = "
             ++ show (diagonalExponents (kummerPeriodMatrix x))
             ++ "   (Q(0) then Q(1))"
  putStrLn $ "  determinant twist-level sum = "
             ++ show (triangularDetExponent (kummerPeriodMatrix x))
             ++ "   (det = 2*pi*i)"
  putStrLn $ "  log(2*3) = log 2 + log 3 ?  "
             ++ show (kummerClass (6, 1)
                      == baerSum (kummerClass (2, 1)) (kummerClass (3, 1)))

demoDilog :: IO ()
demoDilog = do
  putStrLn "--- Demonstration 2: the dilogarithm motive Li_2(x) ---"
  let x = (1, 2) :: Rat
  putStrLn $ "  x = 1/2,  period matrix (types) = "
             ++ show (dilogPeriodMatrix x)
  putStrLn $ "  diagonal twist levels = "
             ++ show (diagonalExponents (dilogPeriodMatrix x))
             ++ "   (twist levels 0,1,2; motivic weights 0,-2,-4)"
  putStrLn $ "  lower triangular (weight-graded anatomy) ?  "
             ++ show (isLowerTriangular (dilogPeriodMatrix x))

demoRecurrence :: IO ()
demoRecurrence = do
  putStrLn "--- Demonstration 3: recurrence through a shared submotive ---"
  let n  = Motive "Q(2)" ["zeta2", "(2pii)^2"]
      m1 = Motive "amplitude A1" (periodGens n ++ ["log2"])
      m2 = Motive "amplitude A2" (periodGens n ++ ["Li3(1/2)"])
  putStrLn $ "  shared submotive N = " ++ motiveName n
  putStrLn $ "  periods of A1 = " ++ show (periodsOf m1)
  putStrLn $ "  periods of A2 = " ++ show (periodsOf m2)
  putStrLn $ "  shared constants = " ++ show (sharedPeriods m1 m2)

main :: IO ()
main = do
  putStrLn "=== Motives as the Pre-Numerical Object: Formal Verification ==="
  putStrLn ""
  demoKummer
  putStrLn ""
  demoDilog
  putStrLn ""
  demoRecurrence
  putStrLn ""
  propsOk  <- runAllProperties
  putStrLn ""
  proofsOk <- runAllProofs
  putStrLn ""
  if propsOk && proofsOk
    then do
      putStrLn "All verifications passed."
      exitSuccess
    else do
      putStrLn "VERIFICATION FAILURES DETECTED."
      exitFailure
{-|
Module      : Proofs
Description : Equational-reasoning checks with executable witnesses
Copyright   : (c) Matthew Long, 2026
License     : MIT
Maintainer  : matthew@yonedaai.com
Stability   : experimental

Executable checks of the key equational derivations of the paper.  Each check
returns @Right ()@ on success or @Left explanation@ on failure at a concrete
witness, so a regression prints exactly where the identity broke.
-}
module Proofs
  ( runAllProofs
  ) where

import Core

-- | @log(xy) = log x + log y@ (the period-level shadow of the Baer sum on
--   @Ext^1(Q(0),Q(1))@).
--
-- Proof:
--   kummerClass (mulRat x y)
-- = { logVector of a product = sum of logVectors }
--   baerSum (kummerClass x) (kummerClass y)
-- QED
proofCheck_logAdd :: Rat -> Rat -> Either String ()
proofCheck_logAdd x y
  | lhs == rhs = Right ()
  | otherwise  = Left $ "log-add failed at x=" ++ show x ++ ", y=" ++ show y
                      ++ ": lhs=" ++ show lhs ++ " rhs=" ++ show rhs
  where
    lhs = kummerClass (mulRat x y)
    rhs = baerSum (kummerClass x) (kummerClass y)

-- | @periodExponent (Q(m) (x) Q(n)) = m + n@ (multiplicativity of periods of
--   Tate twists under tensor product; Appendix B).
proofCheck_tateAdd :: Int -> Int -> Either String ()
proofCheck_tateAdd m n
  | got == m + n = Right ()
  | otherwise    = Left $ "tate-add failed at m=" ++ show m ++ ", n=" ++ show n
                        ++ ": got " ++ show got
  where got = periodExponent (tensorTate (TateTwist m) (TateTwist n))

-- | The Kummer period matrix is unipotent lower triangular with
--   determinant @2*pi*i@ (diagonal twist-level sum 1).
proofCheck_legendre :: Rat -> Either String ()
proofCheck_legendre x
  | isLowerTriangular pm && triangularDetExponent pm == 1 = Right ()
  | otherwise = Left $ "Legendre-type check failed at x=" ++ show x
                     ++ ": det exponent = " ++ show (triangularDetExponent pm)
  where pm = kummerPeriodMatrix x

-- | Run a list of checks over their witness domains, collecting failures.
runChecks :: String -> [Either String ()] -> IO Bool
runChecks name results = do
  let failures = [ e | Left e <- results ]
  if null failures
    then do
      putStrLn $ "  [OK  ] " ++ name
                 ++ " (" ++ show (length results) ++ " witnesses)"
      return True
    else do
      putStrLn $ "  [FAIL] " ++ name
      mapM_ (\e -> putStrLn $ "         " ++ e) failures
      return False

-- | Witness domains.
witnessRats :: [Rat]
witnessRats = [ (a, b) | a <- [1 .. 8], b <- [1 .. 4] ]

witnessLevels :: [Int]
witnessLevels = [-4 .. 4]

-- | The full equational-reasoning battery.
runAllProofs :: IO Bool
runAllProofs = do
  putStrLn "=== Equational Reasoning Proofs ==="
  r1 <- runChecks "log(xy) = log x + log y"
          [ proofCheck_logAdd x y | x <- witnessRats, y <- witnessRats ]
  r2 <- runChecks "period exponent of Q(m) (x) Q(n) = m + n"
          [ proofCheck_tateAdd m n | m <- witnessLevels, n <- witnessLevels ]
  r3 <- runChecks "Kummer matrix triangular, det = 2*pi*i"
          [ proofCheck_legendre x | x <- witnessRats ]
  return (r1 && r2 && r3)
{-|
Module      : Properties
Description : Property checks for the theorems of the paper
Copyright   : (c) Matthew Long, 2026
License     : MIT
Maintainer  : matthew@yonedaai.com
Stability   : experimental

Lightweight, dependency-free property checks (a home-grown stand-in for
QuickCheck, so the suite runs under a bare @base@ install).  Each property
corresponds to a numbered statement in the paper; the sample domains are
finite but broad enough to exercise the structural claim.
-}
module Properties
  ( runAllProperties
  ) where

import Core

-- | Sample twist levels for Tate-multiplicativity checks.
sampleLevels :: [Int]
sampleLevels = [-3 .. 3]

-- | Sample elements of @Q^x@ (numerator, denominator) with positive entries.
sampleRats :: [Rat]
sampleRats =
  [ (2, 1), (3, 1), (6, 1), (4, 3), (9, 2)
  , (5, 1), (10, 1), (7, 4), (12, 5), (1, 1)
  ]

-- | Definition of Tate twist: @period exponent (Q(m) (x) Q(n)) = m + n@.
prop_tateMultiplicative :: Bool
prop_tateMultiplicative =
  and [ periodExponent (tensorTate (TateTwist a) (TateTwist b)) == a + b
      | a <- sampleLevels, b <- sampleLevels ]

-- | Proposition (Kummer motive is a classified extension):
--   the class map @x |-> log x@ is a homomorphism, i.e.
--   @log(xy) = log x + log y@ matches the Baer sum of extensions.
prop_logHomomorphism :: Bool
prop_logHomomorphism =
  and [ kummerClass (mulRat x y) == baerSum (kummerClass x) (kummerClass y)
      | x <- sampleRats, y <- sampleRats ]

-- | The Kummer class of a root of unity (here @x = 1@) is trivial.
prop_kummerUnitTrivial :: Bool
prop_kummerUnitTrivial = kummerClass (1, 1) == KummerClass []

-- | Example (Kummer motive): its period matrix is lower triangular.
prop_kummerTriangular :: Bool
prop_kummerTriangular = all (isLowerTriangular . kummerPeriodMatrix) sampleRats

-- | Example (dilogarithm motive): its period matrix is lower triangular.
prop_dilogTriangular :: Bool
prop_dilogTriangular = all (isLowerTriangular . dilogPeriodMatrix) sampleRats

-- | Kummer diagonal carries twist levels 0,1 (periods (2*pi*i)^0, (2*pi*i)^1).
prop_kummerDiagonal :: Bool
prop_kummerDiagonal =
  all (\x -> diagonalExponents (kummerPeriodMatrix x) == [0, 1]) sampleRats

-- | Dilog diagonal carries twist levels 0,1,2 (motivic weights 0,-2,-4).
prop_dilogDiagonal :: Bool
prop_dilogDiagonal =
  all (\x -> diagonalExponents (dilogPeriodMatrix x) == [0, 1, 2]) sampleRats

-- | Legendre-type: the Kummer period matrix has determinant @2*pi*i@
--   (diagonal twist-level sum 1).
prop_kummerDet :: Bool
prop_kummerDet =
  all (\x -> triangularDetExponent (kummerPeriodMatrix x) == 1) sampleRats

-- | Proposition (recurrence via shared motives): a submotive @N@ shared by two
--   amplitudes forces its constants to appear in both period sets.
prop_recurrence :: Bool
prop_recurrence =
  let n  = Motive "Q(2)" ["zeta2", "(2pii)^2"]
      m1 = Motive "A1" (periodGens n ++ ["log2"])
      m2 = Motive "A2" (periodGens n ++ ["Li3(1/2)"])
  in isSubMotive n m1
     && isSubMotive n m2
     && all (`elem` sharedPeriods m1 m2) (periodGens n)

-- | The full property battery, each tagged with the paper statement it checks.
runAllProperties :: IO Bool
runAllProperties = do
  putStrLn "=== Property Verification ==="
  results <- mapM check
    [ ("Tate twist multiplicativity (period exponent adds)", prop_tateMultiplicative)
    , ("Kummer log-homomorphism  log(xy)=log x+log y (Prop.)", prop_logHomomorphism)
    , ("Kummer class of a unit is trivial", prop_kummerUnitTrivial)
    , ("Kummer period matrix lower triangular (Example)", prop_kummerTriangular)
    , ("Dilog period matrix lower triangular (Example)", prop_dilogTriangular)
    , ("Kummer diagonal twist levels [0,1]", prop_kummerDiagonal)
    , ("Dilog diagonal twist levels [0,1,2]", prop_dilogDiagonal)
    , ("Kummer determinant = 2*pi*i (Legendre-type)", prop_kummerDet)
    , ("Recurrence via shared submotive (Prop.)", prop_recurrence)
    ]
  let passed = length (filter id results)
      total  = length results
  putStrLn $ "  " ++ show passed ++ "/" ++ show total ++ " properties passed"
  return (and results)
  where
    check :: (String, Bool) -> IO Bool
    check (name, ok) = do
      putStrLn $ "  [" ++ (if ok then "OK  " else "FAIL") ++ "] " ++ name
      return ok
</stdin>
warning: Skill descriptions were shortened to fit the 2% skills context budget. Codex can still see every skill, but some descriptions are shorter. Disable unused skills or plugins to leave more room for the rest.
hook: SessionStart
hook: SessionStart
hook: SessionStart
hook: SessionStart
hook: SessionStart Completed
hook: SessionStart Completed
hook: SessionStart Completed
hook: SessionStart Completed
hook: UserPromptSubmit
hook: UserPromptSubmit Completed
codex
Findings:

- `Rat = (Integer,Integer)` is not type-safe. The “positive rational” invariant is only documented; `logVector (0,1)` or negative inputs hit `error` through `factorize`, and zero denominators are not ruled out.
- `factorize` and matrix helpers are partial. `factorize` uses `error`; `isLowerTriangular` and `diagonal` use `!!` and assume square, non-ragged matrices. That weakens the “safe executable model” claim.
- The verification mostly tests the implementation against itself. For example `kummerClass`, `baerSum`, and `mulRat` are all defined via the same valuation-vector machinery, so `log(xy)=log x+log y` checks internal consistency, not an independent theorem model.
- The period-matrix properties are shallow: constructors hard-code lower-triangular matrices and diagonal entries, then tests assert those same shapes. They would not catch mathematical mistakes in the symbolic periods beyond diagonal tags.
- Coverage is finite and hand-picked. There is no generation of reduced/unreduced rationals beyond small positives, no invalid-input behavior, no associativity/identity/inverse laws for the modeled group, and no checks for matrix squareness.
- `twistLevel PLog = 0` and `twistLevel PLogOneMinus = 0` are under-explained; if these are extension periods rather than pure diagonal periods, the model should make that distinction explicit to avoid misleading “weight” assertions.
- `sharedPeriods` uses list intersection, so recurrence is modeled as string-tag overlap rather than a structural submotive relation. The property is essentially tautological because `m1` and `m2` are built by appending `periodGens n`.
- Style is mostly readable and idiomatic for a small `base`-only model, but stronger domain types (`Positive`, normalized rational, square matrix wrapper) and total functions would materially improve it.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
24,398
Findings:

- `Rat = (Integer,Integer)` is not type-safe. The “positive rational” invariant is only documented; `logVector (0,1)` or negative inputs hit `error` through `factorize`, and zero denominators are not ruled out.
- `factorize` and matrix helpers are partial. `factorize` uses `error`; `isLowerTriangular` and `diagonal` use `!!` and assume square, non-ragged matrices. That weakens the “safe executable model” claim.
- The verification mostly tests the implementation against itself. For example `kummerClass`, `baerSum`, and `mulRat` are all defined via the same valuation-vector machinery, so `log(xy)=log x+log y` checks internal consistency, not an independent theorem model.
- The period-matrix properties are shallow: constructors hard-code lower-triangular matrices and diagonal entries, then tests assert those same shapes. They would not catch mathematical mistakes in the symbolic periods beyond diagonal tags.
- Coverage is finite and hand-picked. There is no generation of reduced/unreduced rationals beyond small positives, no invalid-input behavior, no associativity/identity/inverse laws for the modeled group, and no checks for matrix squareness.
- `twistLevel PLog = 0` and `twistLevel PLogOneMinus = 0` are under-explained; if these are extension periods rather than pure diagonal periods, the model should make that distinction explicit to avoid misleading “weight” assertions.
- `sharedPeriods` uses list intersection, so recurrence is modeled as string-tag overlap rather than a structural submotive relation. The property is essentially tautological because `m1` and `m2` are built by appending `periodGens n`.
- Style is mostly readable and idiomatic for a small `base`-only model, but stronger domain types (`Positive`, normalized rational, square matrix wrapper) and total functions would materially improve it.

VERDICT: NEEDS_FIX
