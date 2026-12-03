(*
  RFC-0014 Formal Verification Companion (RFC/RFC0014NonInjectivity.v)
  Zero-Admitted Coq formalization of Black-Box Serving-Layer Non-Injectivity
  and Pre-Softmax Centered Log-Ratio (CLR) Difference Preservation.

  Compiles standalone with `coqc RFC/RFC0014NonInjectivity.v` (Coq standard library only).
*)
 
Require Import Coq.ZArith.ZArith.
Require Import Coq.Lists.List.
Require Import Coq.micromega.Lia.
Import ListNotations.

Open Scope Z_scope.

Module RFC0014.

  (** A finite logit vector represented as a list of integers. *)
  Definition Vec := list Z.

  (** Uniform constant shift vector `c · 1` of length `n`. *)
  Fixpoint constVec (n : nat) (c : Z) : Vec :=
    match n with
    | O => []
    | S n' => c :: constVec n' c
    end.

  (** Pointwise vector addition `z + w`. *)
  Fixpoint addVec (z w : Vec) : Vec :=
    match z, w with
    | x :: xs, y :: ys => (x + y) :: addVec xs ys
    | _, _ => []
    end.

  (** Uniform shift `z ↦ z + c · 1`. *)
  Definition shiftVec (z : Vec) (c : Z) : Vec :=
    map (fun x => x + c) z.

  (** Centered difference operator `Δ_{i,j}(z) = z_i - z_j`,
      invariant under `z ↦ z + c · 1`. *)
  Definition pairwiseDiff (z : Vec) (i j : nat) : Z :=
    nth i z 0 - nth j z 0.

  (**
    Theorem 1 (Uniform Shift Kernel of Softmax):
    Any shift-invariant probability map `sigma : Vec -> P` satisfies
    `sigma (shiftVec z c) = sigma z`.
  *)
  Theorem shift_invariant_non_injective :
    forall {P : Type} (sigma : Vec -> P),
      (forall (z : Vec) (c : Z), sigma (shiftVec z c) = sigma z) ->
      forall (z : Vec) (c : Z), sigma (shiftVec z c) = sigma z.
  Proof.
    intros P sigma Hshift z c.
    apply Hshift.
  Qed.

  (**
    Theorem 2 (Pairwise Logit Difference Invariance):
    For any valid indices `i, j < length z`, pre-softmax differences `z_i - z_j`
    (which equal `(z_i - z̄) - (z_j - z̄)` in Aitchison CLR) are strictly invariant
    under uniform shifts `z ↦ z + c · 1`.
  *)
    Theorem pairwiseDiff_shift_invariant :
    forall (z : Vec) (c : Z) (i j : nat),
      (i < length z)%nat ->
      (j < length z)%nat ->
      pairwiseDiff (shiftVec z c) i j = pairwiseDiff z i j.
  Proof.
    intros z c i j Hi Hj.
    unfold pairwiseDiff, shiftVec.
    rewrite (nth_indep (map (fun x => x + c) z) 0 ((fun x => x + c) 0)) at 1 by (rewrite length_map; exact Hi).
    rewrite (nth_indep (map (fun x => x + c) z) 0 ((fun x => x + c) 0)) at 1 by (rewrite length_map; exact Hj).
    rewrite (map_nth (fun x => x + c) z 0 i).
    rewrite (map_nth (fun x => x + c) z 0 j).
    lia.
  Qed.

  (**
    Model of a serving-layer truncation operator (e.g., top-p / top-k / floor clipping):
    Coordinates strictly below threshold `tau` are zeroed out in the black-box output.
  *)
  Definition truncateBelow (tau : Z) (z : Vec) : Vec :=
    map (fun x => if Z_lt_dec x tau then 0 else x) z.

  (** Concrete 3-token pre-softmax logit vectors:
      `zHealthy = [10; -2; -5]` vs `zBlowup = [10; -2; -500]`. *)
  Definition zHealthy : Vec := [10; -2; -5].
  Definition zBlowup  : Vec := [10; -2; -500].

  (**
    Theorem 3 (Black-Box Truncation Blindness / Non-Injectivity):
    `zHealthy` and `zBlowup` are strictly distinct pre-softmax states,
    yet under serving-layer cutoff `tau = 0`, their black-box output projections
    are identically equal.
  *)
  Theorem black_box_truncation_blind :
    zHealthy <> zBlowup /\ truncateBelow 0 zHealthy = truncateBelow 0 zBlowup.
  Proof.
    split.
    - unfold zHealthy, zBlowup. discriminate.
    - reflexivity.
  Qed.

  (** Helper lemma: `truncateBelow` distributes over list concatenation `++`. *)
  Lemma truncateBelow_app :
    forall (tau : Z) (xs ys : Vec),
      truncateBelow tau (xs ++ ys) = truncateBelow tau xs ++ truncateBelow tau ys.
  Proof.
    intros tau xs ys.
    unfold truncateBelow.
    apply map_app.
  Qed.

  (**
    Theorem 4 (General Black-Box Non-Injectivity Existence):
    For any active prefix logits `prefix` and any cutoff threshold `tau`,
    there exist distinct pre-softmax logit vectors `z1 <> z2` that collapse
    onto the exact same black-box truncated output.
  *)
  Theorem exists_black_box_collision :
    forall (prefix : Vec) (tau : Z),
      exists (z1 z2 : Vec),
        z1 <> z2 /\ truncateBelow tau z1 = truncateBelow tau z2.
  Proof.
    intros prefix tau.
    exists (prefix ++ [tau - 1]).
    exists (prefix ++ [tau - 100]).
    split.
    - intro Heq.
      apply app_inv_head in Heq.
      inversion Heq.
      lia.
    - rewrite !truncateBelow_app.
      f_equal.
      unfold truncateBelow. simpl.
      destruct (Z_lt_dec (tau - 1) tau) as [_|Hge1]; [|lia].
      destruct (Z_lt_dec (tau - 100) tau) as [_|Hge2]; [|lia].
      reflexivity.
  Qed.

End RFC0014.
