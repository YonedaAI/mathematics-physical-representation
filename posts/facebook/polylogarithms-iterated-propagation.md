---
platform: facebook
topic: polylogarithms-iterated-propagation
title: "Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order"
url: "https://mathematics-physical-representation.vercel.app/papers/polylogarithms-iterated-propagation/"
status: draft
created: 2026-07-05
---

🌀 Why does a two loop Feynman integral often “feel” twice as complicated as a one loop one?

That intuition has a name in the math literature: transcendental weight. Weight is a precise number attached to certain special functions called polylogarithms, and in Part II of our modular math research library we build the machinery that makes this idea rigorous.

📚 We introduce the classical polylogarithm and its relatives — multiple polylogarithms, multiple zeta values, and Chen's iterated path integrals — all organized by a weight grading and a depth grading. We prove a path independence theorem showing these functions are well defined no matter how you wiggle the integration path, and we prove that no matter how complicated a weight n function looks, its underlying decomposition always terminates after at most n minus one steps, bottoming out at simple logarithms.

🎯 The richest example in the paper is the dilogarithm's “five term relation,” a functional identity we prove in three completely different disguises — an algebraic form (Rogers), a single valued analytic form (Bloch Wigner), and a purely geometric form (cross ratios). This one relation threads through every later paper in the series.

🧠 To be clear, “weight equals loop order” is flagged in the paper as a strong heuristic backed by many worked examples, not a universal theorem — we say so explicitly. Every claim carries an honesty label: standard math, heuristic reading, or speculative idea. The paper's Haskell code numerically checks the shuffle product and all three forms of the five term relation to machine precision; a Lean 4 file records the structural theorems. Peer reviewed by agy (Gemini), code reviewed by Codex.

Read the full paper here:
https://mathematics-physical-representation.vercel.app/papers/polylogarithms-iterated-propagation/

MathPhysics Polylogarithms QuantumFieldTheory FormalVerification ResearchMath
