## Under Construction 🏗 Preliminary Restriction Map — Not Authoritative

> **Epistemic & Scope Disclaimer (`RFC-019`):** This repository (`Borealiscodes/Spherepop-proof-attempt`) is a **preliminary restriction map**, not a completed formal proof suite. It partitions discrete rewriting obligations (`Lean 4`, `Coq`, `Isabelle/HOL`) from continuous numerical tools (`Julia`) and bounded integer execution (`Rust`, `g8t.is`), refusing to force incompatible domains to glue together.
> * **Unexecuted Stubs:** All `.lean`, `.v`, `.thy`, and `.py` files here are currently **unrun in GitHub CI** and represent lightweight discrete integer ($\mathbb{Z}^n$) toy models—not full `Mathlib` or `Flocq` mechanizations of Flyxion's *Beyond Parentheses* (December 2026).
> * **Anti-Sycophancy & Mechanics-First Rule:** LLM-generated scaffolding in `RFC/` is non-binding directional drafting; speculative jargon is stripped in favor of falsifiable mechanics, explicit seam obstructions, and kernel-checked exit codes.


# Spherepop Verification & Proof-Obligation Resolution (`Borealiscodes/spherepop`)

> *"Computation is not the transformation of state, but the irreversible growth of an admissible history."*

This research fork extends `standardgalactic/spherepop` with an explicit **Verification & Proof-Obligation Resolution Layer** (`PROOF_OBLIGATIONS.md`, `proofs/`, `scripts/`, and `RFC/`). Grounded in Flyxion's December 2026 monograph *Beyond Parentheses: A Geometric Foundation for Concurrent Computation through the Spherepop Calculus*, this repository separates exact paper-proved theorems from open conjectures, lightweight discrete verification stubs from heavy `Mathlib` / `Coq` obligations, and symbolic rewriting tools from continuous numerical runtimes.

---

## Epistemic Status & Current Repository Reality

* **No Active GitHub Actions CI Yet:** All files in `proofs/`, `scripts/`, and `RFC/` are currently **unexecuted in GitHub CI**. Per `RFC-015` and `RFC-017`, unrun proof scripts carry zero kernel-checked weight until discharged by an automated runner (`lean` + `Mathlib`, `coqc` + `Flocq`, `isabelle build`).
* **Monograph Anchor (`RFC-018`):** Review of *Beyond Parentheses* (December 2026) fixes the exact formal syntax, circle-count size laws (**Proposition 12.5**), Gross–Knuth parallel reduction (**Theorem 13.2**), bracket abstraction cost (**Theorem 14.1**), and scoped permission intersections (**Theorem 15.4**), while explicitly isolating open problems (the **Chapter 14** non-halting adequacy hypotheses, the **Chapter 15** transport-invariance conjecture, and incoherent DAG path policies) so proof effort is targeted accurately.
* **Toy Discrete Stubs vs. Heavy Mathematical Formalization:**
  * Current proof files (`proofs/SpherepopObligations.lean` and `RFC/RFC0014NonInjectivity.{lean,v,thy}`) are **pure-`Init` / standard-library discrete integer models** ($\mathbb{Z}^n$, finite lists, and single-step size bounds).
  * Discharging the actual Spherepop calculus theorems and continuous neural-manifold bounds requires **full `Mathlib` (Lean 4) and `Coq.Reals` / `Flocq` (Coq) mechanization** (`RFC-017` & `RFC-018`).

---

## Language & Runtime Boundary Matrix Across Ecosystems

To prevent toolchain bloat and category errors across repositories, each mathematical and computational language is restricted to the exact regime where its type system and execution semantics are relevant:

