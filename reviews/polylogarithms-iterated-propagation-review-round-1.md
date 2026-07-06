---
reviewer: agy (gemini-3.1-pro)
type: peer-review
paper: polylogarithms-iterated-propagation
round: 1
date: 2026-07-05T23:12:51Z
---

As an expert hep-th / math-ph referee, I have reviewed the manuscript "Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order".

The paper provides an exceptionally lucid and well-organized exposition of the polylogarithmic weight grading and its physical interpretation. The framing of the Goncharov Lie coalgebra as a "bookkeeping system" for physical observables is compelling, and the self-contained modular structure is a strong pedagogical asset. 

However, my assessment of the mathematical details reveals several critical errors—specifically concerning Chen iterated integrals, the sign of the dilogarithm coproduct, and multiple zeta value (MZV) notation conventions—that must be corrected before the manuscript can be accepted.

### 1. Mathematical Correctness and Factual Errors
*   **Chen iterated integrals and Example 5.4:** The explicit calculation in Example 5.4 is mathematically incorrect. Under the simplex parameterization defined in Eq. (5) ($0 < t_1 < \dots < t_N < 1$), the integral $-I(0; 0, 1; x) = -\int_{0 < t_1 < t_2 < x} \frac{dt_1}{t_1} \frac{dt_2}{t_2-1}$ diverges at $t_1=0$ because $\int_0^{t_2} dt_1/t_1 = \infty$. The author incorrectly claims that expanding $1/(t_2-1)$ and integrating termwise yields $\sum x^k/k^2$; in reality, integrating $t_2^k \log(t_2)$ leaves an uncanceled $\log(x)$ term. To obtain a convergent integral that correctly evaluates to $\Li_n(x)$ using the left-to-right parameterization of Eq. (5), the order of the forms must be reversed. The correct word should be $10^{n-1}$, corresponding to $-I(0; 1, 0, \dots, 0; x)$ and $\int_{0<t_1<t_2<x} \frac{dt_1}{1-t_1} \frac{dt_2}{t_2}$.
*   **Coproduct sign error in Theorem 7.3:** The author writes $\reduced \Li_2(x) = -\Li_1(x) \otimes \log(x) = \log(1-x) \otimes \log(x)$. Because $\Li_1(x) = -\log(1-x)$, the equality holds, but the overall sign is wrong. To be compatible with $d\Li_2(x) = -\log(1-x) d\log(x)$ and the correctly stated symbol $\Symb(\Li_2(x)) = -(1-x) \otimes x$, the reduced coproduct must be $+\Li_1(x) \otimes \log(x) = -\log(1-x) \otimes \log(x)$.
*   **MZV convergence conventions (Section 5.2 vs 8.2):** The paper contains a direct notation contradiction. Definition 5.3 defines $\zeta(n_1, \dots, n_d)$ such that the larger index ($k_d$) carries the rightmost exponent ($n_d$), requiring $n_d \ge 2$ for convergence. However, Proposition 8.2 explicitly adopts the "standard convention that the larger summation index carries the leftmost exponent," and proceeds to evaluate $\zeta(3,1)$. Under Definition 5.3, $\zeta(3,1)$ corresponds to $n_d=1$ and diverges. The double-shuffle relation $\zeta(3,1) = \pi^4/360$ is evaluated correctly under the convention of Proposition 8.2, but the definitions across the paper must be unified.
*   **Theorems and proofs:** The proof sketch for Chen path-independence, the termination of the reduced coproduct, the weight-two functional identities, and the three forms of the five-term relation are all mathematically sound. 

### 2. Epistemic Status Labels (S/H/P)
The S/H/P status system is applied consistently and honestly. The principle of status monotonicity is a rigorous epistemic tool, and the distinction between mathematical theorems (\textsf{S}) and their heuristic physical readings (\textsf{H}) is maintained meticulously (e.g., separating the math of the shuffle product from its reading as "equivalent propagation orderings").

### 3. Physics Dictionary and Emergent Slogan
The slogan "transcendental depth = loop order" is contextualized perfectly. Explicitly acknowledging the elliptic boundary (Section 14) ensures the heuristic is not over-extended. The inclusion of the one-loop box function as a concrete physical anchor for weight-two functions grounds the abstraction effectively.

### 4. Clarity, Notation Consistency, and References
The paper is exceptionally clear, beautifully structured, and completely self-contained, successfully citing only the relevant external literature. As noted above, the only detractor is the notation inconsistency regarding MZV summation conventions and Chen word ordering. 

### Actionable Comments
1.  **Section 5.3:** Correct the Chen iterated integral word ordering for $\Li_n(x)$ to match the explicit simplex parameterization in Eq. (5). Completely rewrite Example 5.4 to correctly evaluate the integral without the erroneous termwise integration of the logarithm.
2.  **Section 7.3:** Correct the sign of the $\Li_1$ term in the reduced coproduct of $\Li_2$ to read $\reduced \Li_2(x) = \Li_1(x) \otimes \log(x) = -\log(1-x) \otimes \log(x)$.
3.  **Sections 5.2 and 8.2:** Reconcile the MZV notation. Choose either the "leftmost exponent" or "rightmost exponent" convention and apply it consistently so that $\zeta(3,1)$ converges unambiguously according to the unified definition.

VERDICT: MAJOR REVISION
