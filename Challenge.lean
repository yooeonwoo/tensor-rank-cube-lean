/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.Order.Floor.Div
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Holor
public import Mathlib.Topology.Instances.Complex

@[expose] public section

/-!
# Generic Rank of Complex Cubic Tensors (Lickteig 1985)

For every $n \ge 1$ with $n \neq 3$, the generic rank of complex $n \times n \times n$ tensors is
$\lceil n^3 / (3n - 2) \rceil$, i.e., the tensors in `Holor ℂ [n, n, n]` of CP-rank
`n ^ 3 ⌈/⌉ (3 * n - 2)` contain a dense open set.

This theorem was proved by Thomas Lickteig (*Typical tensorial rank*, Linear Algebra Appl. **69**
(1985), 95–120, Theorem 4.4 and Corollary 4.5). The single exception among cubic formats is
$3 \times 3 \times 3$, whose generic rank is $5$ rather than $\lceil 27 / 7 \rceil = 4$.

This file states `TensorRankCube.isGenericRank_cube` (together with `instTopologicalSpaceHolor`
and `IsGenericRank`) verbatim in type from `google-deepmind/formal-conjectures`
(`FormalConjectures/Arxiv/0805.3777/TensorRank.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`), renaming only the guillemet-escaped upstream
namespace `Arxiv.«0805.3777»` to the canonical Lean identifier `TensorRankCube` for Palomar
Comparator compatibility.

*References:*
- T. Lickteig, *Typical tensorial rank*, Linear Algebra Appl. **69** (1985), 95–120,
  https://doi.org/10.1016/0024-3795(85)90070-9.
- S. Friedland, *On the generic and typical ranks of 3-tensors*, Linear Algebra Appl. **436**
  (2012), 478–497, https://doi.org/10.1016/j.laa.2011.05.008 (`arXiv:0805.3777`).
- H. Abo, G. Ottaviani, C. Peterson, *Induction for secant varieties of Segre varieties*,
  Trans. Amer. Math. Soc. **361** (2009), 767–792,
  https://doi.org/10.1090/S0002-9947-08-04725-9.
- P. Bürgisser, M. Clausen, M. A. Shokrollahi, *Algebraic Complexity Theory*, Springer, 1997,
  https://doi.org/10.1007/978-3-662-03338-8.
-/

namespace TensorRankCube

/-- The space of complex tensors of a fixed format, topologised as the finite-dimensional complex
vector space that it is. -/
noncomputable scoped instance instTopologicalSpaceHolor {ds : List ℕ} :
    TopologicalSpace (Holor ℂ ds) :=
  inferInstanceAs <| TopologicalSpace (HolorIndex ds → ℂ)

/--
`IsGenericRank ds r` says that `r` is the generic rank of complex tensors of format `ds`: the
tensors of rank `r` contain a dense open set.

This is the form the sources establish: the tensors of rank other than the generic rank lie in a
proper algebraic subset [Fri12, Theorem 3.4].
-/
def IsGenericRank (ds : List ℕ) (r : ℕ) : Prop :=
  ∃ U : Set (Holor ℂ ds), IsOpen U ∧ Dense U ∧ ∀ T ∈ U, T.cprank = r

/-- For $n \neq 3$ the generic rank of an $n \times n \times n$ tensor is
$\lceil n^3 / (3n - 2) \rceil$ [Fri12, (5.8)]. -/
theorem isGenericRank_cube {n : ℕ} (hn : 1 ≤ n) (hn3 : n ≠ 3) :
    IsGenericRank [n, n, n] (n ^ 3 ⌈/⌉ (3 * n - 2)) := by
  sorry

end TensorRankCube
