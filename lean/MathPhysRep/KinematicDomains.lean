/-
  KinematicDomains.lean

  Lean 4 encoding of the core structures and main theorems of Rung I of the
  modular library:

      "Kinematic Domains and Observable Ratios:
       Cross-Ratios and the Field of Physical Values"

  Self-contained: NO `import Mathlib`. We work over the field `Rat` (the
  rationals of Lean core) as a concrete model of the kinematic field F.

  Proof policy (per the library's brief):
    * Concrete numerical instances of the paper's theorems are proved for real,
      machine-checked, via `native_decide` (kernel `decide` gets stuck on
      `Rat.inv`, so we use the compiled evaluator) or `decide`/`rfl` on `Nat`.
    * The fully general statements (Proposition 4.1, Theorem 4.2, and the
      completeness/anharmonic results) require commutative-ring identities whose
      tactic support (`ring`, `field_simp`) lives in Mathlib; here they are
      stated precisely and left as `sorry`, each tagged with the paper theorem
      it encodes, to be discharged when the library is assembled against Mathlib.
-/

namespace KinematicDomains

/-! ## The projective line P¹(F) in homogeneous coordinates -/

/-- A point of `ℙ¹(F)` in homogeneous coordinates `(a : b)`, representing `a/b`;
    `(1,0)` is the point at infinity. -/
structure Vec where
  a : Rat
  b : Rat
deriving DecidableEq, Repr

/-- The finite point `x`, i.e. homogeneous `(x, 1)`. -/
def finite (x : Rat) : Vec := ⟨x, 1⟩

/-- The point at infinity, homogeneous `(1, 0)`. -/
def infinity : Vec := ⟨1, 0⟩

/-! ## Determinants and the Möbius group PGL₂(F) -/

/-- The 2×2 determinant of two homogeneous points,
    `det2 (a,b) (c,d) = a·d - b·c`.  For finite points this is the difference
    `xᵢ - xⱼ`. -/
def det2 (u v : Vec) : Rat := u.a * v.b - u.b * v.a

/-- A Möbius (fractional linear) transformation `x ↦ (a x + b)/(c x + d)`,
    an element of `PGL₂(F)`. -/
structure Mobius where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
deriving DecidableEq, Repr

/-- The determinant `a d - b c`; the transformation is invertible iff it is
    nonzero. -/
def Mobius.det (g : Mobius) : Rat := g.a * g.d - g.b * g.c

/-- The identity Möbius transformation. -/
def idMobius : Mobius := ⟨1, 0, 0, 1⟩

/-- The Möbius action on a homogeneous point. -/
def applyMobius (g : Mobius) (p : Vec) : Vec :=
  ⟨g.a * p.a + g.b * p.b, g.c * p.a + g.d * p.b⟩

/-- Composition of Möbius transformations (matrix product). -/
def composeMobius (g h : Mobius) : Mobius :=
  ⟨ g.a * h.a + g.b * h.c, g.a * h.b + g.b * h.d,
    g.c * h.a + g.d * h.c, g.c * h.b + g.d * h.d ⟩

/-! ## The cross-ratio -/

/-- Numerator of the cross-ratio, `(x₁-x₃)(x₂-x₄)` in homogeneous form. -/
def crNum (x1 x2 x3 x4 : Vec) : Rat := det2 x1 x3 * det2 x2 x4

/-- Denominator of the cross-ratio, `(x₁-x₄)(x₂-x₃)` in homogeneous form. -/
def crDen (x1 x2 x3 x4 : Vec) : Rat := det2 x1 x4 * det2 x2 x3

/-- The cross-ratio `r(x₁,x₂,x₃,x₄) = (x₁-x₃)(x₂-x₄)/((x₁-x₄)(x₂-x₃))`,
    computed in homogeneous coordinates so that the point at infinity needs no
    special case (Definition 4.3 / eq. (4.2)). -/
def crossRatio (x1 x2 x3 x4 : Vec) : Rat :=
  crNum x1 x2 x3 x4 / crDen x1 x2 x3 x4

/-- The unique Möbius map sending `(y₂,y₃,y₄) ↦ (1,0,∞)` used in the proof of
    Theorem 4.2 (built as the inverse of the frame matrix). -/
def normalize (y2 y3 y4 : Vec) : Mobius :=
  let denom := det2 y4 y3
  let lam := det2 y2 y3 / denom
  let mu := det2 y4 y2 / denom
  let c1a := lam * y4.a; let c1b := lam * y4.b
  let c2a := mu * y3.a;  let c2b := mu * y3.b
  -- inverse of [[c1a, c2a],[c1b, c2b]] up to scale (PGL₂):
  ⟨c2b, -c2a, -c1b, c1a⟩

/-! ## The anharmonic group -/

/-- The six ordered values of the cross-ratio under reordering of the four
    points: `{ r, 1/r, 1-r, 1/(1-r), r/(r-1), (r-1)/r }` (Lemma 4.8). -/
def anharmonicOrbit (r : Rat) : List Rat :=
  [ r, 1 / r, 1 - r, 1 / (1 - r), r / (r - 1), (r - 1) / r ]

/-! ## Moduli-space combinatorics -/

/-- `dim M₀,ₙ = n - 3` (Definition 4.9). -/
def moduliDimension (n : Nat) : Nat := n - 3

/-- Number of boundary divisors of the Deligne–Mumford compactification
    `M̄₀,ₙ`, namely `2^(n-1) - n - 1` (stable 2-cluster partitions). -/
def boundaryCount (n : Nat) : Nat := 2 ^ (n - 1) - n - 1

/-! ##########################################################################
    ##  MAIN THEOREMS — general statements (deep; discharged against Mathlib)
    ########################################################################## -/

/-- **Proposition 4.1 (Möbius invariance of the cross-ratio).**
    For an invertible `g`, the cross-ratio is unchanged.
    General proof needs the ring identity
    `det2 (g·u) (g·v) = g.det · det2 u v`; deferred (no `ring` in core). -/
theorem crossRatio_mobius_invariant
    (g : Mobius) (hg : g.det ≠ 0) (x1 x2 x3 x4 : Vec) :
    crossRatio (applyMobius g x1) (applyMobius g x2)
               (applyMobius g x3) (applyMobius g x4)
      = crossRatio x1 x2 x3 x4 := by
  sorry  -- Paper Proposition 4.1

/-- The bilinear identity powering Proposition 4.1:
    `det2 (g·u) (g·v) = det(g) · det2 u v`. Deferred (needs `ring`). -/
theorem det2_apply (g : Mobius) (u v : Vec) :
    det2 (applyMobius g u) (applyMobius g v) = g.det * det2 u v := by
  sorry  -- Paper eq. (4.5), engine of Proposition 4.1

/-- **Theorem 4.2 (the cross-ratio trivializes M₀,₄), coordinate form.**
    The computational core: normalizing `(x₂,x₃,x₄) ↦ (1,0,∞)` sends `x₁` to the
    cross-ratio, i.e. its normalized affine coordinate equals
    `crossRatio x1 x2 x3 x4`.  This is a single algebraic identity, NOT by itself
    the full completeness claim; the "complete invariant of distinct ordered
    quadruples" statement is `crossRatio_generates_invariants` below.
    General proof deferred (needs `ring`/`field_simp`). -/
theorem crossRatio_trivializes_M04 (x1 x2 x3 x4 : Vec)
    (hd : crDen x1 x2 x3 x4 ≠ 0) :
    (applyMobius (normalize x2 x3 x4) x1).a
      = crossRatio x1 x2 x3 x4 * (applyMobius (normalize x2 x3 x4) x1).b := by
  sorry  -- Paper Theorem 4.2

/-- **Proposition 4.6 (completeness of the cross-ratio).**
    Every rational function of four points that (a) is invariant under the
    simultaneous Möbius action AND (b) is well-defined on `ℙ¹` (invariant under
    independent rescaling of each point's homogeneous coordinates) factors
    through the single cross-ratio.

    Hypothesis (b) (`hproj`) is essential and is precisely what a `Vec` model of
    raw coordinate pairs otherwise lacks: without it there are Möbius-invariant
    functions such as `det2 x1 x2 / det2 x3 x4` that do NOT factor through the
    cross-ratio, so the statement would be *false*.  With both hypotheses it is
    the genuine classical completeness theorem; its proof needs the field /
    invariant-theory machinery of Mathlib. -/
theorem crossRatio_generates_invariants
    (φ : Vec → Vec → Vec → Vec → Rat)
    (hφ : ∀ (g : Mobius), g.det ≠ 0 → ∀ x1 x2 x3 x4,
            φ (applyMobius g x1) (applyMobius g x2)
              (applyMobius g x3) (applyMobius g x4) = φ x1 x2 x3 x4)
    (hproj : ∀ (t1 t2 t3 t4 : Rat), t1 ≠ 0 → t2 ≠ 0 → t3 ≠ 0 → t4 ≠ 0 →
              ∀ x1 x2 x3 x4,
                φ ⟨t1 * x1.a, t1 * x1.b⟩ ⟨t2 * x2.a, t2 * x2.b⟩
                  ⟨t3 * x3.a, t3 * x3.b⟩ ⟨t4 * x4.a, t4 * x4.b⟩
                  = φ x1 x2 x3 x4) :
    ∃ ψ : Rat → Rat, ∀ x1 x2 x3 x4,
      -- The four points must be pairwise projectively DISTINCT.  The cross-ratio
      -- is a complete invariant only of distinct ordered quadruples: without
      -- distinctness a function such as `fun a b _ _ => if det2 a b = 0 then 1 else 0`
      -- is both Möbius- and rescaling-invariant yet does not factor through the
      -- cross-ratio (it separates the degenerate tuple `x1 = x2` from generic ones).
      (det2 x1 x2 ≠ 0 ∧ det2 x1 x3 ≠ 0 ∧ det2 x1 x4 ≠ 0 ∧
       det2 x2 x3 ≠ 0 ∧ det2 x2 x4 ≠ 0 ∧ det2 x3 x4 ≠ 0) →
      φ x1 x2 x3 x4 = ψ (crossRatio x1 x2 x3 x4) := by
  sorry  -- Paper: Proposition 4.6 (completeness of the cross-ratio, distinct points)

/-! ##########################################################################
    ##  VERIFIED INSTANCES — real, machine-checked (native_decide / decide)
    ########################################################################## -/

/-- The anharmonic orbit always has exactly six ordered entries (Lemma 4.8). -/
theorem anharmonicOrbit_length (r : Rat) : (anharmonicOrbit r).length = 6 := rfl

/-- **Example 4.7.**  `r(3,1,0,∞) = 3`. -/
theorem crossRatio_example :
    crossRatio (finite 3) (finite 1) (finite 0) infinity = 3 := by
  native_decide

/-- **Example 4.7.**  The anharmonic orbit of `3` is `{3,1/3,-2,-1/2,3/2,2/3}`. -/
theorem anharmonicOrbit_example :
    anharmonicOrbit 3 = [3, 1/3, -2, -1/2, 3/2, 2/3] := by
  native_decide

/-- **Proposition 4.1, verified instance.**  For `g(x) = (2x+1)/(x+1)`
    (det `= 1 ≠ 0`) and four sample points, the cross-ratio is invariant. -/
theorem mobius_invariance_instance :
    let g : Mobius := ⟨2, 1, 1, 1⟩
    crossRatio (applyMobius g (finite 5)) (applyMobius g (finite 2))
               (applyMobius g (finite (-3))) (applyMobius g (finite 7))
      = crossRatio (finite 5) (finite 2) (finite (-3)) (finite 7) := by
  native_decide

/-- The same, with the point at infinity as one argument. -/
theorem mobius_invariance_instance_inf :
    let g : Mobius := ⟨2, 1, 1, 1⟩
    crossRatio (applyMobius g (finite 5)) (applyMobius g (finite 2))
               (applyMobius g (finite (-3))) (applyMobius g infinity)
      = crossRatio (finite 5) (finite 2) (finite (-3)) infinity := by
  native_decide

/-- **Theorem 4.2, verified instance.**  The normalization sends
    `(x₂,x₃,x₄)` to `(1,0,∞)`. -/
theorem normalize_sends_frame :
    let g := normalize (finite 2) (finite (-3)) (finite 7)
    (applyMobius g (finite 2)).a / (applyMobius g (finite 2)).b = 1      -- ↦ 1
    ∧ (applyMobius g (finite (-3))).a / (applyMobius g (finite (-3))).b = 0 -- ↦ 0
    ∧ (applyMobius g (finite 7)).b = 0 := by                              -- ↦ ∞
  native_decide

/-- **Theorem 4.2, verified instance.**  The image of `x₁` under the
    normalization is exactly the cross-ratio `λ`. -/
theorem normalize_image_is_crossRatio :
    let g := normalize (finite 2) (finite (-3)) (finite 7)
    (applyMobius g (finite 5)).a / (applyMobius g (finite 5)).b
      = crossRatio (finite 5) (finite 2) (finite (-3)) (finite 7) := by
  native_decide

/-- **Lemma 4.8, verified instance.**  The harmonic value `r = -1` has an
    orbit that collapses to three distinct values (here shown as a length-6
    list with repeats). -/
theorem harmonic_orbit_collapses :
    anharmonicOrbit (-1) = [-1, -1, 2, 1/2, 1/2, 2] := by
  native_decide

/-- Composition with the identity Möbius map (concrete instance). -/
theorem compose_id_instance :
    composeMobius idMobius ⟨2, 1, 1, 1⟩ = (⟨2, 1, 1, 1⟩ : Mobius) := by
  native_decide

/-! ### Moduli-space facts (Nat, decidable) -/

theorem dim_M04 : moduliDimension 4 = 1 := rfl
theorem dim_M05 : moduliDimension 5 = 2 := rfl

/-- `M₀,₄` has three boundary divisors (the punctures `0,1,∞`). -/
theorem boundary_M04 : boundaryCount 4 = 3 := by decide

/-- `M₀,₅` has ten boundary divisors (the pentagon of the degree-5 del Pezzo). -/
theorem boundary_M05 : boundaryCount 5 = 10 := by decide

theorem boundary_M06 : boundaryCount 6 = 25 := by decide

/-- **Proposition 4.10 (values live in `F^×`).**  `F^× ⊗ ℚ ≅ Ext¹(ℚ(0),ℚ(1))`
    is the weight-one part `𝓛_G(F)₁` of the Goncharov Lie coalgebra (Rung III/IV).
    The concrete shadow provable here is that the cross-ratio of a generic frame
    is a *unit* of the value field `F = ℚ`, i.e. a genuine element of `F^×`. -/
theorem crossRatio_valued_in_units :
    crossRatio (finite 3) (finite 1) (finite 0) infinity ≠ 0 := by
  native_decide

/-- Every value in the anharmonic orbit of a unit `r` is again a unit of `F^×`:
    the anharmonic group acts on `F^× \ {1}`, the weight-one observables. -/
theorem anharmonicOrbit_units :
    ((anharmonicOrbit 3).all (fun q => q != 0)) = true := by
  native_decide

end KinematicDomains
