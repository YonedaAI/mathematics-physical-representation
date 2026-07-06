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
