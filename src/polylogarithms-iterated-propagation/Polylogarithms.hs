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
