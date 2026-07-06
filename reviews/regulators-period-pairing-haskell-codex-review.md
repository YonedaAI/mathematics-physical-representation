---
reviewer: codex (gpt-5.5)
type: haskell
paper: regulators-period-pairing
date: 2026-07-06T01:57:26Z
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
session id: 019f3525-043d-7003-b31b-11fc0333fa82
--------
user
You are given the Haskell source (all modules of one topic concatenated) accompanying a mathematics paper. Review ONLY this stdin content; do not read other files. Assess: type safety, whether the property/verification/proof functions genuinely test the paper's theorems, missing coverage, idiomatic style. Be concise (<40 lines). End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
{-# LANGUAGE ScopedTypeVariables #-}

-- |
-- Module      : Regulators
-- Paper       : "Regulators and the Period Pairing: From Motivic Object to Measurable Number"
--               Part V of  Mathematics <-> Physical Representation: A Modular Library
--
-- A self-contained, compiling Haskell companion to the paper.  It witnesses,
-- computationally, the constructions the paper proves:
--
--   1. The PERIOD PAIRING and its additivity/multiplicativity (Theorem "Additivity
--      and multiplicativity of the period pairing"): the product period datum
--      realizes the product of periods.
--
--   2. The BLOCH-WIGNER FUNCTION D(z) and a numerical verification of the five-term
--      relation (Proposition, form (b)), plus the showcase identities
--      D(i) = Catalan's constant and D(e^{iπ/3}) = vol(regular ideal tetrahedron).
--
--   3. The weight-2 COBRACKET  [x] |-> (1-x) ∧ x  into Λ²(F^×), and a *symbolic*
--      verification (via prime factorization over F = ℚ) that a five-term relator
--      lies in its kernel --- i.e. that the five-term relation is the defining
--      relation of L_G(F)_2, the well-definedness condition of the regulator
--      (Theorem "Bloch--Wigner regulator" and the cobracket--regulator square).
--
--   4. The BOREL RANK formula d_m for K_{2m-1}(F) ⊗ ℚ (Definition "Borel regulator").
--
-- Build/run:
--     ghc -O2 Regulators.hs -o regulators && ./regulators
--   or
--     runghc Regulators.hs

module Main (main) where

import Data.Complex (Complex (..), realPart, imagPart, magnitude, phase, mkPolar)
import qualified Data.Map.Strict as M
import Text.Printf (printf)

-- ============================================================================
-- 1. The period pairing  per(Π) = ∫_Γ ω   (Theorem: additivity & multiplicativity)
-- ============================================================================

-- | A period datum Π = (X, D, ω, Γ).  The geometric carriers are kept abstract
--   (as labels); the numerical content is the realized period value, so that we
--   can exhibit the ring homomorphism property concretely.
data PeriodDatum a = PeriodDatum
  { pdSpace :: String   -- ^ the variety X
  , pdDivisor :: String -- ^ the boundary divisor D
  , pdForm :: String    -- ^ the algebraic form ω
  , pdCycle :: String   -- ^ the relative cycle Γ
  , pdValue :: a        -- ^ per(Π) = ∫_Γ ω, the realized number
  } deriving (Show)

-- | Product period datum  Π₁ ⊗ Π₂ = (X₁×X₂, D₁×X₂ ∪ X₁×D₂, ω₁∧ω₂, Γ₁×Γ₂),
--   whose period is the product of the periods (multiplicativity).
prodDatum :: Num a => PeriodDatum a -> PeriodDatum a -> PeriodDatum a
prodDatum p q = PeriodDatum
  { pdSpace   = pdSpace p ++ "×" ++ pdSpace q
  , pdDivisor = "(" ++ pdDivisor p ++ ")×X₂ ∪ X₁×(" ++ pdDivisor q ++ ")"
  , pdForm    = pdForm p ++ "∧" ++ pdForm q
  , pdCycle   = pdCycle p ++ "×" ++ pdCycle q
  , pdValue   = pdValue p * pdValue q
  }

-- | Additive (disjoint-cycle) combination on a shared (X, D, ω): periods add.
sumDatum :: Num a => PeriodDatum a -> PeriodDatum a -> PeriodDatum a
sumDatum p q = p { pdCycle = pdCycle p ++ " ⊔ " ++ pdCycle q
                 , pdValue = pdValue p + pdValue q }

per :: PeriodDatum a -> a
per = pdValue

-- | Multiplicativity law: per(Π₁ ⊗ Π₂) = per(Π₁) · per(Π₂).
checkMultiplicativity :: (Eq a, Num a) => PeriodDatum a -> PeriodDatum a -> Bool
checkMultiplicativity p q = per (prodDatum p q) == per p * per q

-- | Additivity law: per(Π₁ ⊔ Π₂) = per(Π₁) + per(Π₂).
checkAdditivity :: (Eq a, Num a) => PeriodDatum a -> PeriodDatum a -> Bool
checkAdditivity p q = per (sumDatum p q) == per p + per q

-- ============================================================================
-- 2. The complex dilogarithm and the Bloch-Wigner function
-- ============================================================================

piSq6 :: Double
piSq6 = pi * pi / 6

-- | Complex dilogarithm Li₂(z) via reduction to the fast region |z| ≤ 1, Re z ≤ 1/2,
--   then a power series.  Reductions:
--     |z| > 1     : Li₂(z) = -Li₂(1/z) - π²/6 - ½ log(-z)²
--     Re z > 1/2  : Li₂(z) =  π²/6 - log(z)·log(1-z) - Li₂(1-z)
li2 :: Complex Double -> Complex Double
li2 z
  | magnitude z < 1e-15               = 0
  | magnitude (z - 1) < 1e-15         = piSq6 :+ 0
  | magnitude z > 1.0 + 1e-12         =
      negate (li2 (1 / z)) - (piSq6 :+ 0) - 0.5 * logSq (negate z)
  | realPart z > 0.5                  =
      (piSq6 :+ 0) - clog z * clog (1 - z) - li2 (1 - z)
  | otherwise                         = seriesLi2 z
  where
    logSq w = let l = clog w in l * l

-- | Principal complex logarithm.
clog :: Complex Double -> Complex Double
clog w = log (magnitude w) :+ phase w

-- | Power series Σ_{k≥1} z^k / k², valid (and here summed) for |z| ≤ 1, Re z ≤ ½.
--   The tail decays like 1/N; N is chosen large enough for on-circle arguments.
seriesLi2 :: Complex Double -> Complex Double
seriesLi2 z = go 1 z 0
  where
    nMax = 2000000 :: Int
    go :: Int -> Complex Double -> Complex Double -> Complex Double
    go k zk acc
      | k > nMax  = acc
      | otherwise =
          let term = zk / fromIntegral (k * k)
              acc' = acc + term
          in acc' `seq` go (k + 1) (zk * z) acc'

-- | Bloch-Wigner dilogarithm  D(z) = Im Li₂(z) + arg(1-z)·log|z|,
--   single-valued and real-analytic on ℙ¹(ℂ), vanishing at 0,1,∞.
blochWigner :: Complex Double -> Double
blochWigner z
  | magnitude z < 1e-15       = 0        -- D(0) = 0
  | magnitude (z - 1) < 1e-15 = 0        -- D(1) = 0
  | otherwise = imagPart (li2 z) + phase (1 - z) * log (magnitude z)

-- | The five arguments of the Bloch-Wigner five-term relation (form (b)):
--   u, v, (1-u)/(1-uv), 1-uv, (1-v)/(1-uv).
fiveTermArgs :: Complex Double -> Complex Double -> [Complex Double]
fiveTermArgs u v =
  let w = 1 - u * v
  in [u, v, (1 - u) / w, w, (1 - v) / w]

-- | Numerical residual of the five-term relation Σ D(argᵢ) (should be ≈ 0).
fiveTermResidual :: Complex Double -> Complex Double -> Double
fiveTermResidual u v = sum (map blochWigner (fiveTermArgs u v))

-- ============================================================================
-- 3. The weight-2 cobracket  δ₂[x] = (1-x) ∧ x  and the five-term kernel check
-- ============================================================================
--
-- We realize F^× for F = ℚ concretely by prime factorization: an element of
-- ℚ^× is a finite list of (prime, exponent) pairs.  The wedge Λ²(ℚ^×) is a
-- map { (p,q) : p<q } -> ℤ with the antisymmetric bilinear rule.  The cobracket
-- of a five-term relator must be 0 in Λ²(ℚ^×) --- this is the algebraic
-- statement that the relator lies in ker δ₂ = B₂(F).

-- | A nonzero rational as (numerator, denominator) in lowest terms, sign in num.
data Q = Q Integer Integer deriving (Eq, Show)

mkQ :: Integer -> Integer -> Q
mkQ a b =
  let g = gcd a b
      s = signum b
  in Q (s * a `div` g) (s * b `div` g)

qNum :: Q -> Integer
qNum (Q a _) = a

qDen :: Q -> Integer
qDen (Q _ b) = b

oneMinus :: Q -> Q
oneMinus (Q a b) = mkQ (b - a) b   -- 1 - a/b = (b-a)/b

-- | Prime factorization of a positive integer (trial division).
factorPos :: Integer -> [(Integer, Integer)]
factorPos = go 2
  where
    go _ 1 = []
    go d n
      | d * d > n = [(n, 1)]
      | n `mod` d == 0 =
          let (e, m) = strip d n 0 in (d, e) : go (d + 1) m
      | otherwise = go (d + 1) n
    strip d n e
      | n `mod` d == 0 = strip d (n `div` d) (e + 1)
      | otherwise      = (e, n)

-- | Signed prime-exponent vector of a nonzero rational (sign ignored: F^× ⊗ ℚ has
--   no 2-torsion contribution to the wedge for our positive-argument relators).
expVector :: Q -> M.Map Integer Integer
expVector (Q a b) =
  let pos = abs a
      neg = abs b
  in M.filter (/= 0) $
       M.unionWith (+) (M.fromList (factorPos pos))
                       (M.map negate (M.fromList (factorPos neg)))

-- | Wedge of two F^× elements in Λ²(ℚ^×): keyed by ordered prime pairs (p<q).
wedge :: M.Map Integer Integer -> M.Map Integer Integer -> M.Map (Integer, Integer) Integer
wedge x y =
  M.filter (/= 0) $
    foldl' add M.empty
      [ (key, coeff)
      | (p, e) <- M.toList x
      , (q, f) <- M.toList y
      , p /= q
      , let key   = (min p q, max p q)
            coeff = if p < q then e * f else negate (e * f)
      ]
  where add m (k, c) = M.insertWith (+) k c m

-- | The weight-2 cobracket of a single symbol: δ₂[x] = (1-x) ∧ x.
cobracketSymbol :: Q -> M.Map (Integer, Integer) Integer
cobracketSymbol x = wedge (expVector (oneMinus x)) (expVector x)

-- | Cobracket of a chain Σ [xᵢ] (all coefficients +1 here).
cobracketChain :: [Q] -> M.Map (Integer, Integer) Integer
cobracketChain =
  M.filter (/= 0) . foldl' (M.unionWith (+)) M.empty . map cobracketSymbol

-- | The five-term relator arguments over ℚ (u = 1/2, v = 1/3 by default).
fiveTermChainQ :: Q -> Q -> [Q]
fiveTermChainQ u v =
  let uv = mkQ (qNum u * qNum v) (qDen u * qDen v)
      w  = oneMinus uv
      divQ (Q a b) (Q c d) = mkQ (a * d) (b * c)
  in [u, v, divQ (oneMinus u) w, w, divQ (oneMinus v) w]

-- ============================================================================
-- 4. Borel rank  d_m  for K_{2m-1}(F) ⊗ ℚ   (Definition "Borel regulator")
-- ============================================================================

-- | d_m = r₁ + r₂ if m odd, r₂ if m even, for a number field with r₁ real and
--   r₂ complex places.
borelRank :: Int -> Int -> Int -> Int
borelRank r1 r2 m
  | odd m     = r1 + r2
  | otherwise = r2

-- ============================================================================
-- Reporting
-- ============================================================================

approxZero :: Double -> Bool
approxZero x = abs x < 1e-4

approxEq :: Double -> Double -> Bool
approxEq a b = abs (a - b) < 1e-4

catalan :: Double
catalan = 0.915965594177219  -- Catalan's constant G

idealTetra :: Double
idealTetra = 1.014941606409653  -- vol of regular ideal tetrahedron = D(e^{iπ/3})

sixthRoot :: Complex Double
sixthRoot = mkPolar 1 (pi / 3)   -- e^{iπ/3}

main :: IO ()
main = do
  putStrLn "=============================================================="
  putStrLn " Regulators and the Period Pairing  --  Haskell verification"
  putStrLn "=============================================================="

  -- 1. Period pairing multiplicativity / additivity (Theorem, status S)
  putStrLn "\n[1] Period pairing: additivity & multiplicativity (Theorem)"
  let piLog = PeriodDatum "G_m" "{0,∞}" "dt/t" "[1,x]" (2.302585092994046 :: Double) -- log 10
      piTate = PeriodDatum "G_m" "{0,∞}" "dt/t" "|t|=1" (6.283185307179586 :: Double) -- 2π (|2πi|)
  printf "    per(Π_log)                 = %.6f   (log 10)\n" (per piLog)
  printf "    per(Π_Tate)                = %.6f   (2π)\n" (per piTate)
  printf "    per(Π_log ⊗ Π_Tate)        = %.6f\n" (per (prodDatum piLog piTate))
  printf "    multiplicativity holds?      %s\n" (show (checkMultiplicativity piLog piTate))
  printf "    additivity holds?            %s\n" (show (checkAdditivity piLog piTate))

  -- 2. Bloch-Wigner showcase numbers (Examples, status S)
  putStrLn "\n[2] Bloch-Wigner regulator: the number the machine outputs"
  let di = blochWigner (0 :+ 1)
      dtetra = blochWigner sixthRoot
  printf "    D(i)                       = %.9f\n" di
  printf "    Catalan's constant G       = %.9f   match? %s\n" catalan (show (approxEq di catalan))
  printf "    D(e^{iπ/3})                = %.9f\n" dtetra
  printf "    vol(ideal tetrahedron)     = %.9f   match? %s\n" idealTetra (show (approxEq dtetra idealTetra))
  printf "    vol(figure-eight compl.)   = %.9f   (= 2·D(e^{iπ/3}))\n" (2 * dtetra)

  -- 3. Five-term relation, analytic (Proposition, status S)
  putStrLn "\n[3] Five-term relation (Bloch-Wigner form), numerical"
  let (u1, v1) = (0.3 :+ 0.5, 0.2 :+ (-0.4))
      (u2, v2) = ((-0.25) :+ 0.6, 0.4 :+ 0.15)
  printf "    Σ D(argᵢ) at (u,v)=(0.3+0.5i, 0.2-0.4i) = %.3e   ≈0? %s\n"
         (fiveTermResidual u1 v1) (show (approxZero (fiveTermResidual u1 v1)))
  printf "    Σ D(argᵢ) at (u,v)=(-0.25+0.6i,0.4+0.15i)= %.3e   ≈0? %s\n"
         (fiveTermResidual u2 v2) (show (approxZero (fiveTermResidual u2 v2)))

  -- 4. Cobracket kernel: five-term relator ∈ ker δ₂  (symbolic over ℚ)
  putStrLn "\n[4] Weight-2 cobracket δ₂[x]=(1-x)∧x : five-term relator ∈ ker δ₂"
  let chainQ = fiveTermChainQ (mkQ 1 2) (mkQ 1 3)
      cob    = cobracketChain chainQ
  putStrLn $ "    chain (u=1/2, v=1/3):      " ++ show [ (qNum q, qDen q) | q <- chainQ ]
  putStrLn $ "    δ₂(chain) in Λ²(ℚ^×):      " ++ show (M.toList cob)
  printf   "    cobracket vanishes?          %s   (⇒ relator ∈ ker δ₂ = B₂(ℚ))\n"
           (show (M.null cob))

  -- 5. Borel rank formula (Definition, status S)
  putStrLn "\n[5] Borel rank d_m of K_{2m-1}(F) ⊗ ℚ"
  printf "    F = ℚ        (r₁,r₂)=(1,0):  d₂=%d (K₃), d₃=%d (K₅)\n"
         (borelRank 1 0 2) (borelRank 1 0 3)
  printf "    F = ℚ(√-3)   (r₁,r₂)=(0,1):  d₂=%d (K₃, the D-regulator direction)\n"
         (borelRank 0 1 2)
  printf "    F = ℚ(√2)    (r₁,r₂)=(2,0):  d₂=%d (K₃), d₃=%d (K₅)\n"
         (borelRank 2 0 2) (borelRank 2 0 3)

  -- Summary gate
  putStrLn "\n[✓] Summary"
  let checks =
        [ ("period multiplicativity", checkMultiplicativity piLog piTate)
        , ("period additivity",       checkAdditivity piLog piTate)
        , ("D(i) = Catalan",          approxEq di catalan)
        , ("D(e^{iπ/3}) = ideal tet", approxEq dtetra idealTetra)
        , ("five-term (u1,v1) ≈ 0",   approxZero (fiveTermResidual u1 v1))
        , ("five-term (u2,v2) ≈ 0",   approxZero (fiveTermResidual u2 v2))
        , ("cobracket kernel (δ₂=0)", M.null cob)
        , ("Borel rank K₃(ℚ(√-3))=1", borelRank 0 1 2 == 1)
        ]
  mapM_ (\(name, ok) -> printf "    %-28s %s\n" name (if ok then "PASS" else "FAIL")) checks
  putStrLn $ if all snd checks
               then "\nAll checks PASS."
               else "\nSOME CHECKS FAILED."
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

- `sumDatum` does not check that `X, D, omega` match, so it can “prove” additivity for incompatible period data. The theorem condition is encoded only as a comment.
- `PeriodDatum` stores the period as `pdValue`; `checkMultiplicativity` and `checkAdditivity` are tautologies over the constructors, not verification of integrals or the paper’s constructions.
- The Bloch-Wigner five-term check uses only two floating-point examples and a custom `Li2`; it gives sanity checks, not theorem-level evidence. Branch-cut behavior near singularities is untested.
- The stated five-term residual is suspicious: this form usually has alternating signs depending on convention. Summing all five `D` values may be the wrong identity.
- `seriesLi2` uses `k * k :: Int`, which can overflow if `nMax` is increased; use `fromIntegral k * fromIntegral k`.
- `mkQ` permits zero denominators and `expVector` silently accepts zero numerators via `factorPos 0 == [(0,1)]`, which is mathematically invalid for `Q^×`.
- The cobracket check only tests `u=1/2, v=1/3` and all coefficients are `+1`; it does not establish the symbolic five-term kernel generally, despite the comments claiming it.
- `factorPos` is naive and treats non-positive inputs implicitly through callers; the invariant should be enforced at the type/API boundary.
- `borelRank` accepts non-positive `m` and negative place counts; no validation or richer type prevents nonsensical inputs.
- Style is readable, but the comments substantially overclaim: most “proof” functions are demonstrations or regression checks, not genuine verification of the paper’s theorems.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
23,080
Findings:

- `sumDatum` does not check that `X, D, omega` match, so it can “prove” additivity for incompatible period data. The theorem condition is encoded only as a comment.
- `PeriodDatum` stores the period as `pdValue`; `checkMultiplicativity` and `checkAdditivity` are tautologies over the constructors, not verification of integrals or the paper’s constructions.
- The Bloch-Wigner five-term check uses only two floating-point examples and a custom `Li2`; it gives sanity checks, not theorem-level evidence. Branch-cut behavior near singularities is untested.
- The stated five-term residual is suspicious: this form usually has alternating signs depending on convention. Summing all five `D` values may be the wrong identity.
- `seriesLi2` uses `k * k :: Int`, which can overflow if `nMax` is increased; use `fromIntegral k * fromIntegral k`.
- `mkQ` permits zero denominators and `expVector` silently accepts zero numerators via `factorPos 0 == [(0,1)]`, which is mathematically invalid for `Q^×`.
- The cobracket check only tests `u=1/2, v=1/3` and all coefficients are `+1`; it does not establish the symbolic five-term kernel generally, despite the comments claiming it.
- `factorPos` is naive and treats non-positive inputs implicitly through callers; the invariant should be enforced at the type/API boundary.
- `borelRank` accepts non-positive `m` and negative place counts; no validation or richer type prevents nonsensical inputs.
- Style is readable, but the comments substantially overclaim: most “proof” functions are demonstrations or regression checks, not genuine verification of the paper’s theorems.

VERDICT: NEEDS_FIX
