---
reviewer: codex (gpt-5.5)
type: haskell
paper: polylogarithms-iterated-propagation
date: 2026-07-06T01:56:11Z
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
session id: 019f3523-e013-7c83-8d09-6f1ae4de03f7
--------
user
You are given the Haskell source (all modules of one topic concatenated) accompanying a mathematics paper. Review ONLY this stdin content; do not read other files. Assess: type safety, whether the property/verification/proof functions genuinely test the paper's theorems, missing coverage, idiomatic style. Be concise (<40 lines). End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
-- | Polylogarithms.hs
--
-- Numerical core for Rung II:
--   "Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order".
--
-- Depends only on @base@ (Data.Complex). Provides:
--   * a robust complex dilogarithm 'li2c' (reflection + inversion + accelerated series);
--   * the Bloch--Wigner function 'bw' and the Rogers dilogarithm 'rogers';
--   * residual functions for the weight-two functional identities (reflection, duplication);
--   * all three forms of the five-term relation (Rogers, Bloch--Wigner, cross-ratio);
--   * the double-shuffle consequence  zeta(1,3) = zeta(4)/4 = pi^4/360.
module Polylogarithms
  ( li2c, li2, bw, rogers
  , reflectionResidual, duplicationResidual
  , fiveTermRogers, fiveTermBW, crossRatio, fiveTermCR
  , zeta, zeta13, zeta13Residual
  ) where

import Data.Complex

-- | Complex dilogarithm  Li_2(z) = sum_{k>=1} z^k / k^2, analytically continued.
--   Argument reduction: inversion for |z|>1, reflection for Re(z)>1/2, then a
--   fast-converging power series with early termination.
li2c :: Complex Double -> Complex Double
li2c z
  | magnitude z > 1.0 + 1e-12 =
      let lz = log (negate z)
      in negate (li2c (1 / z)) - (pi * pi / 6 :+ 0) - 0.5 * lz * lz
  | realPart z > 0.5 =
      (pi * pi / 6 :+ 0) - log z * log (1 - z) - li2c (1 - z)
  | otherwise = go 1 z 0
  where
    go :: Int -> Complex Double -> Complex Double -> Complex Double
    go k zk acc
      | k > 200000            = acc
      | magnitude term < 1e-18 = acc + term
      | otherwise             = go (k + 1) (zk * z) (acc + term)
      where term = zk / (fromIntegral (k * k) :+ 0)

-- | Real dilogarithm for real arguments (via the complex one).
li2 :: Double -> Double
li2 x = realPart (li2c (x :+ 0))

-- | Bloch--Wigner function  D(z) = Im Li_2(z) + arg(1 - z) * log|z|.
bw :: Complex Double -> Double
bw z = imagPart (li2c z) + phase (1 - z) * log (magnitude z)

-- | Rogers dilogarithm  L(x) = Li_2(x) + (1/2) log x log(1-x), for x in (0,1).
rogers :: Double -> Double
rogers x = li2 x + 0.5 * log x * log (1 - x)

-- | Residual of the reflection identity  Li_2(x)+Li_2(1-x) = pi^2/6 - log x log(1-x).
reflectionResidual :: Double -> Double
reflectionResidual x =
  li2 x + li2 (1 - x) - (pi * pi / 6 - log x * log (1 - x))

-- | Residual of the duplication identity  Li_2(x^2) = 2 (Li_2(x) + Li_2(-x)).
duplicationResidual :: Double -> Double
duplicationResidual x =
  li2 (x * x) - 2 * (li2 x + li2 (negate x))

-- | Residual of the five-term relation, Rogers form (x,y in (0,1)).
fiveTermRogers :: Double -> Double -> Double
fiveTermRogers x y =
  rogers x + rogers y
    - ( rogers (x * y)
      + rogers (x * (1 - y) / (1 - x * y))
      + rogers (y * (1 - x) / (1 - x * y)) )

-- | Residual of the five-term relation, Bloch--Wigner form.
fiveTermBW :: Complex Double -> Complex Double -> Double
fiveTermBW u v =
  let uv = u * v
      d  = 1 - uv
  in bw u + bw v + bw ((1 - u) / d) + bw d + bw ((1 - v) / d)

-- | Cross-ratio  r(a,b,c,d) = (a-c)(b-d) / (a-d)(b-c)  (paper Rung-I convention).
crossRatio :: Complex Double -> Complex Double -> Complex Double -> Complex Double
           -> Complex Double
crossRatio a b c d = ((a - c) * (b - d)) / ((a - d) * (b - c))

-- | Residual of the five-term relation, cross-ratio form: for five points,
--   sum_{i=0}^{4} (-1)^i D( cross-ratio of the four points omitting z_i ).
fiveTermCR :: [Complex Double] -> Double
fiveTermCR zs =
  sum [ sgn i * bw (cr (omit i zs)) | i <- [0 .. 4] ]
  where
    sgn i     = if even i then 1 else (-1)
    omit i xs = [ x | (j, x) <- zip [0 :: Int ..] xs, j /= i ]
    cr [a, b, c, d] = crossRatio a b c d
    cr _            = error "fiveTermCR: need exactly five points"

-- | Riemann zeta by naive truncation (used only for the exact-value cross-check).
zeta :: Int -> Int -> Double
zeta s n = sum [ 1 / (fromIntegral k) ** fromIntegral s | k <- [1 .. n] ]

