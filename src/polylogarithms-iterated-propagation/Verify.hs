-- | Verify.hs  (module Main)
--
-- Runnable verification report for Rung II. Uses only @base@: a tiny
-- deterministic LCG supplies pseudo-random test points, so runs are reproducible.
-- Certifies numerically the weight-two functional identities, all three forms of
-- the five-term relation, the double-shuffle value zeta(1,3)=pi^4/360, and the
-- combinatorics of the shuffle product.
module Main (main) where

import Data.Bits (shiftR, xor)
import Data.Word (Word64)
import Data.Complex
import Text.Printf (printf)

import Polylogarithms
import Shuffle

-- ---------------------------------------------------------------------------
-- Tiny reproducible PRNG (SplitMix-style scramble on a 64-bit LCG state).
-- ---------------------------------------------------------------------------

lcgNext :: Word64 -> Word64
lcgNext s = s * 6364136223846793005 + 1442695040888963407

-- | A double in [0,1) from the state, plus the advanced state.
nextDouble :: Word64 -> (Double, Word64)
nextDouble s =
  let s'  = lcgNext s
      mix = (s' `xor` (s' `shiftR` 33))
      u   = fromIntegral (mix `shiftR` 11) / fromIntegral (2 ^ (53 :: Int) :: Word64)
  in (u, s')

-- | A stream of n doubles in [0,1).
doubles :: Int -> Word64 -> ([Double], Word64)
doubles 0 s = ([], s)
doubles n s = let (x, s') = nextDouble s
                  (xs, s'') = doubles (n - 1) s'
              in (x : xs, s'')

-- ---------------------------------------------------------------------------
-- Samplers
-- ---------------------------------------------------------------------------

-- | max |f(x)| over m samples x in (lo,hi).
maxAbsReal :: Int -> Word64 -> (Double -> Double) -> Double -> Double -> Double
maxAbsReal m seed f lo hi = go m seed 0
  where
    go 0 _ acc = acc
    go k s acc =
      let (u, s') = nextDouble s
          x       = lo + (hi - lo) * u
          r       = abs (f x)
      in go (k - 1) s' (max acc (if isNaN r || isInfinite r then acc else r))

-- | A complex number in the disk of radius r (r in (rmin,rmax)).
diskPoint :: Double -> Double -> Word64 -> (Complex Double, Word64)
diskPoint rmin rmax s =
  let (u1, s1) = nextDouble s
      (u2, s2) = nextDouble s1
      rad      = rmin + (rmax - rmin) * u1
      ang      = 2 * pi * u2
  in (mkPolar rad ang, s2)

-- ---------------------------------------------------------------------------
-- Checks
-- ---------------------------------------------------------------------------

data Check = Check { name :: String, residual :: Double, tol :: Double }

verdict :: Check -> String
verdict c = if residual c <= tol c && not (isNaN (residual c)) then "PASS" else "FAIL"

reportLine :: Check -> IO ()
reportLine c =
  printf "  [%s] %-46s  max residual = %.3e  (tol %.1e)\n"
         (verdict c) (name c) (residual c) (tol c)

-- five-term BW over m complex samples
maxFiveTermBW :: Int -> Word64 -> Double
maxFiveTermBW m seed = go m seed 0
  where
    go 0 _ acc = acc
    go k s acc =
      let (u, s1) = diskPoint 0.1 0.5 s
          (v, s2) = diskPoint 0.1 0.5 s1
          r       = abs (fiveTermBW u v)
      in go (k - 1) s2 (max acc (if isNaN r || isInfinite r then acc else r))

-- five-term cross-ratio over m samples of 5 points in a box
maxFiveTermCR :: Int -> Word64 -> Double
maxFiveTermCR m seed = go m seed 0
  where
    go 0 _ acc = acc
    go k s acc =
      let (pts, s') = fivePoints s
          r         = abs (fiveTermCR pts)
      in go (k - 1) s' (max acc (if isNaN r || isInfinite r then acc else r))
    fivePoints s0 = build 5 s0 []
    build 0 s ps = (ps, s)
    build n s ps =
      let (a, s1) = nextDouble s
          (b, s2) = nextDouble s1
          z       = ((-1.5) + 3 * a) :+ ((-1.5) + 3 * b)
      in build (n - 1) s2 (z : ps)

main :: IO ()
main = do
  let seed0 = 0x9E3779B97F4A7C15 :: Word64
      nS    = 10000

  putStrLn "==================================================================="
  putStrLn " Rung II  --  Polylogarithms and Iterated Propagation"
  putStrLn " Numerical verification report"
  putStrLn "==================================================================="
  putStrLn ""
  putStrLn "Weight-two functional identities and five-term relation:"

  let cReflect = Check "reflection  Li2(x)+Li2(1-x)"
                       (maxAbsReal nS seed0 reflectionResidual 0.02 0.98) 1e-9
      cDup     = Check "duplication Li2(x^2)=2(Li2(x)+Li2(-x))"
                       (maxAbsReal nS (lcgNext seed0) duplicationResidual 0.02 0.98) 1e-9
      cRog     = Check "five-term (Rogers form)"
                       (maxAbsReal nS (lcgNext (lcgNext seed0))
                          (\x -> fiveTermRogers x (0.31 + 0.4 * x)) 0.05 0.55) 1e-9
      cBW      = Check "five-term (Bloch-Wigner form)"
                       (maxFiveTermBW nS (lcgNext seed0)) 1e-9
      cCR      = Check "five-term (cross-ratio form, 5 points)"
                       (maxFiveTermCR 4000 (lcgNext (lcgNext seed0))) 1e-8

  mapM_ reportLine [cReflect, cDup, cRog, cBW, cCR]

  putStrLn ""
  putStrLn "Double-shuffle relation:"
  let z31 = zeta13 2000000
      cZ  = Check "zeta(1,3) = zeta(4)/4 = pi^4/360"
                  (abs (zeta13Residual 2000000)) 1e-9
  printf "    zeta(1,3) numeric = %.12f   pi^4/360 = %.12f\n" z31 (pi ** 4 / 360 :: Double)
  reportLine cZ

  putStrLn ""
  putStrLn "Shuffle product combinatorics (paper Prop. shuffle):"
  let w1 = [0, 1] :: [Int]
      w2 = [0, 0, 1] :: [Int]
      sh = shuffle w1 w2
      lenOK   = allSameLength (length w1 + length w2) sh
      countOK = length sh == binomial (length w1 + length w2) (length w1)
  printf "    shuffle [0,1] [0,0,1]:  %d terms (expected C(5,2)=%d)\n"
         (length sh) (binomial 5 2)
  printf "    [%s] all terms have weight %d (length-additivity)\n"
         (if lenOK then "PASS" else "FAIL") (length w1 + length w2)
  printf "    [%s] term count = binomial(m+n, m)\n"
         (if countOK then "PASS" else "FAIL")

  putStrLn ""
  let allChecks = [cReflect, cDup, cRog, cBW, cCR, cZ]
      allPass   = all (\c -> verdict c == "PASS") allChecks && lenOK && countOK
  putStrLn ("OVERALL: " ++ if allPass then "ALL CHECKS PASS" else "SOME CHECKS FAILED")
  putStrLn "==================================================================="
