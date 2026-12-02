# Spherepop Claim Status & Open Proof Obligations (`PROOF_OBLIGATIONS.md`)

**Status:** Active Verification Ledger  
**Scope:** Circle Calculus, Four-Primitive Event Model (`SPEC.md`), `SPHIST/1` Implementations, & `RFC/` Triad  

---

## Obligation 1: Circle Calculus Confluence Under `safe` Scope & `u` Absorption Modes

* **Mathematical Issue:**  
  Under unrestricted scope rules or `u` absorption, a redex inside an unclosed bracket boundary can duplicate or erase an outer pending contraction, violating local confluence ($t \to t_1 \land t \to t_2 \implies \exists t_3, t_1 \to^* t_3 \land t_2 \to^* t_3$).
* **Proposed Mathematical Fix:**  
  1. **Bracket-Parity Stratification:** Index every bracket scope by its nesting level $d \in \mathbb{N}$ and forbid inner reductions from crossing open scope boundaries unless inner arguments satisfy an explicit `Settled(d)` predicate.
  2. **Takahashi Parallel-Reduction Translation:** Define a complete development operator $t^*$ that simultaneously contracts all admissible redexes at level $d$, proving $t \Rightarrow t' \implies t' \Rightarrow t^*$ by structural induction on bracket depth.

---

## Obligation 2: Confluence & Normalization Under Duplication (Universality Transition)

* **Mathematical Issue:**  
  Introducing structural duplication enables fixed-point combinators ($\Omega$-style non-terminating loops), invalidating unconditional termination proofs.
* **Proposed Mathematical Fix:**  
  1. **Stratified Step-Index / Fuel Semantics:** Parameterize evaluation judgments by a monotonic budget $B \in \mathbb{N}$: $H \vdash \langle t, B \rangle \Downarrow \langle v, B' \rangle$ with $B' \le B$, emitting `Refuse(BUDGET_EXCEEDED)` when $B = 0$.
  2. **Coinductive / Weak Confluence for Open Terms:** Separate *termination* (guaranteed for all fuel-bounded runs) from *Church–Rosser confluence* (proved via Tait–Martin-Löf parallel reduction on raw terms independent of termination).

---

## Obligation 3: Four-Primitive Algebra & Cross-Language `SPHIST/1` Replay Determinism

* **Mathematical Issue:**  
  `SPEC.md` asserts that all higher-order constructs (`Merge`, `Sphere`, `Choice`, `Link`, `Unlink`, `Nest`, `SetMeta`) reduce strictly to `{Pop, Refuse, Bind, Collapse}`, and that independent histories compose via `Meld` without introducing concurrency anomalies across Rust, Go, C, and Python.
* **Proposed Mathematical Fix:**  
  1. **Quotient-Equivalence Proof:** Prove in `proofs/SpherepopObligations.lean` that `Merge(a, b) := Collapse(Bind(a, b), R_id)` satisfies commutativity and associativity up to admissible history isomorphism.
  2. **Replay-Homomorphism Invariant:** Formalize `replay(meld(H1, H2)) = replay(H2) ∘ replay(H1)` when `H1` and `H2` have disjoint event IDs, backed by automated differential fuzzing (`scripts/verify_sphist_parity.py`).

---

## Obligation 4: Kernel Execution of `RFC/` Triad & Real/Float Lifting

* **Mathematical Issue:**  
  Unrun proof scripts carry zero epistemic weight (`RFC-015`), and discrete integer ($\mathbb{Z}^n$) non-injectivity models omit IEEE-754 subnormal underflow and Softmax shift-invariance rounding drift.
* **Proposed Mathematical Fix:**  
  1. Enforce automated CI checking of `RFC0014NonInjectivity.lean`, `RFC0014NonInjectivity.v`, and `RFC0014NonInjectivity.thy`.
  2. Prove floating-point stability bounds: $|\text{clr}(\sigma(z))_i - (z_i - \bar{z})| \le (V + 1)\epsilon_{\text{mach}}$ whenever $\max_j z_j - \min_j z_j < \ln(1/\epsilon_{\text{mach}})$.
