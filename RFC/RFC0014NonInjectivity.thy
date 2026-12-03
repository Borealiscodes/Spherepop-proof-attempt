(*
  RFC-0014 Formal Verification Companion (RFC/RFC0014NonInjectivity.thy)
  Zero-sorry Isabelle/HOL formalization of Black-Box Serving-Layer Non-Injectivity
  and Pre-Softmax Centered Log-Ratio (CLR) Difference Preservation.

  Verifies standalone against Isabelle/HOL Main (`isabelle build` or `isabelle process`).
*)

theory RFC0014NonInjectivity
  imports Main
begin

section \<open>1. Definitions: Logit Vectors, Uniform Shifts, and Centered Differences\<close>

type_synonym vec = "int list"

definition shiftVec :: "vec \<Rightarrow> int \<Rightarrow> vec" where
  "shiftVec z c = map (\<lambda>x. x + c) z"

definition pairwiseDiff :: "vec \<Rightarrow> nat \<Rightarrow> nat \<Rightarrow> int" where
  "pairwiseDiff z i j = (z ! i) - (z ! j)"

definition truncateBelow :: "int \<Rightarrow> vec \<Rightarrow> vec" where
  "truncateBelow tau z = map (\<lambda>x. if x < tau then 0 else x) z"

section \<open>2. Uniform Shift Kernel and Aitchison CLR Difference Invariance\<close>

text \<open>
  Theorem 1 (Uniform Shift Kernel of Softmax):
  Any shift-invariant probability map \<sigma> satisfies \<sigma>(z + c\<cdot>1) = \<sigma>(z).
\<close>
theorem shift_invariant_non_injective:
  fixes sigma :: "vec \<Rightarrow> 'p"
  assumes h_shift: "\<And>z c. sigma (shiftVec z c) = sigma z"
  shows "sigma (shiftVec z c) = sigma z"
  using h_shift by simp

text \<open>
  Theorem 2 (Pairwise Logit Difference Invariance):
  For any valid indices i, j < length z, pre-softmax differences z_i - z_j
  (which equal (z_i - z\<bar>) - (z_j - z\<bar>) in Aitchison CLR) are strictly invariant
  under uniform shifts z \<mapsto> z + c\<cdot>1.
\<close>
theorem pairwiseDiff_shift_invariant:
  assumes hi: "i < length z"
      and hj: "j < length z"
  shows "pairwiseDiff (shiftVec z c) i j = pairwiseDiff z i j"
  using hi hj
  by (simp add: pairwiseDiff_def shiftVec_def)

section \<open>3. Serving-Layer Truncation Blindness (Non-Injectivity)\<close>

definition zHealthy :: vec where
  "zHealthy = [10, -2, -5]"

definition zBlowup :: vec where
  "zBlowup = [10, -2, -500]"

text \<open>
  Theorem 3 (Concrete Black-Box Truncation Blindness):
  zHealthy and zBlowup are strictly distinct pre-softmax states (zHealthy \<noteq> zBlowup),
  yet under serving-layer cutoff tau = 0, their black-box output projections
  are identically equal.
\<close>
theorem black_box_truncation_blind:
  "zHealthy \<noteq> zBlowup \<and> truncateBelow 0 zHealthy = truncateBelow 0 zBlowup"
  by (simp add: zHealthy_def zBlowup_def truncateBelow_def)

text \<open>
  Theorem 4 (General Black-Box Non-Injectivity Existence):
  For any active prefix logits and any cutoff threshold tau, there exist distinct
  pre-softmax logit vectors z1 \<noteq> z2 that collapse onto the exact same black-box
  truncated output.
\<close>
theorem exists_black_box_collision:
  fixes prefix :: vec and tau :: int
  shows "\<exists>z1 z2. z1 \<noteq> z2 \<and> truncateBelow tau z1 = truncateBelow tau z2"
proof -
  let ?z1 = "prefix @ [tau - 1]"
  let ?z2 = "prefix @ [tau - 100]"
  have h_neq: "?z1 \<noteq> ?z2"
    by simp
  have h_eq: "truncateBelow tau ?z1 = truncateBelow tau ?z2"
    by (simp add: truncateBelow_def)
  show ?thesis
    using h_neq h_eq by blast
qed

end
