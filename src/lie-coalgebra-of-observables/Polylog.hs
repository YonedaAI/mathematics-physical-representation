-- |
-- Module      : Polylog
-- Description : The dilogarithm worked examples of the core paper.
--
-- Concrete, executable versions of the two load-bearing worked examples of
-- "The Goncharov Lie Coalgebra of Observables":
--
--   * the symbol and cobracket of the dilogarithm
--       S(Li_2(x)) = -(1-x) (X) x ,   delta Li_2(x) = log(1-x) /\ log(x)
--     (Example "dilogarithm, five-term relation, Bloch group");
--   * the five-term relation as a cobracket kernel
--       delta[ {x} + {y} - {xy} - {z4} - {z5} ] = 0
--     (Proposition "weight-two primitives and the Bloch group");
--   * the one-loop cut as the first coaction slot
--       Disc_s A = 2 pi i * (first factors paired with log s)
--     (Proposition "discontinuity computes the first coaction slot").
--
-- Weight-one primitives are formal logarithms, elements of F^x (X) Q, realized
-- here as Q-linear combinations of irreducible "letters".  Because log is
-- additive, log(ab) = log a + log b, a rational-function argument is encoded by
-- the vector of exponents of its irreducible factors.
module Polylog
  ( Letter
  , LogVec
  , mkLog
  , Arg (..)
  , dilogCobracket
  , dilogSymbol
  , fiveTermCombination
  , fiveTermVanishes
  , Amplitude
  , disc
  ) where

import           LieCoalgebra (Q, Vec, vsingle, vscale, vsum, vsub, vadd, wedge,
                               vToList, vIsZero, vClean)

-- | An irreducible multiplicative letter, e.g. "x", "1-x", "1-xy".
type Letter = String

-- | An element of F^x (X) Q, written additively in log-coordinates:
-- @log( prod letter_i ^ c_i )@ is the vector @sum c_i * letter_i@.
type LogVec = Vec Letter

-- | The logarithm of a single irreducible letter (a weight-one primitive).
mkLog :: Letter -> LogVec
mkLog = vsingle

-- | A dilogarithm argument @z in F \ {0,1}@, recorded by the log-vectors of
-- @z@ and of @1 - z@ (the only data the weight-two cobracket sees).
data Arg = Arg
  { argZ    :: LogVec   -- ^ log z
  , argOneZ :: LogVec   -- ^ log (1 - z)
  }

-- | The cobracket of the motivic dilogarithm class @{z}@:
--
--   > delta {z} = log(1 - z) /\ log z .
--
-- (Example "dilogarithm ...": delta Li_2(x) = log(1-x) /\ log x.)
dilogCobracket :: Arg -> Vec (Letter, Letter)
dilogCobracket (Arg z oneZ) = wedge oneZ z

-- | The symbol of the dilogarithm as an /ordered/ tensor (no antisymmetrization):
--
--   > S(Li_2(z)) = -(1 - z) (X) z .
--
-- Returned as a combination of ordered pairs @(a,b)@ meaning @a (X) b@.
dilogSymbol :: Arg -> Vec (Letter, Letter)
dilogSymbol (Arg z oneZ) =
  vscale (-1) $ vsum
    [ vscale (ca * cb) (vsingle (a, b))
    | (a, ca) <- vToList oneZ
    , (b, cb) <- vToList z ]

-- | The five arguments of the (Rogers / Abel) five-term relation, expressed in
-- the closed alphabet {x, y, 1-x, 1-y, 1-xy}.  The arithmetic of the last two
-- arguments uses the elementary identities
--
--   > 1 - x(1-y)/(1-xy) = (1-x)/(1-xy),   1 - y(1-x)/(1-xy) = (1-y)/(1-xy).
fiveArgs :: [(Q, Arg)]
fiveArgs =
  [ ( 1, Arg (lx)                       (l1x)                     )   -- {x}
  , ( 1, Arg (ly)                       (l1y)                     )   -- {y}
  , (-1, Arg (lx `vadd` ly)             (l1xy)                    )   -- {xy}
  , (-1, Arg (lx `vadd` l1y `vsub` l1xy) (l1x `vsub` l1xy)        )   -- {x(1-y)/(1-xy)}
  , (-1, Arg (ly `vadd` l1x `vsub` l1xy) (l1y `vsub` l1xy)        )   -- {y(1-x)/(1-xy)}
  ]
  where
    lx   = mkLog "x"
    ly   = mkLog "y"
    l1x  = mkLog "1-x"
    l1y  = mkLog "1-y"
    l1xy = mkLog "1-xy"

-- | The alternating cobracket combination
-- @delta[{x} + {y} - {xy} - {z4} - {z5}]@ in @Lambda^2 (F^x (X) Q)@.
fiveTermCombination :: Vec (Letter, Letter)
fiveTermCombination =
  vClean $ vsum [ vscale c (dilogCobracket a) | (c, a) <- fiveArgs ]

-- | The five-term relation is a cobracket kernel: the combination above is
-- primitive (has vanishing cobracket).  This returns 'True'.
fiveTermVanishes :: Bool
fiveTermVanishes = vIsZero fiveTermCombination

-- ---------------------------------------------------------------------------
-- Discontinuity = first coaction slot (one-loop cut via delta).
-- ---------------------------------------------------------------------------

-- | A motivic amplitude object recorded through its reduced coproduct:
-- a list of coaction terms @(firstFactorName, secondSlotLetter)@, meaning
-- @sum  A_{i,1} (X) log(secondSlot_i)@.  The first factor is kept symbolic
-- (its period is what a discontinuity returns).
type Amplitude = [(String, Letter)]

-- | The discontinuity of an amplitude across the branch point @log s@:
--
--   > Disc_s A = 2 pi i * sum_{ i : A_{i,2} = log s } per(A_{i,1}) .
--
-- Returned as the list of first factors selected by the cut, tagged with the
-- universal @2*pi*i@ coefficient (represented by the string prefix "2pii*").
-- (Proposition "discontinuity computes the first coaction slot".)
disc :: Letter -> Amplitude -> [String]
disc s coaction =
  [ "2pii*" ++ f | (f, slot) <- coaction, slot == s ]
