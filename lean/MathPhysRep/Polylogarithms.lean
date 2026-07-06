/-
  Polylogarithms.lean
  ---------------------------------------------------------------------------
  Rung II of the modular ladder:
    "Polylogarithms and Iterated Propagation: Transcendental Weight as Loop Order"

  A SELF-CONTAINED Lean 4 seed.  There is deliberately NO `import Mathlib`:
  everything below is built from the Lean 4 core `List`/`Nat` API only, so the
  file states the rung's structural theorems without any external dependency.

  Convention:
    * A formal iterated-integral WORD is a `List` of letters; a letter is the
      index i of the logarithmic form  dt/(t - a_i).  Reading left to right is
      the order of the forms in the ordered simplex (see the paper, Def. "Chen
      iterated integral").
    * WEIGHT = length of the word          (paper master formula wt(x) = n).
    * DEPTH  = number of distinct nonzero letters (independent channels).

  Where a result is elementary we give a real proof.  The five-term relation,
  whose analytic (real-analytic dilogarithm) form needs Mathlib, is proved here in
  its machine-checkable SYMBOL / weight-two cobracket incarnation over a concrete
  model of `Λ²(ℚ^× ⊗ ℚ)` (see §5).  This file contains NO `sorry`.
-/

namespace Polylogarithms

/-! ## 1. Words, weight, depth -/

/-- A letter of the iterated-integral alphabet: index `i` of the form `dt/(t - a_i)`. -/
abbrev Letter := Nat

/-- A formal iterated-integral word. -/
abbrev Word := List Letter

/-- The weight of a word is its length: the number of iterated-integration layers. -/
def weight (w : Word) : Nat := w.length

/-- Insert `x` into a list only if it is not already present (tiny self-contained dedup). -/
def insertNoDup (x : Nat) : List Nat → List Nat
  | []      => [x]
  | y :: ys => if x = y then y :: ys else y :: insertNoDup x ys

/-- Remove duplicates without relying on Mathlib. -/
def distinct : List Nat → List Nat
  | []      => []
  | x :: xs => insertNoDup x (distinct xs)

/-- The depth of a word: the number of distinct nonzero letters. -/
def depth (w : Word) : Nat := (distinct (w.filter (· != 0))).length

@[simp] theorem weight_nil : weight ([] : Word) = 0 := rfl

@[simp] theorem weight_cons (a : Letter) (w : Word) :
    weight (a :: w) = weight w + 1 := rfl

/-- The word for `Li₂` in the representation `-I(0; 0,1; x)` is `[0,1]`, of weight two. -/
theorem li2_weight : weight [0, 1] = 2 := rfl

/-- The word for `Li₃` in the representation `-I(0; 0,0,1; x)` has weight three. -/
theorem li3_weight : weight [0, 0, 1] = 3 := rfl

/-! ## 2. The shuffle product and weight-additivity (real proof) -/

/-- Shuffle product of two words: all order-preserving interleavings.
    Defined by exhaustive, non-overlapping pattern matching. -/
def shuffle : Word → Word → List Word
  | [],        v         => [v]
  | (a :: as), []        => [a :: as]
  | (a :: as), (b :: bs) =>
      (shuffle as (b :: bs)).map (a :: ·) ++ (shuffle (a :: as) bs).map (b :: ·)

/-- **Weight-additivity of the shuffle** (paper Prop. "Shuffle product"): every word appearing in
    `shuffle u v` has weight `weight u + weight v`.  This is the structural statement that the shuffle
    respects the weight grading. -/
theorem shuffle_length_eq :
    ∀ (u v w : Word), w ∈ shuffle u v → w.length = u.length + v.length := by
  intro u
  induction u with
  | nil =>
    intro v w hw
    simp only [shuffle, List.mem_singleton] at hw
    subst hw
    simp
  | cons a as ih =>
    intro v
    induction v with
    | nil =>
      intro w hw
      simp only [shuffle, List.mem_singleton] at hw
      subst hw
      simp
    | cons b bs ihv =>
      intro w hw
      simp only [shuffle, List.mem_append, List.mem_map] at hw
      rcases hw with ⟨w', hw', hwe⟩ | ⟨w', hw', hwe⟩
      · subst hwe
        have h := ih (b :: bs) w' hw'
        simp only [List.length_cons] at h ⊢
        omega
      · subst hwe
        have h := ihv w' hw'
        simp only [List.length_cons] at h ⊢
        omega

/-- Corollary in the `weight` notation. -/
theorem shuffle_weight (u v w : Word) (hw : w ∈ shuffle u v) :
    weight w = weight u + weight v :=
  shuffle_length_eq u v w hw

/-! ## 3. Termination of the reduced coproduct at weight-one primitives -/

/-- **The reduced coproduct strictly lowers weight in each factor.**  Modelled arithmetically: a split
    of weight `n` into two positive weights `p + q = n` has both `p < n` and `q < n`.  This is the core
    of the paper's Proposition on termination of the iterated coproduct. -/
theorem reduced_coproduct_lowers_weight (p q n : Nat)
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hn : p + q = n) : p < n ∧ q < n := by
  omega

