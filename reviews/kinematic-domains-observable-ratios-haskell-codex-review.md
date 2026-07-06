---
reviewer: codex (gpt-5.5)
type: haskell
paper: kinematic-domains-observable-ratios
date: 2026-07-06T01:55:45Z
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
session id: 019f3523-7a8a-7483-b143-3f1469579754
--------
user
You are given the Haskell source (all modules of one topic concatenated) accompanying a mathematics paper. Review ONLY this stdin content; do not read other files. Assess: type safety, whether the property/verification/proof functions genuinely test the paper's theorems, missing coverage, idiomatic style. Be concise (<40 lines). End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : CrossRatio
-- Description : Fields, the projective line, Möbius transformations, and the cross-ratio.
--
-- This module formalizes the core objects of Rung I of the modular library
-- ("Kinematic Domains and Observable Ratios"). It is field-generic: every
-- construction works over an arbitrary field, modelled by the 'Fractional'
-- class, and is instantiated at 'Rational' for exact arithmetic in the demos.
--
-- The key results demonstrated downstream (see "Main"):
--
--   * Proposition 4.1 — Möbius invariance of the cross-ratio.
--   * Theorem 4.2      — the cross-ratio trivializes M_{0,4}: every ordered
--                        4-tuple of distinct points is PGL_2-equivalent to
--                        (lambda, 1, 0, infinity) with lambda the cross-ratio.
--   * Lemma 4.5        — PGL_2 acts simply transitively on ordered triples.
--   * Lemma (anharmonic) — the six-element anharmonic orbit of a cross-ratio.
module CrossRatio
  ( -- * The projective line P^1(F)
    Vec
  , finite
  , infinity
  , toAffine
  , Affine(..)
    -- * 2x2 determinants and the Möbius group PGL_2(F)
  , det2
  , Mobius(..)
  , idMobius
  , applyMobius
  , composeMobius
    -- * The cross-ratio
  , crossRatio
    -- * Möbius maps from frames (Lemma 4.5)
  , mobiusSendingTripleTo10Inf
    -- * The anharmonic group (Lemma, six values)
  , anharmonicOrbit
  , isHarmonic
  ) where

import Data.List (nub)

-- | A point of the projective line P^1(F) in homogeneous coordinates:
-- @(a, b)@ represents @a\/b@, with @(1,0)@ the point at infinity.
type Vec a = (a, a)

-- | The finite point @x@, i.e. homogeneous @(x, 1)@.
finite :: Num a => a -> Vec a
finite x = (x, 1)

-- | The point at infinity, homogeneous @(1, 0)@.
infinity :: Num a => Vec a
infinity = (1, 0)

-- | Affine reading of a projective point: either a field element or infinity.
data Affine a = Pt a | Inf
  deriving (Eq)

instance (Eq a, Show a) => Show (Affine a) where
  show Inf    = "infinity"
  show (Pt x) = show x

-- | Convert a homogeneous point to its affine reading.
toAffine :: (Eq a, Fractional a) => Vec a -> Affine a
toAffine (p, q)
  | q == 0    = Inf
  | otherwise = Pt (p / q)

-- | The 2x2 determinant of two column vectors,
-- @det2 (a,b) (c,d) = a*d - b*c@. This is the homogeneous incarnation of the
-- difference @x_i - x_j@: for finite points @det2 (x_i,1) (x_j,1) = x_i - x_j@.
det2 :: Num a => Vec a -> Vec a -> a
det2 (a, b) (c, d) = a * d - b * c

-- | A Möbius (fractional linear) transformation, stored as the matrix
-- @[[a,b],[c,d]]@ acting projectively. Represents an element of PGL_2(F)
-- (the overall scale is irrelevant to the projective action).
data Mobius a = Mobius a a a a
  deriving (Eq, Show)

-- | The identity Möbius transformation.
idMobius :: Num a => Mobius a
idMobius = Mobius 1 0 0 1

-- | Act by a Möbius transformation on a homogeneous point:
-- @(p,q) |-> (a*p + b*q, c*p + d*q)@.
applyMobius :: Num a => Mobius a -> Vec a -> Vec a
applyMobius (Mobius a b c d) (p, q) = (a * p + b * q, c * p + d * q)

-- | Compose two Möbius transformations (matrix product).
composeMobius :: Num a => Mobius a -> Mobius a -> Mobius a
composeMobius (Mobius a b c d) (Mobius e f g h) =
  Mobius (a * e + b * g) (a * f + b * h)
         (c * e + d * g) (c * f + d * h)

