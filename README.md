### Under Construction 🏗  Not Authoritative 

# Spherepop Verification & Proof-Obligation Resolution (`spherepop`)

> *"Computation is not the transformation of state, but the irreversible growth of an admissible history."*

This repository extends `standardgalactic/spherepop` with an explicit **Verification & Proof-Obligation Resolution Layer** (`PROOF_OBLIGATIONS.md`, `proofs/`, `scripts/`, and `.github/workflows/`). Its goal is to close the formal and differential gaps between Spherepop's four-primitive event calculus (`SPEC.md`), its circle-calculus confluence regimes, its multi-language `SPHIST/1` kernels (`Rust`, `Go`, `C`, `Python`), and its `RFC/` verification triad.

---

## Architecture & Directory Map

| Path | Role | Verification Status |
| :--- | :--- | :--- |
| **`PROOF_OBLIGATIONS.md`** | Master ledger separating proved theorems from open mathematical obligations and fixes | Active Ledger |
| **`proofs/SpherepopObligations.lean`** | Lean 4 formalization of `SPHIST/1` replay determinism, derived primitives, and permission-guarded confluence | Candidate (CI-Gated) |
| **`scripts/verify_sphist_parity.py`** | Zero-dependency differential fuzzer & hash-chain auditor across `Rust`, `Go`, `C`, and `Python` | Executable Gate |
| **`RFC/`** | RFC-0014 through RFC-0016 specifications, audits, and Lean/Coq/Isabelle non-injectivity triad | Active Specs |
| **`.github/workflows/verify_spherepop_obligations.yml`** | Automated CI runner executing Lean 4, Coq, Isabelle/HOL, and `SPHIST/1` differential parity checks | CI Workflow |

---

## Summary of Open Proof Obligations & Mathematical Fixes

1. **Circle Calculus Confluence Beyond Settled Modes (`safe` scope & `u` absorption):**
   * *Issue:* Confluence is currently proved only for `settled` absorption and scope modes; `safe` scope, `u` absorption, and unrestricted scope rules allow non-local redex interference.
   * *Fix:* Restrict contraction via **bracket-depth stratification** ($\text{depth}(b) \le k$) and **decreasing measure termination** ($\mu: \text{Term} \to \mathbb{N}^2$ lexicographically ordered) so parallel reduction satisfies the diamond property under `safe` mode.
2. **Duplication & Universality Termination Bounds:**
   * *Issue:* Adding duplication transitions Spherepop from a terminating circle calculus to Turing-complete computation, breaking global normalization.
   * *Fix:* Enforce **Fuel-Bounded / Linear-Resource Typing** ($\Gamma; \Delta \vdash t : A \downarrow_B$) via Spherepop `BUDGET` guards (`REFUSE:BUDGET_EXCEEDED`), proving strong normalization within bounded step budgets while preserving confluence on normalizable subterms.
3. **Four-Primitive Reduction & `SPHIST/1` Cross-Kernel Equivalence:**
   * *Issue:* Derived constructors (`Sphere`, `Merge`, `Choice`, `Link`, `Unlink`, `Nest`, `SetMeta`) and `Meld` monoidal composition rely on fixture testing across `spherepop-kernel/` (Rust), `spherepop-go/`, `compiler/` (C), and `experiments/flat/` (Python).
   * *Fix:* Mechanize the **Free Monoid Homomorphism** ($\llbracket H_1 \oplus_{\text{Meld}} H_2 \rrbracket = \llbracket H_1 \rrbracket \circ \llbracket H_2 \rrbracket$) in Lean 4 and couple it to property-based fuzzing over randomized `SPHIST/1` event logs.
4. **Executable CI Discharge of the `RFC/` Triad & IEEE-754 Lifting:**
   * *Issue:* `RFC0014NonInjectivity.{lean,v,thy}` must be continuously verified in CI and lifted from $\mathbb{Z}^n$ to IEEE-754 floating-point intervals.
   * *Fix:* Wire all three provers into `.github/workflows/verify_spherepop_obligations.yml` and bound Softmax/CLR rounding error via interval arithmetic ($\epsilon_{\text{mach}} \le 2^{-52}$).