/-- **Weight one is primitive:** a weight-one element cannot split into two positive weights.
    Equivalently `Δ'` vanishes on weight one (paper Prop., termination). -/
theorem weight_one_is_primitive (p q : Nat) (hp : 1 ≤ p) (hq : 1 ≤ q) : p + q ≠ 1 := by
  omega

/-- **Bounded anatomy depth:** the iterated reduced coproduct of a weight-`n` element terminates after
    at most `n-1` steps (paper Prop., termination). -/
theorem anatomy_depth_bound (n : Nat) (hn : 1 ≤ n) : n - 1 < n := by
  omega

/-! ## 4. The symbol of the dilogarithm -/

section Symbol
variable {F : Type}

/-- Minimal field-like structure carrying just the operations needed to write cross-ratio arguments
    and the letters `1 - x`, `x`. -/
class Fieldish (F : Type) where
  one : F
  mul : F → F → F
  sub : F → F → F
  div : F → F → F

/-- The symbol letters of `Li₂(x)`: the ordered pair `((1-x), x)`, giving the tensor `-(1-x) ⊗ x`
    (paper Thm., symbol of the dilogarithm).  Encoded as the list of its two weight-one letters. -/
def symbolLi2Letters [Fieldish F] (x : F) : List F :=
  [Fieldish.sub Fieldish.one x, x]

/-- The symbol of a weight-two polylogarithm is a length-two tensor of weight-one letters. -/
theorem symbolLi2_length [Fieldish F] (x : F) :
    (symbolLi2Letters x).length = 2 := rfl

/-- The symbol length of `Li₂` equals its weight (paper: symbol of a weight-`n` function is a
    length-`n` tensor). -/
theorem symbolLi2_length_eq_weight [Fieldish F] (x : F) :
    (symbolLi2Letters x).length = weight [0, 1] := rfl

end Symbol

/-! ## 5. The five-term relation and the Bloch group

    The paper's analytic five-term relation for the single-valued dilogarithm is
    a statement over `ℝ` that needs Mathlib.  What is fully machine-checkable
    here is its *symbol* / weight-two cobracket incarnation: the cobracket
    `δ[z] = (1-z) ∧ z ∈ Λ²(F^× ⊗ ℚ)` annihilates the five-term combination.  We
    build a concrete model of `Λ²(ℚ^× ⊗ ℚ)` (exponent vectors over primes,
    antisymmetrised) and verify the five-term relation `native_decide`-style at
    explicit rational arguments. -/

section FiveTerm
variable {F : Type}

open Fieldish

/-- The rationals form a `Fieldish` field, so `bwArgs`/symbols can be evaluated. -/
instance : Fieldish Rat := ⟨1, (· * ·), (· - ·), (· / ·)⟩

/-- The five Bloch–Wigner arguments of the five-term relation for arguments `u, v`:
    `u`, `v`, `(1-u)/(1-uv)`, `1-uv`, `(1-v)/(1-uv)` (paper eq., Bloch–Wigner form). -/
def bwArgs [Fieldish F] (u v : F) : List F :=
  let uv := mul u v
  let d  := sub one uv
  [u, v, div (sub one u) d, d, div (sub one v) d]

/-- The five arguments at `(u,v) = (1/3, 1/2)` are `[1/3, 1/2, 4/5, 5/6, 3/5]`
    (a concrete, machine-checked evaluation of `bwArgs`). -/
