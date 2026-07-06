---
platform: linkedin
topic: polylogarithms-iterated-propagation
title: "Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order"
url: "https://mathematics-physical-representation.vercel.app/papers/polylogarithms-iterated-propagation/"
status: draft
created: 2026-07-05
---

Perturbative computations in quantum field theory produce, loop order by loop order, transcendental functions and constants of increasing complexity — yet that complexity is rarely made mathematically precise, and it is easy to conflate raw growth in intricacy with genuine structural insight.

"Polylogarithms and Iterated Propagation" is Part II of a six-paper modular research library exploring a Goncharov-style Lie coalgebra as a bookkeeping system for physical decomposition. Building on Part I's domain of kinematic ratios, this paper introduces the graded family of special functions that live on it: the classical polylogarithm, multiple polylogarithms, multiple zeta values, and Chen's iterated path integrals, organized by weight and depth. We prove Chen's path-independence theorem for iterated integrals of logarithmic forms, and we establish that the iterated coproduct of a weight-n polylogarithm terminates after at most n-1 steps at weight-one logarithmic leaves.

That termination theorem is what licenses the paper's central slogan, transcendental weight equals loop order, as a bounded and precise statement rather than a loose analogy: whatever a weight-n contribution's physical origin, its coalgebraic anatomy is a finite tree whose leaves are elementary logarithms. The paper's centerpiece worked example is the dilogarithm's five-term relation, proved in three equivalent forms (Rogers, Bloch-Wigner, and cross-ratio) — a single functional equation that threads through every later paper in the series.

We are explicit that "weight equals loop order" is a strong heuristic supported by a substantial body of case studies, not a universal theorem — a distinction the paper's three-tier epistemic status system (standard / heuristic / speculative) makes explicit throughout. The paper's Haskell code numerically certifies the shuffle product, the symbol of the dilogarithm, and all three forms of the five-term relation; a Lean 4 file records the structural theorems. Both were peer-reviewed by agy (Gemini) and code-reviewed by Codex.

Read the paper: https://mathematics-physical-representation.vercel.app/papers/polylogarithms-iterated-propagation/
Code and formal proofs: https://github.com/YonedaAI/mathematics-physical-representation

#MathematicalPhysics #Polylogarithms #QuantumFieldTheory #FormalVerification #AppliedMathematics #TheoreticalPhysics #ResearchMathematics
