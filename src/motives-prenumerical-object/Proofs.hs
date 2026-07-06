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