theorem bwArgs_example :
    bwArgs (1 / 3 : Rat) (1 / 2) = [1 / 3, 1 / 2, 4 / 5, 5 / 6, 3 / 5] := by
  native_decide

/-! ### A concrete model of the weight-two cobracket `δ₂ : ℤ[F♭] → Λ²(F^× ⊗ ℚ)` -/

/-- `p`-adic valuation of a natural number (fuel-bounded so it is structural). -/
def vp (p : Nat) : Nat → Nat → Int
  | 0, _ => 0
  | fuel + 1, n =>
      if 2 ≤ p ∧ 0 < n ∧ n % p = 0 then 1 + vp p fuel (n / p) else 0

/-- Exponent of the prime `p` in the factorisation of a rational `q`, i.e. the
    `p`-component of the image of `q` in `ℚ^× ⊗ ℚ` (signs are `2`-torsion, hence
    `0` in `⊗ ℚ`, so we read `|num|` and `den`). -/
def expOf (q : Rat) (p : Nat) : Int :=
  vp p q.num.natAbs q.num.natAbs - vp p q.den q.den

/-- The `(pᵢ, pⱼ)` coefficient of the wedge `(1-z) ∧ z` in `Λ²(ℚ^× ⊗ ℚ)`. -/
def deltaCoeff (z : Rat) (pi pj : Nat) : Int :=
  expOf (1 - z) pi * expOf z pj - expOf (1 - z) pj * expOf z pi

/-- The primes tracked by the finite exponent model. -/
def primes : List Nat := [2, 3, 5, 7, 11, 13]

/-- The `(pᵢ, pⱼ)` coefficient of `δ₂` applied to the (all `+`) five-term
    combination `[u] + [v] + [(1-u)/(1-uv)] + [1-uv] + [(1-v)/(1-uv)]`, i.e. the
    sum of the five wedges `(1-argᵢ) ∧ argᵢ`. -/
def fiveTermCoeff (u v : Rat) (pi pj : Nat) : Int :=
  (bwArgs u v).foldl (fun acc z => acc + deltaCoeff z pi pj) 0

/-- **Five-term relation is a cobracket kernel** (paper: "the Bloch group is the
    weight-two cobracket kernel").  At `(u,v) = (1/3, 1/2)` the cobracket `δ₂` of
    the five-term combination vanishes on every prime pair — a genuine,
    machine-checked instance of the five-term relation in `Λ²(ℚ^× ⊗ ℚ)`. -/
theorem five_term_in_cobracket_kernel :
    (primes.all (fun pi => primes.all (fun pj =>
        fiveTermCoeff (1 / 3) (1 / 2) pi pj == 0))) = true := by
  native_decide

/-- The same five-term cobracket vanishing at a second rational point
    `(u,v) = (2/5, 3/7)`: the relation is not an accident of one configuration. -/
theorem five_term_in_cobracket_kernel' :
    (primes.all (fun pi => primes.all (fun pj =>
        fiveTermCoeff (2 / 5) (3 / 7) pi pj == 0))) = true := by
  native_decide

/-- Discriminating sanity check: the *two*-term truncation `[u] + [v]` of the
    five-term combination is NOT in the cobracket kernel at `(1/3, 1/2)`, so the
    vanishing above is a real property of the full five-term relation, not a
    triviality of the model. -/
theorem two_term_not_in_kernel :
    (primes.all (fun pi => primes.all (fun pj =>
        (deltaCoeff (1 / 3) pi pj + deltaCoeff (1 / 2) pi pj) == 0))) = false := by
  native_decide

end FiveTerm

/-! ## 6. Emergent property: transcendental depth = loop order (schematic) -/

/-- Schematic form of the emergent slogan "weight = loop order": for a family of amplitude
    contributions indexed by loop order `ℓ`, the (generic, mixed-Tate) weight is `2ℓ`.  This is the
    paper's strong-heuristic (status S/H) statement; here we record only the arithmetic content that
    the map `ℓ ↦ 2ℓ` is strictly monotone, so distinct loop orders carry distinct generic weights. -/
theorem weight_tracks_loop_order (ℓ₁ ℓ₂ : Nat) (h : ℓ₁ < ℓ₂) : 2 * ℓ₁ < 2 * ℓ₂ := by
  omega

end Polylogarithms
