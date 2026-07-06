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
