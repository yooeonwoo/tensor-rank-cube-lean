# Generic Rank of Complex Cubic Tensors (Lickteig 1985) in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642438.svg)](https://doi.org/10.5281/zenodo.24642438)

A standalone, sorry-free Lean 4 / Mathlib formalization of **Thomas Lickteig's (1985) theorem** on the generic rank of complex $n \times n \times n$ tensors (`Arxiv.«0805.3777».isGenericRank_cube` from `google-deepmind/formal-conjectures`):

> For every $n \ge 1$ with $n \neq 3$, the generic rank of complex $n \times n \times n$ tensors is
> $$\operatorname{grank}(n, n, n) = \left\lceil \frac{n^3}{3n - 2} \right\rceil.$$
> That is, the set of complex tensors $T \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^n$ (`Holor ℂ [n, n, n]`) with `T.cprank = n ^ 3 ⌈/⌉ (3 * n - 2)` contains a dense open set.

> **Scope note:** This repository proves the known cubic-tensor theorem `isGenericRank_cube` ($n \neq 3$). The exceptional $3 \times 3 \times 3$ case has generic rank $5$ (recorded separately as `isGenericRank_three_odd` at $p = 1$). Neither the open general Friedland conjecture (`isGenericRank_of_le_critical`) nor the open maximal rank problem for cubic tensors (`isMaxRank_cube`) is affected.

## Theorem Statement

In [`Challenge.lean`](Challenge.lean) and [`Solution.lean`](Solution.lean) (matching `FormalConjectures/Arxiv/0805.3777/TensorRank.lean` verbatim in type, using canonical namespace `TensorRankCube` for Palomar Comparator compatibility):

```lean
namespace TensorRankCube

noncomputable scoped instance instTopologicalSpaceHolor {ds : List ℕ} :
    TopologicalSpace (Holor ℂ ds) :=
  inferInstanceAs <| TopologicalSpace (HolorIndex ds → ℂ)

def IsGenericRank (ds : List ℕ) (r : ℕ) : Prop :=
  ∃ U : Set (Holor ℂ ds), IsOpen U ∧ Dense U ∧ ∀ T ∈ U, T.cprank = r

theorem isGenericRank_cube {n : ℕ} (hn : 1 ≤ n) (hn3 : n ≠ 3) :
    IsGenericRank [n, n, n] (n ^ 3 ⌈/⌉ (3 * n - 2))
```

## Proof Overview

Implemented in [`TensorRankCube/Proof.lean`](TensorRankCube/Proof.lean) (3,678 lines, zero `sorry`, zero `native_decide`, standard axioms `[propext, Quot.sound, Classical.choice]` only):

1. **Lower bound (all $n \ge 1$):** Covers tensors of CP-rank $< \lceil n^3 / (3n - 2) \rceil$ by finitely many normalized polynomial charts whose Jacobian dimension is strictly smaller than $n^3$, showing their union has empty interior / dense open complement.
2. **Terracini tangent-map bridge:** Shows that a surjective differential of the $r$-term rank-1 sum parametrization at a single point implies algebraic independence and, via Chevalley's theorem and the Nullstellensatz, produces a dense open set of tensors of rank at most $r$.
3. **Small dimensions ($n \le 8, n \neq 3$):** Explicitly constructs spanning tangent configurations for $n \in \{1, 2, 4, 5, 6, 7, 8\}$.
4. **Inductive box-splitting ($n \ge 9$):** Adapts the Terracini splitting method of Bürgisser–Clausen–Shokrollahi (1997) and Abo–Ottaviani–Peterson (2009) to boxes carrying tangent points and single lines, using a two-side cut for the $n = 11$ obstruction and reducing every residue class mod $9$ via explicit cut trees to thickness-1 boxes and base cells.

## Verification

```bash
lake exe cache get
lake build Challenge TensorRankCube Solution
lake env leanchecker Solution
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
```

## Attribution & Provenance

- **Mathematical sources:**
  - T. Lickteig, *Typical tensorial rank*, Linear Algebra Appl. **69** (1985), 95–120, https://doi.org/10.1016/0024-3795(85)90070-9.
  - H. Abo, G. Ottaviani, C. Peterson, *Induction for secant varieties of Segre varieties*, Trans. Amer. Math. Soc. **361** (2009), 767–792, https://doi.org/10.1090/S0002-9947-08-04725-9.
  - P. Bürgisser, M. Clausen, M. A. Shokrollahi, *Algebraic Complexity Theory*, Springer, 1997, https://doi.org/10.1007/978-3-662-03338-8.
  - S. Friedland, *On the generic and typical ranks of 3-tensors*, Linear Algebra Appl. **436** (2012), 478–497, https://doi.org/10.1016/j.laa.2011.05.008 (`arXiv:0805.3777`).
- **Upstream statement:** `google-deepmind/formal-conjectures` (`FormalConjectures/Arxiv/0805.3777/TensorRank.lean`, Apache-2.0).
- **Open Math Agents PR:** [`lefttosolve2/open-math-agents#36689`](https://github.com/lefttosolve2/open-math-agents/pull/36689).
- **Formalization & verification:** Developed under human direction by Eonwoo Yoo (`@yooeonwoo`) with multi-model AI assistance (`gpt-6.2-astra`, `claude-fable-5-2`, `gemini-4-neon`).

## License

Apache License 2.0 (see [`LICENSE`](LICENSE)).