-- | The cross-ratio r(x1,x2,x3,x4) = (x1-x3)(x2-x4) / ((x1-x4)(x2-x3)),
-- computed in homogeneous coordinates so that the point at infinity needs no
-- special case (the denominators @b_i@ cancel identically):
--
-- @r = det2(x1,x3) * det2(x2,x4) / ( det2(x1,x4) * det2(x2,x3) )@.
--
-- Returns the value as an 'Affine' so that degenerate (coincident-point)
-- inputs yield 'Inf' rather than a division error.
crossRatio :: (Eq a, Fractional a) => Vec a -> Vec a -> Vec a -> Vec a -> Affine a
crossRatio x1 x2 x3 x4 =
  let num = det2 x1 x3 * det2 x2 x4
      den = det2 x1 x4 * det2 x2 x3
  in if den == 0 then Inf else Pt (num / den)

-- | The unique Möbius transformation sending an ordered triple of distinct
-- points @(y2, y3, y4)@ to @(1, 0, infinity)@ (the normalization used in the
-- proof of Theorem 4.2). Construction: build the frame matrix
-- @A = [ lambda*y4 | mu*y3 ]@ with @y2 = lambda*y4 + mu*y3@, whose inverse
-- sends @y4 -> infinity, y3 -> 0, y2 -> 1@.
mobiusSendingTripleTo10Inf
  :: (Eq a, Fractional a)
  => Vec a -> Vec a -> Vec a -> Mobius a
mobiusSendingTripleTo10Inf y2 y3 y4 =
  let p1 = y4                       -- goes to infinity
      p2 = y3                       -- goes to 0
      p3 = y2                       -- goes to 1
      denom = det2 p1 p2            -- nonzero since y3, y4 distinct
      lam   = det2 p3 p2 / denom    -- Cramer: p3 = lam*p1 + mu*p2
      mu    = det2 p1 p3 / denom
      (c1x, c1y) = (lam * fst p1, lam * snd p1)
      (c2x, c2y) = (mu  * fst p2, mu  * snd p2)
      -- A = [[c1x, c2x], [c1y, c2y]]; invert (drop the 1/det scale: PGL_2).
  in Mobius c2y (negate c2x) (negate c1y) c1x

-- | The anharmonic orbit of a cross-ratio value @r@: the (at most six) values
-- produced by reordering the four points,
-- @{ r, 1/r, 1-r, 1/(1-r), r/(r-1), (r-1)/r }@.
-- Duplicate values (harmonic / equianharmonic points) are removed.
anharmonicOrbit :: (Eq a, Fractional a) => a -> [a]
anharmonicOrbit r =
  nub [ r
      , 1 / r
      , 1 - r
      , 1 / (1 - r)
      , r / (r - 1)
      , (r - 1) / r
      ]

-- | A cross-ratio value is /harmonic/ when its anharmonic orbit collapses to
-- three elements, i.e. @r in {-1, 2, 1/2}@.
isHarmonic :: (Eq a, Fractional a) => a -> Bool
isHarmonic r = length (anharmonicOrbit r) == 3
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
-- |
-- Module      : Moduli
-- Description : Configuration spaces Conf_n(P^1) = M_{0,n} and their combinatorics.
--
-- Supporting abstractions for Rung I: the moduli space of @n@ ordered marked
-- points on the projective line modulo PGL_2, its dimension @n-3@, the
-- simplicial cross-ratio coordinates, and the boundary combinatorics of the
-- Deligne--Mumford compactification (factorization channels).
module Moduli
  ( moduliDimension
  , simplicialCoordinateSpec
  , boundaryDivisors
  , boundaryDivisorCount
  ) where

import Data.List (sort, subsequences)

-- | Dimension of M_{0,n} = Conf_n(P^1): @n - 3@ for @n >= 3@ (fixing three of
-- the marked points to @(0,1,infinity)@ via the simply-transitive PGL_2 action).
moduliDimension :: Int -> Int
moduliDimension n = n - 3

-- | The simplicial coordinate system on M_{0,n}: after fixing
-- @(x1,x2,x3) = (?,1,0)@ / infinity, the free points @x_4,...,x_n@ are recorded
-- by the @n-3@ cross-ratios @u_i = r(x_i, x_1, x_2, x_3)@. This returns the
-- index tuples @(i,1,2,3)@ naming those coordinate cross-ratios.
simplicialCoordinateSpec :: Int -> [(Int, Int, Int, Int)]
simplicialCoordinateSpec n = [ (i, 1, 2, 3) | i <- [4 .. n] ]

