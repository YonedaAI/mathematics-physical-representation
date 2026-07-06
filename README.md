# Mathematics ↔ Physical Representation

> A **modular** research library that reads a Goncharov-style **Lie coalgebra** as a *bookkeeping
> system* for how physical observables break apart into irreducible informational constituents.
> Five papers compose hierarchically into a synthesis, each peer-reviewed, code-verified, and
> formally checked.

**Live site:** https://mathematics-physical-representation.vercel.app
&nbsp;·&nbsp; **Repository:** https://github.com/YonedaAI/mathematics-physical-representation

---

## The idea

A physical measurement is rarely a single indivisible number. A scattering amplitude, a correlation
function, a partition function. Each carries an internal *anatomy*: it factorizes across cuts and
boundaries, its pieces have a complexity depth, and the whole reassembles from irreducible units.
This library takes one precise mathematical object, **Goncharov's Lie coalgebra of a field**, and
develops it as the accounting device for that anatomy, via a fixed math ↔ physics dictionary:

| Mathematics | Physical representation |
|---|---|
| Field `F` | kinematic / coordinate domain of possible values |
| Element of `F^×` | ratio, cross-ratio, scale, observable parameter |
| Polylogarithm `Li_n(x)` | iterated propagation / layered amplitude contribution |
| Period | measurable physical number obtained from geometry |
| Motive | pre-numerical informational object behind the measurement |
| Lie algebra | infinitesimal symmetry / generator structure |
| Lie **coalgebra** | **decomposition law of observables** |
| Cobracket `δ` | factorization channel, cut, boundary, information split |
| Weight grading | complexity depth / loop order / transcendental depth |
| Primitive element | irreducible informational unit |
| Coproduct | full hierarchical decomposition |
| Regulator map | passage from motivic object to physical real number |
| Hodge / de Rham realization | analytic form seen by calculation |
| Betti realization | topological / path / integration-cycle form |
| Period pairing | physical observable as pairing of form and cycle |

Every dictionary entry carries an explicit **epistemic status label**: **S** (standard
math-physics correspondence), **H** (strong heuristic dictionary entry), or **P** (speculative
ontological extension). This keeps rigorous theorems from being silently blurred with physical
interpretation.

## Papers

The single idea is decomposed into **five modular papers plus a synthesis** (six in all). Each is
readable on its own; each rung introduces one new mathematical structure and the *emergent property*
that only appears after composition.

| Part | Title | Pages | Read | PDF |
|:---:|---|:---:|:---:|:---:|
| I | Kinematic Domains and Observable Ratios: Cross-Ratios and the Field of Physical Values | 20 | [read](https://mathematics-physical-representation.vercel.app/papers/kinematic-domains-observable-ratios/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/kinematic-domains-observable-ratios.pdf) |
| II | Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order | 20 | [read](https://mathematics-physical-representation.vercel.app/papers/polylogarithms-iterated-propagation/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/polylogarithms-iterated-propagation.pdf) |
| III | Motives as the Pre-Numerical Object: Betti, de Rham, and Hodge Realizations of Physical Information | 20 | [read](https://mathematics-physical-representation.vercel.app/papers/motives-prenumerical-object/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/motives-prenumerical-object.pdf) |
| IV | **The Goncharov Lie Coalgebra of Observables: Coproduct, Cobracket, and the Decomposition Law** *(core)* | 23 | [read](https://mathematics-physical-representation.vercel.app/papers/lie-coalgebra-of-observables/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/lie-coalgebra-of-observables.pdf) |
| V | Regulators and the Period Pairing: From Motivic Object to Measurable Number | 20 | [read](https://mathematics-physical-representation.vercel.app/papers/regulators-period-pairing/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/regulators-period-pairing.pdf) |
| Syn | **A Modular Synthesis: Measurement as the Closure of the Ladder** | 25 | [read](https://mathematics-physical-representation.vercel.app/papers/synthesis/) | [pdf](https://mathematics-physical-representation.vercel.app/pdf/synthesis.pdf) |

*128 pages total.*

## The modular composition ladder

```
Part I    Kinematic domains ─────────── field F, F^×, cross-ratios
   │  ↳ functions on the domain
Part II   Polylogarithms / iterated integrals
   │  ↳ the object behind the functions
Part III  Motives & realizations (Betti / de Rham / Hodge)
   │  ↳ the decomposition law
Part IV   The Goncharov Lie coalgebra  (coproduct, cobracket δ, primitives)
   │  ↳ back to a measurable number
Part V    Regulators & the period pairing
   ↓
Synthesis  the ladder closes: measurement re-enters Part I on F^× ⊗ ℚ
```

The **Closure Theorem** of the synthesis makes this precise: the composite
`I → II → III → IV → V → I` reproduces `observable = per(motive)` and re-enters the very group of
observable ratios that opened Part I. Measurement is the emergent property of the closed ladder.

## Formal verification

Every paper ships with machine-checked companions.

- **Haskell** (`src/<topic>/`): every topic compiles under `ghc -Wall` and its `Main` runs to exit
  `0`, checking the paper's computational claims (cross-ratio invariance, the five-term dilogarithm
  relation, cobracket antisymmetry, period/regulator identities, and the ladder closure).
- **Lean 4** (`lean/`): a single self-contained `lake` package `MathPhysRep` (no Mathlib) whose six
  modules build with **zero errors**. Every headline theorem is *faithful and non-vacuous*: concrete
  instances are machine-checked with `native_decide`/`decide`, and the handful of remaining `sorry`
  proofs sit on precisely stated deep theorems (ring/field identities that need Mathlib's tactic
  layer), each tagged with the paper result it encodes.

**Review.** Every paper was peer-reviewed by **`agy`** (the Antigravity CLI, Gemini 3.1 Pro) in an
iterative review→fix loop that caught genuine mathematical errors: an `M_{0,5}` boundary
conflation, an equianharmonic-root sign error, and a pre-Bloch vs. Bloch group confusion, among
others. Every paper and code companion was also reviewed by **Codex** (`gpt-5.5`, xhigh reasoning).
Round-by-round reviews live in `reviews/`.

## Repository layout

```
papers/latex/    arXiv-style LaTeX sources
papers/pdf/      compiled PDFs
src/<topic>/     Haskell companions (QuickCheck / executable checks)
lean/MathPhysRep/ Lean 4 lake library (formal statements)
reviews/         agy (Gemini) + Codex review rounds
docs/papers/     pandoc HTML renders
website/         Next.js site (static export, KaTeX server-side)
images/          paper covers + OG social cards
posts/           social posts (Twitter/X, LinkedIn, Facebook, Bluesky)
.knowledge-base.md  shared research substrate + citable references
```

## Reproduce

```bash
# Papers
cd papers/latex && pdflatex -interaction=nonstopmode <topic>.tex && pdflatex -interaction=nonstopmode <topic>.tex

# Haskell
ghc -Wall -isrc/<topic> -package containers -package QuickCheck src/<topic>/*.hs -o /tmp/run && /tmp/run

# Lean
cd lean && lake build

# Website
cd website && npm install && npm run build   # static export in website/out/
```

## Author

Matthew Long · The YonedaAI Collaboration · YonedaAI Research Collective · Chicago, IL
`matthew@yonedaai.com` · https://yonedaai.com
