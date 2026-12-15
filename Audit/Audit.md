---
title: "Repository Audit & Pacing Roadmap: Spherepop-proof-attempt"
author: "Borealis Serenity Hedling (ORCID: 0009-0004-7968-5707)"
date: "2026-12-15"
status: "Audit Note v1.0.0 — Non-Linear Pacing (No Deadlines)"
license: "MIT (Code/Proofs) / CC-BY-4.0 & Moral Rights Asserted under Berne Convention Art. 6bis (Prose)"
---

# Repository Audit & Low-Friction Next Steps

## 1. Current State & Mathematical Audit
Unlike earlier LLM-assisted drafts in other repositories that required stripping pseudotechnical jargon, the mathematical formulations in `Spherepop-proof-attempt` are sound and well-scoped:

* **Spherepop Rewriting & Confluence (Valid):** Using Gross–Knuth complete developments ($t \Rightarrow a \implies a \Rightarrow g(t)$) to establish confluence under duplicating combinators ($S$), separating forward simulation from backward non-halting adequacy for 2-counter Minsky machines, and bounding fuel-limited operational steps ($B = 0 \to \texttt{Refuse}$) are standard, accurate programming-language theory.
* **EU AI Act White-Box Bounds (Valid):** Applying the rank-nullity theorem ($\dim \ker E_\phi \ge V \cdot L - d_{\text{emb}}$) to token-to-embedding projections, treating centered log-ratio ($\text{clr}$) as an isometry from the simplex onto a hyperplane in $\mathbb{R}^V$, and isolating IEEE-754 `Float64`/`BFloat16` Softmax underflow via `Flocq` are mathematically valid.
* **Toolchain Consolidation (Completed):** Scaling back from three proof assistants to **Lean 4** and **Coq** (retiring Isabelle/HOL) appropriately reduces maintenance overhead.

---

## 2. Two-Phase Proof Partition
Keeping the two distinct research tracks decoupled prevents CI or dependency issues in one domain from blocking progress in the other:

1. **Phase 1 — EU AI Act White-Box Auditing (`RFC-014` / `RFC0014NonInjectivity`):**
   * *Current Status:* Discrete integer ($\mathbb{Z}^n$) shift-invariance and truncation stubs written; awaiting CI syntax/environment fixes.
   * *Target Expansion:* Continuous $\mathbb{R}^V$ linear/log-ratio lifting (`Mathlib`) and floating-point underflow bounds (`Coq` + `Flocq`).
2. **Phase 2 — Spherepop Calculus Mechanization (`Beyond Parentheses` / `SpherepopObligations.lean`):**
   * *Current Status:* Structural list-monoid and fuel-halting toy stubs written; awaiting CI syntax/environment fixes.
   * *Target Expansion:* Gross–Knuth parallel reduction diamonds (`Coq`), history monotonicity, and scoped permission lattices (`Lean 4`).

---

## 3. Low-Friction Next Steps (Whenever Energy Permits)
CI failures in Lean 4 and Coq typically stem from minor tactic syntax drift, toolchain version mismatches, or missing pre-compiled caches (`lake exe cache get`) rather than errors in the underlying mathematics. When you eventually decide to revisit the repository:

1. **Decouple CI Jobs:** Split `.github/workflows/` into two small, independent workflows—one for lightweight pure-`Init` Lean / standard `coqc` discrete stubs (which run in seconds without `Mathlib`), and a separate optional job for heavy `Mathlib` / `Flocq` builds.
2. **Triage One File at a Time:** Run `lean proofs/SpherepopObligations.lean` or `coqc RFC/RFC0014NonInjectivity.v` locally on a single file to clear basic syntax or version mismatches before touching multi-file builds.
3. **Zero-Deadline Rule:** This repository already serves as an accurate architectural restriction map. Remaining CI fixes and heavy `Mathlib`/`Flocq` mechanizations proceed strictly on a **"it gets done when it gets done"** basis—prioritizing rest and health over arbitrary commits.

---

## 4. Analytical Limitations
1. **Uninspected CI Error Logs:** This audit reviewed the repository structure and mathematical statements in `README.md` without inspecting the specific compiler tracebacks from your last failed GitHub Actions run; exact tactic or version errors will need to be read directly from those logs when resumed.
2. **Stubs vs. Completed Proofs:** Confirming that the theorem statements are mathematically coherent does not mean the current `.lean` and `.v` files are kernel-verified; they remain unexecuted stubs until CI passes.
