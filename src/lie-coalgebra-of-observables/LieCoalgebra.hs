{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : LieCoalgebra
-- Description : Core structures for the Goncharov Lie coalgebra of observables.
--
-- This module gives a self-contained, executable model of the algebraic spine of
-- the paper "The Goncharov Lie Coalgebra of Observables: Coproduct, Cobracket,
-- and the Decomposition Law".  It implements:
--
--   * free Q-modules ('Vec') and the antisymmetric wedge ('wedge'),
--   * a connected graded /cofree/ coalgebra on words, with the reduced
--     deconcatenation coproduct 'rcoprod' standing in for Goncharov's reduced
--     coproduct D' (Def. of reduced coproduct; Lemma "no tadpole terms"),
--   * the cobracket 'cobracket' : L -> L /\ L (Definition of the cobracket),
--   * verification harnesses for the paper's structural theorems:
--       - coassociativity of D'            (Lemma, "coassociativity of D'"),
--       - the co-Jacobi source identity     (Theorem "cobracket well-definedness" (b)),
--       - termination of the anatomy tree   (Proposition "termination and primitivity"),
--       - cogeneration by weight-one letters (Theorem "cogeneration").
--
-- Weight = word length = transcendental depth = loop order (the dictionary entry
-- "weight grading  <->  complexity depth").  The single-letter words are the
-- weight-one primitives; everything is cogenerated from them by iterated cobracket.
module LieCoalgebra
  ( -- * Free Q-modules
    Q
  , Vec
  , vzero
  , vsingle
  , vadd
  , vsub
  , vscale
  , vsum
  , vClean
  , vToList
  , vIsZero
    -- * Words = basis of the cofree coalgebra
  , Word'
  , weight
    -- * Wedge (antisymmetric square)
  , wedge
    -- * Coproduct, cobracket, and iteration
  , rcoprod
  , rcoprod3L
  , rcoprod3R
  , cobracket
  , anatomyDepth
    -- * Theorem-verification harnesses
  , coassocHolds
  , coJacobiHolds
  , cogeneratedBy
  ) where

import           Data.Map.Strict (Map)
import qualified Data.Map.Strict as M
import           Data.Ratio (numerator, denominator)

-- | Ground field: the rationals Q (all coalgebras in the paper are over Q).
type Q = Rational

-- | A free Q-module on a basis @b@: a finite formal Q-linear combination of
-- basis elements, stored as a coefficient map with the zero coefficients pruned.
newtype Vec b = Vec (Map b Q)

instance (Ord b, Show b) => Show (Vec b) where
  show (Vec m)
    | M.null m  = "0"
    | otherwise = unwords
        [ sgn c ++ showCoeff (abs c) ++ show b
        | (b, c) <- M.toList m ]
    where
      sgn c   = if c < 0 then "- " else "+ "
      showCoeff c
        | c == 1            = ""
        | denominator c == 1 = show (numerator c) ++ "*"
        | otherwise          = show (numerator c) ++ "/" ++ show (denominator c) ++ "*"

-- | The zero vector.
vzero :: Vec b
vzero = Vec M.empty

-- | A single basis element with coefficient 1.
vsingle :: b -> Vec b
vsingle b = Vec (M.singleton b 1)

-- | Addition of formal combinations (with automatic pruning of zeros).
vadd :: Ord b => Vec b -> Vec b -> Vec b
vadd (Vec a) (Vec b) = vClean (Vec (M.unionWith (+) a b))

-- | Subtraction.
vsub :: Ord b => Vec b -> Vec b -> Vec b
vsub a b = vadd a (vscale (-1) b)

-- | Scalar multiplication.
vscale :: Ord b => Q -> Vec b -> Vec b
vscale 0 _        = vzero
vscale k (Vec a)  = Vec (M.map (* k) a)

-- | Sum of a list of vectors.
vsum :: Ord b => [Vec b] -> Vec b
vsum = foldr vadd vzero

-- | Drop basis elements whose coefficient has collapsed to 0.
vClean :: Ord b => Vec b -> Vec b
vClean (Vec a) = Vec (M.filter (/= 0) a)

-- | The support of a vector as an association list.
vToList :: Vec b -> [(b, Q)]
vToList (Vec a) = M.toList a

-- | Is this the zero vector (after pruning)?
vIsZero :: Ord b => Vec b -> Bool
vIsZero v = case vClean v of Vec a -> M.null a

-- ---------------------------------------------------------------------------
-- Words: the basis of the connected graded cofree coalgebra.
-- ---------------------------------------------------------------------------

-- | A basis word.  A letter is a 'Char'; the empty word is the counit/unit.
-- Physically, letters are weight-one logarithmic primitives and a length-@n@
-- word is a weight-@n@ observable-fragment.
type Word' = String

-- | The weight grading: weight of a word is its length.
weight :: Word' -> Int
weight = length

-- ---------------------------------------------------------------------------
-- Wedge product  L /\ L  (antisymmetric square), with canonical normalization.
-- ---------------------------------------------------------------------------

-- | Wedge of two module elements, landing in the antisymmetric square.
-- Basis wedges are stored as ordered pairs @(x,y)@ with @x < y@; @x /\ x = 0@
-- and @y /\ x = - (x /\ y)@.  This realizes @pi(a (X) b) = 1/2 (a /\ b)@ of the
-- cobracket definition, on the nose modulo the (immaterial) global 1/2.
wedge :: (Ord b) => Vec b -> Vec b -> Vec (b, b)
wedge (Vec a) (Vec b) =
  vClean $ vsum
    [ wedgeBasis x cx y cy
    | (x, cx) <- M.toList a
    , (y, cy) <- M.toList b ]
  where
    wedgeBasis x cx y cy
      | x == y    = vzero
      | x <  y    = vscale (cx * cy)    (vsingle (x, y))
      | otherwise = vscale (negate (cx * cy)) (vsingle (y, x))

-- ---------------------------------------------------------------------------
-- Reduced coproduct D' (deconcatenation) and its iterations.
-- ---------------------------------------------------------------------------

-- | The reduced coproduct on words: deconcatenation into two /nonempty/ pieces,
--
--   > D'(a_1...a_n) = sum_{i=1}^{n-1} (a_1...a_i) (X) (a_{i+1}...a_n).
--
-- This is coassociative, connected, and graded, and it has "no tadpole terms"
-- (both factors have weight >= 1) -- exactly the properties the paper's Lemma
-- extracts from a connected graded Hopf algebra.  It descends to the space of
-- indecomposables and its antisymmetrization is the cobracket.
rcoprod :: Word' -> Vec (Word', Word')
rcoprod w = vsum [ vsingle (take i w, drop i w) | i <- [1 .. weight w - 1] ]

-- | @(D' (X) id) . D'@, landing in triples.
rcoprod3L :: Word' -> Vec (Word', Word', Word')
rcoprod3L w =
  vsum [ vscale c (reassocL l r)
       | ((l, r), c) <- vToList (rcoprod w) ]
  where
    reassocL l r = vsum [ vscale c (vsingle (a, b, r))
                        | ((a, b), c) <- vToList (rcoprod l) ]

-- | @(id (X) D') . D'@, landing in triples.
rcoprod3R :: Word' -> Vec (Word', Word', Word')
rcoprod3R w =
  vsum [ vscale c (reassocR l r)
       | ((l, r), c) <- vToList (rcoprod w) ]
  where
    reassocR l r = vsum [ vscale c (vsingle (l, a, b))
                        | ((a, b), c) <- vToList (rcoprod r) ]

-- | The cobracket delta : L -> L /\ L, the antisymmetrization of the reduced
-- coproduct projected to indecomposables.  In the cofree model the words are
-- the indecomposables and delta(w) = sum (l /\ r) over deconcatenations.
cobracket :: Word' -> Vec (Word', Word')
cobracket w =
  vsum [ vscale c (wedge (vsingle l) (vsingle r))
       | ((l, r), c) <- vToList (rcoprod w) ]

-- | The antisymmetrized reduced coproduct  delta~ = (id - tau) . D'  as a plain
-- (un-normalized) antisymmetric element of L (X) L.  This is the cobracket
-- before quotienting to the wedge; it is the convenient form for checking the
-- co-Jacobi identity in L (X) L (X) L.
deltaTilde :: Word' -> Vec (Word', Word')
deltaTilde w = vsub (rcoprod w) (swap12 (rcoprod w))
  where
    swap12 v = vsum [ vscale c (vsingle (b, a)) | ((a, b), c) <- vToList v ]

-- ---------------------------------------------------------------------------
-- Theorem-verification harnesses.
-- ---------------------------------------------------------------------------

-- | Coassociativity of the reduced coproduct (Lemma, "coassociativity of D'"):
-- @(D' (X) id) . D' = (id (X) D') . D'@.
coassocHolds :: Word' -> Bool
coassocHolds w = vIsZero (vsub (rcoprod3L w) (rcoprod3R w))

-- | The co-Jacobi identity of Theorem "cobracket well-definedness" (b):
--
--   > (id + sigma + sigma^2) . (delta~ (X) id) . delta~ = 0
--
-- where @sigma@ is the cyclic permutation of the three tensor factors and
-- @delta~@ is the antisymmetrized reduced coproduct ('deltaTilde').  This is the
-- co-Jacobi identity that makes @(L, delta)@ a Lie coalgebra; it holds because
-- @D'@ is coassociative.
coJacobiHolds :: Word' -> Bool
coJacobiHolds w = vIsZero (cyclicSum step2)
  where
    -- (delta~ (X) id) . delta~ (w) : apply delta~ to the FIRST slot.
    step2 :: Vec (Word', Word', Word')
    step2 = vsum
      [ vscale (c * d) (vsingle (p, q, r))
      | ((l, r), c) <- vToList (deltaTilde w)
      , ((p, q), d) <- vToList (deltaTilde l) ]
    -- 1 + sigma + sigma^2 with sigma the cyclic shift (x,y,z) -> (z,x,y).
    cyclicSum v = vsum [ v, cyc v, cyc (cyc v) ]
    cyc u = vsum [ vscale c (vsingle (z, x, y))
                 | ((x, y, z), c) <- vToList u ]

-- | The anatomy depth of a word: how many rounds of reduced coaction are needed
-- before every branch has bottomed out at a weight-one primitive.  Proposition
-- "termination and primitivity" asserts this is bounded by weight - 1.
anatomyDepth :: Word' -> Int
anatomyDepth w
  | weight w <= 1 = 0
  | otherwise     = 1 + maximum (0 : [ max (anatomyDepth l) (anatomyDepth r)
                                     | ((l, r), _) <- vToList (rcoprod w) ])

-- | Cogeneration (Theorem "cogeneration"): every word is reachable from the
-- single letters by iterating the reduced coproduct; equivalently, iterating
-- @D'@ terminates at weight-one leaves drawn from the given alphabet.  Returns
-- 'True' when all leaves of the anatomy tree are single letters of @alph@.
--
-- NOTE.  In this cofree model /every/ primitive has weight one, so the leaves
-- are exactly the alphabet letters.  The full Goncharov coalgebra L_G(F) also
-- has irreducible /higher-weight/ primitives (e.g. the odd zeta values
-- zeta(3), zeta(5), ...); there cogeneration is by all primitives P = (+) P_n,
-- not by P_1 alone (see paper Remark "cogeneration is by all primitives").
cogeneratedBy :: [Char] -> Word' -> Bool
cogeneratedBy alph w = all (`elem` map (: []) alph) (leaves w)
  where
    leaves u
      | weight u <= 1 = [u]
      | otherwise     = concat [ leaves l ++ leaves r
                               | ((l, r), _) <- vToList (rcoprod u) ]
