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
