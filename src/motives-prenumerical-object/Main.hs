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