-- | Boundary divisors of the Deligne--Mumford compactification
-- \\(\\overline{M}_{0,n}\\): stable partitions of the @n@ marked points into two
-- clusters each of size @>= 2@. Each corresponds to a factorization channel
-- (a bubbling-off of the genus-zero curve). We enumerate the unordered
-- partitions @{S, complement S}@ with @|S| >= 2@ and @|complement S| >= 2@,
-- canonicalizing so that the marked point @1@ lies in the first block.
boundaryDivisors :: Int -> [([Int], [Int])]
boundaryDivisors n =
  let pts = [1 .. n]
      cand = [ (sort s, sort (filter (`notElem` s) pts))
             | s <- subsequences pts
             , 1 `elem` s                     -- canonical representative
             , length s >= 2
             , length pts - length s >= 2
             ]
  in cand

-- | The number of boundary divisors of \\(\\overline{M}_{0,n}\\). For @n = 5@
-- this is @10@ (the pentagon of the del Pezzo surface of degree 5), matching
-- the ten ways to split five points into a pair and a triple.
boundaryDivisorCount :: Int -> Int
boundaryDivisorCount = length . boundaryDivisors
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

- `Vec a = (a,a)` and `Mobius a` do not enforce projective invariants: `(0,0)` is allowed, and singular Möbius matrices are allowed. This is not type-safe as a model of `P^1` or `PGL_2`.
- `Fractional` is too weak as a “field” abstraction. It permits `Float`/`Double` with rounding, `NaN`, and dubious `Eq`; exact theorem checks only make sense for `Rational` or a stronger field wrapper.
- `crossRatio` returns `Inf` when the denominator is zero, but that conflates a valid infinite cross-ratio with degenerate/coincident inputs. It does not reject invalid or repeated points.
- `anharmonicOrbit` is partial for `r == 0` or `r == 1`; over `Rational` this can throw division-by-zero. The paper’s domain excludes those values, but the function type does not.
- `mobiusSendingTripleTo10Inf` assumes distinct points and nonzero determinant, but this is unchecked; invalid triples can crash or produce meaningless transforms.
- The “proofs” in `Main` are only example-based demonstrations over a few `Rational` inputs. They do not genuinely verify Proposition 4.1, Theorem 4.2, or Lemma 4.5 universally.
- Simple transitivity is not really tested: the code only checks one normalization map, not uniqueness or mapping between arbitrary ordered triples.
- Moduli coverage is shallow: `moduliDimension` accepts `n < 3` and returns negative dimensions; boundary divisor counts are spot-checked only for `n=4,5`.
- Idiomatically, this would benefit from smart constructors/newtypes for normalized projective points and nonsingular Möbius maps, plus `Either`/`Maybe` for invalid inputs instead of silent `Inf` or partial division.
- Positive: the core determinant formula and the checked examples appear consistent for the chosen nondegenerate `Rational` cases.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
22,956
Findings:

- `Vec a = (a,a)` and `Mobius a` do not enforce projective invariants: `(0,0)` is allowed, and singular Möbius matrices are allowed. This is not type-safe as a model of `P^1` or `PGL_2`.
- `Fractional` is too weak as a “field” abstraction. It permits `Float`/`Double` with rounding, `NaN`, and dubious `Eq`; exact theorem checks only make sense for `Rational` or a stronger field wrapper.
- `crossRatio` returns `Inf` when the denominator is zero, but that conflates a valid infinite cross-ratio with degenerate/coincident inputs. It does not reject invalid or repeated points.
- `anharmonicOrbit` is partial for `r == 0` or `r == 1`; over `Rational` this can throw division-by-zero. The paper’s domain excludes those values, but the function type does not.
- `mobiusSendingTripleTo10Inf` assumes distinct points and nonzero determinant, but this is unchecked; invalid triples can crash or produce meaningless transforms.
- The “proofs” in `Main` are only example-based demonstrations over a few `Rational` inputs. They do not genuinely verify Proposition 4.1, Theorem 4.2, or Lemma 4.5 universally.
- Simple transitivity is not really tested: the code only checks one normalization map, not uniqueness or mapping between arbitrary ordered triples.
- Moduli coverage is shallow: `moduliDimension` accepts `n < 3` and returns negative dimensions; boundary divisor counts are spot-checked only for `n=4,5`.
- Idiomatically, this would benefit from smart constructors/newtypes for normalized projective points and nonsingular Möbius maps, plus `Either`/`Maybe` for invalid inputs instead of silent `Inf` or partial division.
- Positive: the core determinant formula and the checked examples appear consistent for the chosen nondegenerate `Rational` cases.

VERDICT: NEEDS_FIX
