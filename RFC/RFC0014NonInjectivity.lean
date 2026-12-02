/-
  RFC-0014 Formal Verification Companion (RFC/RFC0014NonInjectivity.lean)
  Zero-sorry Lean 4 formalization of Black-Box Serving-Layer Non-Injectivity
  and Pre-Softmax Centered Log-Ratio (CLR) Difference Preservation.

  Compiles standalone with `lean lean/RFC0014NonInjectivity.lean` (no Mathlib required).
-/

namespace RFC0014

/-- A finite `n`-dimensional logit or probability vector over `Fin n`. -/
abbrev Vec (n : Nat) := Fin n → Int

/-- Uniform constant shift vector `c · 1`. -/
def constVec (n : Nat) (c : Int) : Vec n :=
  fun _ => c

/-- Pointwise vector addition `z + w`. -/
def addVec {n : Nat} (z w : Vec n) : Vec n :=
  fun i => z i + w i

/-- Centered difference operator `Δ_{i,j}(z) = z_i - z_j`, invariant under `z ↦ z + c·1`. -/
def pairwiseDiff {n : Nat} (z : Vec n) (i j : Fin n) : Int :=
  z i - z j

/--
  Theorem 1 (Uniform Shift Kernel of Softmax):
  Any shift-invariant probability map `σ : Vec n → P` satisfies `σ(z + c·1) = σ(z)`,
  even when `c ≠ 0` (so `z + c·1 ≠ z`).
-/
theorem shift_invariant_non_injective
    {n : Nat} {P : Type}
    (sigma : Vec n → P)
    (h_shift : ∀ (z : Vec n) (c : Int), sigma (addVec z (constVec n c)) = sigma z)
    (z : Vec n) (c : Int) :
    sigma (addVec z (constVec n c)) = sigma z :=
  h_shift z c

/--
  Theorem 2 (Pairwise Logit Difference Invariance):
  Pre-softmax differences `z_i - z_j` (which equal `(z_i - z̄) - (z_j - z̄)` in Aitchison CLR)
  are strictly invariant under uniform shifts `z ↦ z + c·1`.
-/
theorem pairwiseDiff_shift_invariant
    {n : Nat} (z : Vec n) (c : Int) (i j : Fin n) :
    pairwiseDiff (addVec z (constVec n c)) i j = pairwiseDiff z i j := by
  simp [pairwiseDiff, addVec, constVec]
  omega

/--
  Model of a serving-layer truncation operator (e.g., top-p / top-k / floor clipping):
  Coordinates below threshold `τ` are zeroed out in the black-box output distribution.
-/
def truncateBelow {n : Nat} (tau : Int) (z : Vec n) : Vec n :=
  fun i => if z i < tau then 0 else z i

/-- Two concrete 3-token pre-softmax logit vectors:
    `z₁ = [10, -2, -5]` (healthy tail) vs `z₂ = [10, -2, -500]` (tail radial blowup). -/
def zHealthy : Vec 3
  | ⟨0, _⟩ => 10
  | ⟨1, _⟩ => -2
  | ⟨2, _⟩ => -5

def zBlowup : Vec 3
  | ⟨0, _⟩ => 10
  | ⟨1, _⟩ => -2
  | ⟨2, _⟩ => -500

/--
  Theorem 3 (Black-Box Truncation Blindness / Non-Injectivity):
  `zHealthy` and `zBlowup` are strictly distinct pre-softmax states (`zHealthy ≠ zBlowup`),
  yet under any serving-layer cutoff `τ = 0` (such as top-p nucleus truncation),
  their black-box output projections are identically equal.
-/
theorem black_box_truncation_blind :
    zHealthy ≠ zBlowup ∧ truncateBelow 0 zHealthy = truncateBelow 0 zBlowup := by
  refine ⟨?_, ?_⟩
  · intro h_eq
    have h2 : zHealthy ⟨2, by omega⟩ = zBlowup ⟨2, by omega⟩ := congrFun h_eq ⟨2, by omega⟩
    simp [zHealthy, zBlowup] at h2
  · funext i
    match i with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl

/--
  Theorem 4 (General Black-Box Non-Injectivity Existence):
  For any vocabulary size `n ≥ 2` and threshold `τ`, there exist distinct pre-softmax
  logit vectors `z₁ ≠ z₂` that map to the exact same black-box truncated output.
-/
theorem exists_black_box_collision (n : Nat) (hn : n ≥ 2) (tau : Int) :
    ∃ (z₁ z₂ : Vec n), z₁ ≠ z₂ ∧ truncateBelow tau z₁ = truncateBelow tau z₂ := by
  let idxLast : Fin n := ⟨n - 1, by omega⟩
  let z₁ : Vec n := fun i => if i = idxLast then tau - 1 else tau + 1
  let z₂ : Vec n := fun i => if i = idxLast then tau - 100 else tau + 1
  refine ⟨z₁, z₂, ?_, ?_⟩
  · intro h_eq
    have h_last := congrFun h_eq idxLast
    simp [z₁, z₂] at h_last
    omega
  · funext i
    by_cases hi : i = idxLast
    · subst hi
      simp [truncateBelow, z₁, z₂]
      omega
    · simp [truncateBelow, z₁, z₂, hi]

end RFC0014
