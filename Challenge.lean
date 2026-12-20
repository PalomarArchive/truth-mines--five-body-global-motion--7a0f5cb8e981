/-
Copyright (c) 2026 Toru Tanaka. All rights reserved.
Released under MIT license as described in the file LICENSE.
SPDX-License-Identifier: MIT
-/

module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.MeasureTheory.Measure.Prod

/-!
# Almost-Everywhere Global Classical Motion for Five Newtonian Bodies

For every fixed choice of five positive masses `m₁, ..., m₅ > 0` (with gravitational constant
`G = 1`), for Lebesgue almost every initial position and velocity state in
`(ℝ³)⁵ × (ℝ³)⁵`, there exists a collision-free classical solution `(q, u)` of the Newtonian
five-body equations defined for all real times `t : ℝ`.

This formalizes the five-body case of Barry Simon's Problem 1A (*Fifteen problems in mathematical
physics*, 1984; see also Xue, *Curr. Dev. Math.* **2020**, Conjecture 1.1, and AIM Open Problem
131), with companion mathematical exposition in Hexagon preprint `hexagon:2612.03496v1`.

## Scope and Definition Notes

- **Zero custom definitions**: every symbol in `almost_everywhere_global` comes directly from Lean
  4 core and Mathlib (`Fin 5`, `EuclideanSpace ℝ (Fin 3)`, `MeasureTheory.ae` with respect to
  standard Lebesgue `volume` on the 30-dimensional product space, `Function.Injective`,
  `HasDerivAt`, `Finset.univ.erase`, and the Euclidean norm).
- **Gravitational constant**: the equations are normalized to `G = 1`; arbitrary `G > 0` follows
  from invertible linear rescaling and is not separately stated here.
- **Existence vs. uniqueness**: `almost_everywhere_global` states global existence of a
  collision-free classical solution on `ℝ` for almost every initial state; arbitrary-interval
  uniqueness (`Proposition 1.2` in `hexagon:2612.03496v1`) and `N ≥ 6` are outside this compared
  declaration.
-/

@[expose] public noncomputable section

namespace FiveBodyGlobalMotion

open MeasureTheory

/-- Almost-everywhere global collision-free classical motion for five Newtonian bodies
with arbitrary fixed positive masses (`G = 1`) in `ℝ³`. -/
theorem almost_everywhere_global (m : Fin 5 → ℝ) (hm : ∀ i, 0 < m i) :
    ∀ᵐ z : (Fin 5 → EuclideanSpace ℝ (Fin 3)) × (Fin 5 → EuclideanSpace ℝ (Fin 3)),
      ∃ q u : ℝ → Fin 5 → EuclideanSpace ℝ (Fin 3), (q 0, u 0) = z ∧
        ∀ t : ℝ, Function.Injective (q t) ∧ ∀ i,
          HasDerivAt (fun s => q s i) (u t i) t ∧
          HasDerivAt (fun s => u s i)
            (∑ j ∈ Finset.univ.erase i, (m j / ‖q t j - q t i‖ ^ 3) • (q t j - q t i)) t := by
  sorry

end FiveBodyGlobalMotion