| Language / Runtime | Target Ecosystem | Relevant Mathematical & Systems Regime | Where It Is Excluded (Extra Baggage) |
| :--- | :--- | :--- | :--- |
| **Lean 4 (`Mathlib`)** | `spherepop` & `epistemic-substrate-lab` | Order-theoretic permission lattices ($\pi^*_t(p)$), DAG coherence, history monotonicity ($H \le H'$), and continuous $\mathbb{R}^V$ linear/log-ratio manifolds. | Not an edge runtime binary; heavy `Mathlib` builds must stay decoupled from fast pure-`Init` CI checks. |
| **Coq (`Stdlib` / `Flocq`)** | `spherepop` & `epistemic-substrate-lab` | Inductive rewriting relations (Gross–Knuth parallel reduction diamonds, **Theorem 13.2**), constructive `SPHIST/1` checker extraction, and IEEE-754 `Float64`/`BFloat16` error intervals (`Flocq`). | Not suited for high-throughput matrix numerics or ARM64 edge deployment binaries. |
| **Rust / Go / C / Stdlib Python** | `spherepop` (`SPHIST/1` kernels) | Deterministic event-log replay (`Pop`, `Refuse`, `Bind`, `Collapse`), SHA-256 hash chaining, and cross-kernel fixture parity. | Cannot discharge universal mathematical proofs without external proof assistants or exhaustive finite-domain harnesses (`g8t.is`). |
| **Pure-Rust (`#![forbid(unsafe_code)]`, `FP_OPS=0`) + Flat ASM** | `g8t.is` (`FnCapsule` arena) | Bounded integer primitives (`u8`/`u16` exhaustive checks, 80-vector boundary proofs, `_rdtsc` cycle racing, and `p/q` rationals). | Cannot prove unbounded inductive rewriting theorems or continuous $\mathbb{R}^V$ Softmax/Aitchison inequalities. |
| **Julia (`ManifoldInstruments.jl`)** | `epistemic-substrate-lab` only | Zero-allocation (`@allocated == 0`) Riemannian geometry, matrix exponentials, cellular sheaf Laplacians ($L_{\mathcal{F}}$), and $SO(k)$ depth holonomy. | **Excluded from `spherepop`:** symbolic term rewriting and lattice permissions gain nothing from floating-point array JIT compilation. |

---

## Architecture & Directory Map

| Path | Role | Current Epistemic & Execution Status |
| :--- | :--- | :--- |
| **`PROOF_OBLIGATIONS.md`** | Master ledger separating proved theorems from open mathematical obligations and fixes | Active Ledger (Draft) |
| **`proofs/SpherepopObligations.lean`** | Pure-`Init` Lean 4 structural toy stub (list append-monoid & fuel-0 halt) | Unrun in CI; requires `Mathlib` expansion |
| **`scripts/verify_sphist_parity.py`** | Zero-dependency Python SHA-256 chain & `Meld` differential auditor | Local CLI script (unwired in CI) |
| **`RFC/RFC14.md` – `RFC-018.md`** | EU AI Act white-box bounds (`RFC-014`), polyglot limits (`RFC-015`), state-vs.-trait (`RFC-016`), assurance tiers (`RFC-017`), & monograph mechanization (`RFC-018`) | Active Research Specs |
| **`RFC/RFC0014NonInjectivity.{lean,v,thy}`** | Three-prover discrete integer ($\mathbb{Z}^n$) shift-invariance & truncation triad | Unrun in CI; requires $\mathbb{R}^V$ / `Float64` lifting |

---

## Summary of Open Proof Obligations & Heavy Mathematical Fixes

1. **Circle Calculus Confluence Beyond Settled Modes (`safe` scope & `u` absorption — Ch. 13 & 15):**
   * *Mathematical Gap:* Confluence in upstream `spherepop-kernel` is proved only for `settled` absorption and scope modes. Under `safe` scope, `u` absorption, or unrestricted scope rules where $\pi(\varepsilon) \not\subseteq \pi(\ell)$, inner redexes can duplicate or erase pending boundary contractions.
   * *Required Heavy Formalization (`Coq` & `Lean 4 + Mathlib`):* Mechanize the monograph's Gross–Knuth complete development operator $g(t)$ and triangle property ($t \Rightarrow a \implies a \Rightarrow g(t)$, **Theorem 13.2**) in Coq (`Coq.Relations.Relations`), alongside permission-intersection attenuation ($\pi^*_t(p)$, **Theorem 15.4**) and coherent vs. incoherent DAG path policies in Lean 4 (`Mathlib.Combinatorics.SimpleGraph`).
2. **Duplication & Universality Termination / Adequacy Bounds (Ch. 13 & 14):**
   * *Mathematical Gap:* Duplication via $S$ breaks circle-count size measures (**Proposition 12.5**, **Corollary 12.6**), and the non-halting converse of **Theorem 14.2** depends on two unproved adequacy hypotheses (that non-halting 2-counter Minsky machines compile to terms with no weak head normal form and that translation $T$ reflects absence of normal forms).
   * *Required Heavy Formalization (`Coq` & `Lean 4 + Mathlib`):* Formalize exact bracket-abstraction contraction counts (`steps(M, x)`, **Theorem 14.1**) and fuel-bounded operational judgments ($H \vdash \langle t, B \rangle \Downarrow \langle v, B' \rangle$, emitting `Refuse(BUDGET_EXCEEDED)` at $B = 0$) to separate bounded termination from open-term confluence.
3. **Four-Primitive Algebra & Cross-Kernel `SPHIST/1` Behavioral Bisimulation (Ch. 6–9 & Part XIV):**
   * *Mathematical Gap:* Derived constructors (`Merge`, `Choice`, `Replay`) and `Meld` composition across `spherepop-kernel/` (Rust), `spherepop-go/`, `compiler/` (C), and `experiments/flat/` (Python) are fixture-tested rather than bisimulation-proved.
   * *Required Heavy Formalization (`Lean 4 + Mathlib` & `Coq`):* Prove history prefix monotonicity (**Proposition 6.2**), dependency partial-order schedule equivalence (**Definition 9.1**), and extract a verified `SPHIST/1` reference checker from Coq (`Extraction`).
4. **Continuous Analytical Lifting & IEEE-754 Floating-Point Bounds (`RFC-014` / `RFC-017`):**
   * *Mathematical Gap:* Our current `RFC0014NonInjectivity.{lean,v,thy}` triad proves non-injectivity only over discrete integers ($\mathbb{Z}^n$), and `Python-companion.py` demonstrates embedding collapse empirically rather than analytically.
   * *Required Heavy Formalization (`Mathlib.Analysis` / `Coq Flocq`):* Lift Aitchison $\text{clr}$ isometries to $\mathbb{R}^V$ (`Mathlib.Analysis.SpecialFunctions.Log`), prove $\dim \ker E_\phi \ge V \cdot L - d_{\text{emb}}$ (`Mathlib.LinearAlgebra`), and bound IEEE-754 `Float64`/`BFloat16` Softmax underflow via `Flocq`.
5. **GitHub Actions CI Feasibility & Caching Architecture:**
   * *Engineering Reality:* Compiling full `Mathlib` from source exceeds free-tier GitHub Actions timeouts unless pre-built `.olean` caches (`lake exe cache get`) are separated from lightweight pure-`Init` Lean and `apt` Coq (`coq` + `flocq`) jobs.
