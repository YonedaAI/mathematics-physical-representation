{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Main
-- Description : Runnable demonstrations of the results of Rung I.
--
-- Executes numerical checks of the paper's main claims over the field
-- @F = Rational@ (exact arithmetic), printing each result with a PASS/FAIL tag:
--
--   1. Proposition 4.1  — Möbius invariance of the cross-ratio.
--   2. Example (numeric)— r(3,1,0,infinity) = 3 and its anharmonic orbit.
--   3. Theorem 4.2      — the normalization (x2,x3,x4) |-> (1,0,infinity) sends
--                          x1 to the cross-ratio; M_{0,4} = P^1 \ {0,1,infinity}.
--   4. Lemma 4.5        — simple transitivity on ordered triples.
--   5. Anharmonic group — harmonic orbit collapses to three elements.
--   6. Moduli           — dim M_{0,n} = n-3, boundary-divisor counts.
--
-- Build/run: @runghc Main.hs@ (from this directory), or compile with
-- @ghc -O2 Main.hs@.
module Main (main) where

import Data.Ratio ((%))
import Data.List  (sort)
import Control.Monad (forM_, unless)
import Data.IORef

import CrossRatio
import Moduli

type Q = Rational

-- | A tiny assertion harness that prints a labelled PASS/FAIL and records
-- failures in the shared counter.
check :: IORef Int -> String -> Bool -> IO ()
check failures label ok = do
  putStrLn $ "  [" ++ (if ok then "PASS" else "FAIL") ++ "] " ++ label
  unless ok $ modifyIORef' failures (+ 1)

section :: String -> IO ()
section s = putStrLn ("\n== " ++ s ++ " ==")

-- A finite point of P^1(Q).
q :: Q -> Vec Q
q = finite

main :: IO ()
main = do
  failures <- newIORef (0 :: Int)
  putStrLn "Kinematic Domains and Observable Ratios -- Rung I numerical demonstrations\n"

  ------------------------------------------------------------------
  section "1. Proposition 4.1: Mobius invariance of the cross-ratio"
  let x1 = q 5; x2 = q 2; x3 = q (-3); x4 = q 7
      g  = Mobius 2 1 1 1        -- x |-> (2x+1)/(x+1), det = 1 /= 0
      before = crossRatio x1 x2 x3 x4
      after  = crossRatio (applyMobius g x1) (applyMobius g x2)
                          (applyMobius g x3) (applyMobius g x4)
  putStrLn $ "  cross-ratio before g : " ++ show before
  putStrLn $ "  cross-ratio after  g : " ++ show after
  check failures "invariant under g = (2x+1)/(x+1)" (before == after)
  -- with the point at infinity among the arguments
  let before' = crossRatio (q 5) (q 2) (q (-3)) infinity
      after'  = crossRatio (applyMobius g (q 5)) (applyMobius g (q 2))
                           (applyMobius g (q (-3))) (applyMobius g infinity)
  putStrLn $ "  with infinity: before " ++ show before' ++ ", after " ++ show after'
  check failures "invariant with infinity as an argument" (before' == after')

  ------------------------------------------------------------------
  section "2. Numerical example: r(3,1,0,infinity) and its anharmonic orbit"
  let r0 = crossRatio (q 3) (q 1) (q 0) infinity
  putStrLn $ "  r(3,1,0,infinity) = " ++ show r0
  check failures "cross-ratio equals 3" (r0 == Pt 3)
  let orbit      = sort (anharmonicOrbit (3 :: Q))
      expected   = sort [3, 1 % 3, -2, -1 % 2, 3 % 2, 2 % 3]
  putStrLn $ "  anharmonic orbit  = " ++ show orbit
  check failures "orbit is {3,1/3,-2,-1/2,3/2,2/3}" (orbit == expected)
  check failures "no orbit value equals 0 or 1 (points stay distinct)"
        (all (\v -> v /= 0 && v /= 1) orbit)

  ------------------------------------------------------------------
  section "3. Theorem 4.2: normalization (x2,x3,x4) |-> (1,0,infinity)"
  let a1 = q 5; a2 = q 2; a3 = q (-3); a4 = q 7
      gN = mobiusSendingTripleTo10Inf a2 a3 a4
      im2 = toAffine (applyMobius gN a2)
      im3 = toAffine (applyMobius gN a3)
      im4 = toAffine (applyMobius gN a4)
      lam = toAffine (applyMobius gN a1)
      cr  = crossRatio a1 a2 a3 a4
  putStrLn $ "  g(x2), g(x3), g(x4) = " ++ show im2 ++ ", " ++ show im3 ++ ", " ++ show im4
  putStrLn $ "  g(x1) = " ++ show lam ++ "   cross-ratio = " ++ show cr
  check failures "g sends (x2,x3,x4) to (1,0,infinity)"
        (im2 == Pt 1 && im3 == Pt 0 && im4 == Inf)
  check failures "g(x1) equals the cross-ratio (lambda)" (lam == cr)

  ------------------------------------------------------------------
  section "4. Lemma 4.5: simple transitivity on ordered triples"
  -- Sending (b1,b2,b3) -> (1,0,infinity) then reading back must be consistent:
  let b1 = q 4; b2 = q (-1); b3 = q 9
      h  = mobiusSendingTripleTo10Inf b1 b2 b3
  check failures "h sends the triple to the canonical frame (1,0,infinity)"
        (  toAffine (applyMobius h b1) == Pt 1
        && toAffine (applyMobius h b2) == Pt 0
        && toAffine (applyMobius h b3) == Inf )

  ------------------------------------------------------------------
  section "5. Anharmonic group: the harmonic orbit collapses"
  let harmonicOrbit = sort (anharmonicOrbit (-1 :: Q))
  putStrLn $ "  orbit of r = -1 : " ++ show harmonicOrbit
  check failures "harmonic orbit {-1,2,1/2} has size 3"
        (harmonicOrbit == sort [-1, 2, 1 % 2])
  check failures "isHarmonic (-1) is True" (isHarmonic (-1 :: Q))
  check failures "isHarmonic 3 is False"  (not (isHarmonic (3 :: Q)))

  ------------------------------------------------------------------
  section "6. Moduli spaces M_{0,n}"
  forM_ [4, 5, 6] $ \n ->
    putStrLn $ "  dim M_{0," ++ show n ++ "} = " ++ show (moduliDimension n)
            ++ ",  boundary divisors = " ++ show (boundaryDivisorCount n)
  check failures "dim M_{0,4} = 1"                 (moduliDimension 4 == 1)
  check failures "dim M_{0,5} = 2"                 (moduliDimension 5 == 2)
  check failures "M_{0,4} has 3 boundary divisors" (boundaryDivisorCount 4 == 3)
  check failures "M_{0,5} has 10 boundary divisors (pentagon)"
        (boundaryDivisorCount 5 == 10)

  ------------------------------------------------------------------
  n <- readIORef failures
  putStrLn ""
  if n == 0
    then putStrLn "ALL CHECKS PASSED."
    else putStrLn (show n ++ " CHECK(S) FAILED.") >> error "demonstration failed"