-- | Multiple zeta value  zeta(1,3) = sum_{0<m<n} 1/(m * n^3) = sum_n H_{n-1}/n^3,
--   computed in O(n) with a running harmonic number.
zeta13 :: Int -> Double
zeta13 nmax = go 1 0 0
  where
    go :: Int -> Double -> Double -> Double
    go k h acc
      | k > nmax  = acc
      | otherwise = let kk = fromIntegral k
                    in go (k + 1) (h + 1 / kk) (acc + h / (kk * kk * kk))

-- | Residual of the double-shuffle consequence  zeta(1,3) = pi^4/360.
zeta13Residual :: Int -> Double
zeta13Residual nmax = zeta13 nmax - pi ** 4 / 360
-- | Shuffle.hs
--
-- The shuffle product on formal iterated-integral words, and combinatorial
-- certificates of its structural properties (paper Prop. "Shuffle product"):
--   * every shuffle term has weight = sum of the input weights (length-additivity);
--   * the number of shuffle terms of words of lengths m, n is the binomial C(m+n, m).
module Shuffle
  ( shuffle
  , shuffleCount
  , allSameLength
  , binomial
  ) where

-- | All order-preserving interleavings of two words.
shuffle :: [a] -> [a] -> [[a]]
shuffle []       ys       = [ys]
shuffle xs       []       = [xs]
shuffle (x : xs) (y : ys) =
  map (x :) (shuffle xs (y : ys)) ++ map (y :) (shuffle (x : xs) ys)

-- | Number of shuffle terms.
shuffleCount :: [a] -> [b] -> Int
shuffleCount xs ys = length (shuffle (map (const ()) xs) (map (const ()) ys))

-- | True iff every word in the list has the given length (weight-additivity check).
allSameLength :: Int -> [[a]] -> Bool
allSameLength n = all ((== n) . length)

-- | Binomial coefficient C(n, k).
binomial :: Int -> Int -> Int
binomial n k
  | k < 0 || k > n = 0
  | otherwise      = product [n - k + 1 .. n] `div` product [1 .. k]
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

- `li2c` is not a reliable theorem oracle. The inversion/reflection formulas depend on branch choices for complex logarithms; no branch-cut/domain guard or independent implementation is used, so the residuals can pass because both sides share the same analytic-continuation assumptions.
- Several “proof” checks are sampled numerical smoke tests, not genuine verification of the paper’s theorems. `reflectionResidual`, `duplicationResidual`, Rogers five-term, BW five-term, and cross-ratio five-term only test bounded random subsets with tolerances.
- `fiveTermCR :: [Complex Double] -> Double` is partial. Lists other than length 5 eventually hit `error`; repeated or degenerate points can also create division by zero in `crossRatio`.
- Domain constraints are documented but not encoded: `rogers` requires `x in (0,1)`, `bw` is problematic at `z=0`, and `crossRatio` requires distinct/nondegenerate points.
- The five-term BW formula looks suspect as written: using `bw d` for `d = 1 - uv` is not obviously one of the standard five-term arguments, and there is no derivation or independent reference check.
- `fiveTermRogers` is tested only on `y = 0.31 + 0.4*x`, not over independent `(x,y)` samples, so coverage is weak.
- `zeta13Residual 2000000` checks a slow convergent truncation against `pi^4/360`; it is numerical evidence only, not a double-shuffle proof. Tail bounds are not estimated.
- Shuffle tests use one fixed pair of words. They do not cover edge cases, multiple lengths, duplicate-symbol behavior, or larger cases where count/length properties might fail.
- Style is generally readable and `base`-only, but `shuffleCount` materializes all shuffles just to count them, and `binomial`/shuffle counts use `Int`, making overflow easy.
- Good: the code is mostly simple, deterministic, and explicit about tolerances; the PRNG makes reports reproducible.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
22,313
Findings:

- `li2c` is not a reliable theorem oracle. The inversion/reflection formulas depend on branch choices for complex logarithms; no branch-cut/domain guard or independent implementation is used, so the residuals can pass because both sides share the same analytic-continuation assumptions.
- Several “proof” checks are sampled numerical smoke tests, not genuine verification of the paper’s theorems. `reflectionResidual`, `duplicationResidual`, Rogers five-term, BW five-term, and cross-ratio five-term only test bounded random subsets with tolerances.
- `fiveTermCR :: [Complex Double] -> Double` is partial. Lists other than length 5 eventually hit `error`; repeated or degenerate points can also create division by zero in `crossRatio`.
- Domain constraints are documented but not encoded: `rogers` requires `x in (0,1)`, `bw` is problematic at `z=0`, and `crossRatio` requires distinct/nondegenerate points.
- The five-term BW formula looks suspect as written: using `bw d` for `d = 1 - uv` is not obviously one of the standard five-term arguments, and there is no derivation or independent reference check.
- `fiveTermRogers` is tested only on `y = 0.31 + 0.4*x`, not over independent `(x,y)` samples, so coverage is weak.
- `zeta13Residual 2000000` checks a slow convergent truncation against `pi^4/360`; it is numerical evidence only, not a double-shuffle proof. Tail bounds are not estimated.
- Shuffle tests use one fixed pair of words. They do not cover edge cases, multiple lengths, duplicate-symbol behavior, or larger cases where count/length properties might fail.
- Style is generally readable and `base`-only, but `shuffleCount` materializes all shuffles just to count them, and `binomial`/shuffle counts use `Int`, making overflow easy.
- Good: the code is mostly simple, deterministic, and explicit about tolerances; the PRNG makes reports reproducible.

VERDICT: NEEDS_FIX
