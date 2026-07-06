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
