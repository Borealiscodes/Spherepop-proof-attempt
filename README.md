### Under Construction 🏗 Not Authoritative

# Spherepop Verification & Proof-Obligation Resolution (`Borealiscodes/spherepop`)

> *"Computation is not the transformation of state, but the irreversible growth of an admissible history."*

This research fork extends `standardgalactic/spherepop` with an explicit **Verification & Proof-Obligation Resolution Layer** (`PROOF_OBLIGATIONS.md`, `proofs/`, `scripts/`, and `RFC/`). Its purpose is to separate lightweight discrete verification models from the heavy analytical and rewriting-system proof obligations required by Spherepop's circle calculus, its four-primitive event model (`SPEC.md`), its multi-language `SPHIST/1` kernels (`Rust`, `Go`, `C`, `Python`), and its `RFC/` audit series.

---

## Epistemic Status & Current Repository Reality

* **No Active GitHub Actions CI Yet:** All files in `proofs/`, `scripts/`, and `RFC/` are currently **unexecuted in GitHub CI**. Per `RFC-015` and `RFC-017`, unrun proof scripts carry zero kernel-checked weight until verified by an automated runner (`lean` + `Mathlib`, `coqc` + `Flocq`, `isabelle build`).
* **Toy Discrete Stubs vs. Heavy Mathematical Formalization:**
  * What exists right now (`proofs/SpherepopObligations.lean` and `RFC/RFC0014NonInjectivity.{lean,v,thy}`) are **pure-`Init` / standard-library discrete integer models** ($\mathbb{Z}^n$, finite lists, and single-step size bounds).
  * Discharging the actual Spherepop calculus theorems and continuous neural-manifold bounds requires **full `Mathlib` (Lean 4) and `Coq.Reals` / `Flocq` (Coq) mechanization**—which prompted authoring **`RFC/RFC-017.md`** to map the exact boundary between finite-domain capsule checks (`g8t.is`), pure-`Init` stubs, and heavy `Mathlib`/Coq obligations.

---

## Architecture & Directory Map

| Path | Role | Current Epistemic & Execution Status |
| :--- | :--- | :--- |
| **`PROOF_OBLIGATIONS.md`** | Master ledger separating proved claims from open mathematical obligations and fixes | Active Ledger (Draft) |
| **`proofs/SpherepopObligations.lean`** | Pure-`Init` Lean 4 structural toy stub (list append-monoid & fuel-0 halt) | Unrun in CI; requires `Mathlib` expansion |
| **`scripts/verify_sphist_parity.py`** | Zero-dependency Python SHA-256 chain & `Meld` differential auditor | Local CLI script (unwired in CI) |
| **`RFC/RFC14.md` – `RFC-017.md`** | EU AI Act white-box bounds (`RFC-014`), polyglot limits (`RFC-015`), state-vs.-trait (`RFC-016`), & assurance tiers (`RFC-017`) | Active Research Specs |
| **`RFC/RFC0014NonInjectivity.{lean,v,thy}`** | Three-prover discrete integer ($\mathbb{Z}^n$) shift-invariance & truncation triad | Unrun in CI; requires $\mathbb{R}^V$ / `Float64` lifting |

---

## Summary of Open Proof Obligations & Heavy Mathematical Fixes

1. **Circle Calculus Confluence Beyond Settled Modes (`safe` scope & `u` absorption):**
   * *Mathematical Gap:* Confluence in upstream `spherepop-kernel` is proved only for `settled` absorption and scope modes. Under `safe` scope, `u` absorption, or unrestricted scope rules, inner redexes can duplicate or erase pending boundary contractions.
   * *Required Heavy Formalization (`Lean 4 + Mathlib` / `Coq`):* Formalize the full SK-bracketed term algebra, capture-avoiding substitution, reflexive-transitive multi-step closure ($\to^*$), bracket-depth stratification ($\text{depth}(b) \le k$), and **Tait–Martin-Löf parallel reduction diamonds** ($t \Rightarrow t' \implies t' \Rightarrow t^*$) via `Mathlib.Order.WellFounded` lexicographic measures ($\mu: \text{Term} \to \mathbb{N}^2$).
2. **Duplication & Universality Termination Bounds:**
   * *Mathematical Gap:* Adding structural duplication moves Spherepop from a terminating circle calculus to Turing-complete computation ($\Omega$-style non-terminating loops).
   * *Required Heavy Formalization (`Lean 4 + Mathlib` / `Coq`):* Mechanize **step-indexed logical relations** and fuel-bounded operational judgments ($H \vdash \langle t, B \rangle \Downarrow \langle v, B' \rangle$ with $B' \le B$, emitting `Refuse(BUDGET_EXCEEDED)` at $B = 0$), separating fuel-bounded strong normalization from Church–Rosser confluence on raw terms.
3. **Four-Primitive Algebra & Cross-Kernel `SPHIST/1` Behavioral Bisimulation:**
   * *Mathematical Gap:* Derived constructors (`Sphere`, `Merge`, `Choice`, `Link`, `Unlink`, `Nest`, `SetMeta`) and `Meld` composition across `spherepop-kernel/` (Rust), `spherepop-go/`, `compiler/` (C), and `experiments/flat/` (Python) are only fixture-tested, not bisimulation-proved.
   * *Required Heavy Formalization (`Lean 4 + Mathlib` / `Coq`):* Prove quotient-isomorphism for derived constructors (`Merge(a,b) := Collapse(Bind(a,b), R_id)`), formalize the **Free Monoid Replay Homomorphism** ($\llbracket H_1 \oplus_{\text{Meld}} H_2 \rrbracket = \llbracket H_2 \rrbracket \circ \llbracket H_1 \rrbracket$) for disjoint event IDs, and prove small-step decoder equivalence on `SPHIST/1` wire frames.
4. **Continuous Analytical Lifting & IEEE-754 Floating-Point Bounds (`RFC-014` / `RFC-017`):**
   * *Mathematical Gap:* Our current `RFC0014NonInjectivity.{lean,v,thy}` triad proves non-injectivity only over discrete integers ($\mathbb{Z}^n$), and `Python-companion.py` demonstrates embedding collapse empirically rather than analytically.
   * *Required Heavy Formalization (`Mathlib.Analysis` / `Coq Flocq`):*
     * Lift shift-invariance and Aitchison $\text{clr}$ isometries to $\mathbb{R}^V$ using `Mathlib.Analysis.SpecialFunctions.Log` (`Real.exp`, `Real.log`) and bound IEEE-754 `Float64`/`BFloat16` catastrophic cancellation via `Flocq` ($|\text{clr}(\sigma(z))_i - (z_i - \bar{z})| \le (V + 1)\epsilon_{\text{mach}}$).
     * Formalize the **Linear Algebra Dimensionality Kernel** in `Mathlib.LinearAlgebra` proving $\dim \ker E_\phi \ge V \cdot L - d_{\text{emb}}$ for any embedding projection $E_\phi: \mathbb{R}^{V \cdot L} \to \mathbb{R}^{d_{\text{emb}}}$ with $d_{\text{emb}} \ll V \cdot L$.
5. **GitHub Actions CI Feasibility & Caching Architecture:**
   * *Engineering Reality:* Compiling full `Mathlib` from source on standard GitHub-hosted runners exceeds free-tier job timeouts unless pre-built `.olean` caches (`leanprover-community/mathlib4` via `lake exe cache get`) are used alongside lightweight `apt` Coq (`coq` + `flocq`) containers. Testing whether GitHub Actions can reliably discharge both the lightweight `Init` triad and cached `Mathlib` targets within CI time/memory budgets is an explicit next milestone.
