# Almost-Everywhere Global Classical Motion for Five Newtonian Bodies (Lean 4)

Standalone Lean 4 (`v4.35.0` over Mathlib `v4.35.0`) formalization establishing almost-everywhere global collision-free classical existence for the Newtonian five-body problem in $\mathbb{R}^3$ (Barry Simon's Problem 1A, 1984; Xue 2020, Conjecture 1.1; AIM Open Problem 131, for $N = 5$).

The companion mathematical exposition is available at Hexagon: [`hexagon:2612.03496v1`](https://hexagonmath.org/2612.03496v1).

## Formalized Statement

The single compared theorem in [`Challenge.lean`](Challenge.lean) (56 lines, **zero custom definitions**) is proved without `sorry` in [`Solution.lean`](Solution.lean) (re-exporting [`FiveBodyGlobalMotion.lean`](FiveBodyGlobalMotion.lean) and [`FiveBodyGlobalMotion/Global.lean`](FiveBodyGlobalMotion/Global.lean)):

```lean
theorem FiveBodyGlobalMotion.almost_everywhere_global
    (m : Fin 5 → ℝ) (hm : ∀ i, 0 < m i) :
    ∀ᵐ z : (Fin 5 → EuclideanSpace ℝ (Fin 3)) × (Fin 5 → EuclideanSpace ℝ (Fin 3)),
      ∃ q u : ℝ → Fin 5 → EuclideanSpace ℝ (Fin 3), (q 0, u 0) = z ∧
        ∀ t : ℝ, Function.Injective (q t) ∧ ∀ i,
          HasDerivAt (fun s => q s i) (u t i) t ∧
          HasDerivAt (fun s => u s i)
            (∑ j ∈ Finset.univ.erase i, (m j / ‖q t j - q t i‖ ^ 3) • (q t j - q t i)) t
```

Every symbol in this statement comes directly from Lean 4 core and Mathlib: `Fin 5`, `EuclideanSpace ℝ (Fin 3)`, `MeasureTheory.ae` (`∀ᵐ` with respect to standard Lebesgue `volume` on the 30-dimensional product space), `Function.Injective`, `HasDerivAt`, `Finset.univ.erase`, and the Euclidean norm `‖·‖`.

## Scope and Definition Notes

- **Zero custom definitions**: [`Challenge.lean`](Challenge.lean) exports exactly 1 constant (`FiveBodyGlobalMotion.almost_everywhere_global`) and `0` `_private` constants (`definition_names: []` in [`comparator.json`](comparator.json)).
- **Arbitrary fixed positive masses**: The mass vector `m : Fin 5 → ℝ` is fixed before the almost-everywhere quantifier, with no mass randomness or genericity hypothesis and no assumptions on final cluster decompositions or scattering behavior.
- **Gravitational constant normalization**: The equations set $G = 1$. The same conclusion for any fixed $G > 0$ follows from invertible linear rescaling $(q_G, u_G) = G^{1/3}(q_1, u_1)$ preserving Lebesgue null sets, which is outside the compared Lean theorem.
- **Existence vs. uniqueness**: `almost_everywhere_global` asserts global existence of a collision-free classical solution $(q, u)$ on $\mathbb{R}$ for Lebesgue almost every initial state. Forward-interval agreement on $[0, T]$ with the canonical symplectic Euler limit is verified internally (`FiveBodyGlobalMotion.Regular.on_path` in [`FiveBodyGlobalMotion/Lifetime.lean`](FiveBodyGlobalMotion/Lifetime.lean)), while general arbitrary-interval uniqueness (`Proposition 1.2` in `hexagon:2612.03496v1`) is not stated as a separate compared Lean theorem.
- **Scope boundary & prior literature**: Prior literature established Lebesgue measure-zero improbability of collision singularities for all $N \ge 2$ (Saari 1971, 1973), almost-everywhere global existence for $N = 4$ (Saari 1977), existence of noncollision singularities for $N = 5$ in $\mathbb{R}^3$ (Xia 1992) and planar $N = 4$ (Xue 2020), and improbability for restricted families of singular orbits (Quaschner 2025, 2026; Duignan–Quaschner 2026). Particle counts $N \ge 6$ (`Remark 10.1` in `hexagon:2612.03496v1`) and Hausdorff-dimension estimates on the exceptional singular set are outside scope. This repository does not claim exhaustive verification of global mathematical priority across all literature.

## Module and Declaration Index

The repository contains 184 Lean files in total: 3 top-level entry files and 181 internal modules under `FiveBodyGlobalMotion/`. Representative key modules and declarations (all in namespace `FiveBodyGlobalMotion`):

| File | Lines | Key Declarations |
|---|---:|---|
| [`Challenge.lean`](Challenge.lean) | 56 | Compared theorem `almost_everywhere_global` (`by sorry`, zero custom definitions) |
| [`Solution.lean`](Solution.lean) | 9 | Comparator solution entry point (`public import FiveBodyGlobalMotion`) |
| [`FiveBodyGlobalMotion.lean`](FiveBodyGlobalMotion.lean) | 9 | Library root (`public import FiveBodyGlobalMotion.Global`) |
| [`FiveBodyGlobalMotion/Global.lean`](FiveBodyGlobalMotion/Global.lean) | 46 | `almost_everywhere_global` |
| [`FiveBodyGlobalMotion/TwoSided.lean`](FiveBodyGlobalMotion/TwoSided.lean) | 80 | `Regular.reverse`, `Regular.join_zero`, `two_sided` |
| [`FiveBodyGlobalMotion/BothDirections.lean`](FiveBodyGlobalMotion/BothDirections.lean) | 75 | `initial_distinct`, `initial_injective`, `forward_ae`, `both_ae` |
| [`FiveBodyGlobalMotion/Convergence.lean`](FiveBodyGlobalMotion/Convergence.lean) | 91 | `Segment.iterate_bound`, `Segment.converges` |
| [`FiveBodyGlobalMotion/NewtonOccupation.lean`](FiveBodyGlobalMotion/NewtonOccupation.lean) | 93 | `FullPhase`, `Regular`, `newton_occupation` |
| [`FiveBodyGlobalMotion/Lifetime.lean`](FiveBodyGlobalMotion/Lifetime.lean) | 92 | `Regular.on_path`, `forward_of_reaches`, `approaches_of_failure` |
| [`FiveBodyGlobalMotion/CollisionNull.lean`](FiveBodyGlobalMotion/CollisionNull.lean) | 92 | `confined_null` |
| [`FiveBodyGlobalMotion/Reduction.lean`](FiveBodyGlobalMotion/Reduction.lean) | 140 | `pay_or_confined`, `bounded_null`, `global_of_costs` |
| [`FiveBodyGlobalMotion/Payment.lean`](FiveBodyGlobalMotion/Payment.lean) | 69 | `Stopped`, `Payment`, `Regular.payment` |
| [`FiveBodyGlobalMotion/PairDynamics.lean`](FiveBodyGlobalMotion/PairDynamics.lean) | 98 | `particle_crossing` |
| [`FiveBodyGlobalMotion/Coverage.lean`](FiveBodyGlobalMotion/Coverage.lean) | 110 | `Covers`, `interval_charge` |
| [`FiveBodyGlobalMotion/PhysicalVolumes.lean`](FiveBodyGlobalMotion/PhysicalVolumes.lean) | 94 | `physical_incoming` |
| [`FiveBodyGlobalMotion/PhysicalAimed.lean`](FiveBodyGlobalMotion/PhysicalAimed.lean) | 72 | `physical_aimed` |
| [`FiveBodyGlobalMotion/PhysicalDirect.lean`](FiveBodyGlobalMotion/PhysicalDirect.lean) | 79 | `physical_direct` |
| [`FiveBodyGlobalMotion/PhysicalDouble.lean`](FiveBodyGlobalMotion/PhysicalDouble.lean) | 73 | `physical_double` |
| [`FiveBodyGlobalMotion/HardCoverage.lean`](FiveBodyGlobalMotion/HardCoverage.lean) | 92 | `hard_covered` |
| [`FiveBodyGlobalMotion/TripleCoverage.lean`](FiveBodyGlobalMotion/TripleCoverage.lean) | 94 | `Sample.triple_covered` |
| [`FiveBodyGlobalMotion/EntryHistory.lean`](FiveBodyGlobalMotion/EntryHistory.lean) | 71 | `EntryConstants.history` |
| [`FiveBodyGlobalMotion/SampleSlabs.lean`](FiveBodyGlobalMotion/SampleSlabs.lean) | 83 | `Sample.slabs` |
| [`FiveBodyGlobalMotion/VisitScale.lean`](FiveBodyGlobalMotion/VisitScale.lean) | 89 | `visit_scale` |
| [`FiveBodyGlobalMotion/PhaseCost.lean`](FiveBodyGlobalMotion/PhaseCost.lean) | 65 | `cost`, `meas_cost`, `cost_decay` |
| [`FiveBodyGlobalMotion/CostPays.lean`](FiveBodyGlobalMotion/CostPays.lean) | 56 | `cost_pays` |
| [`FiveBodyGlobalMotion/Pointwise.lean`](FiveBodyGlobalMotion/Pointwise.lean) | 58 | `global_of_pointwise` |
| [`FiveBodyGlobalMotion/ForwardNull.lean`](FiveBodyGlobalMotion/ForwardNull.lean) | 70 | `coverage_eventually`, `five_body_forward` |

## Building and Verification

Requires Lean `v4.35.0` (pinned in [`lean-toolchain`](lean-toolchain)) and Mathlib `v4.35.0` (pinned in [`lake-manifest.json`](lake-manifest.json)).

```bash
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

`FiveBodyGlobalMotion.almost_everywhere_global` depends exclusively on the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` outside `Challenge.lean`, zero `native_decide`, and zero `_private` constants exported by `Challenge`.

## References

- **Companion preprint**: T. Tanaka, *Almost-Everywhere Global Classical Motion for Five Newtonian Bodies*, Hexagon preprint [`hexagon:2612.03496v1`](https://hexagonmath.org/2612.03496v1) (2026).
- B. Simon, *Fifteen problems in mathematical physics*, in *Perspectives in Mathematics: Anniversary of Oberwolfach 1984*, Birkhäuser, Basel, 1984, pp. 423–454 (Problem 1A).
- J. Xue, *On the Painlevé conjecture*, Curr. Dev. Math. **2020** (2022), no. 1, 157–206, [doi:10.4310/CDM.2020.v2020.n1.a4](https://doi.org/10.4310/CDM.2020.v2020.n1.a4).
- AIM Problem List (`MColbrook/AIM`), *Problem 131: Almost-everywhere global existence for Newtonian gravitation*, [pinned commit `6a6d38b4`](https://github.com/MColbrook/AIM/blob/6a6d38b421740201df117e607c6d61630beb0a4d/problems/131-almost-sure-global-newtonian-motion.md).
- D. G. Saari, *Improbability of collisions in Newtonian gravitational systems*, Trans. Amer. Math. Soc. **162** (1971), 267–271, [doi:10.1090/S0002-9947-1971-0295648-8](https://doi.org/10.1090/S0002-9947-1971-0295648-8).
- D. G. Saari, *Improbability of collisions in Newtonian gravitational systems. II*, Trans. Amer. Math. Soc. **181** (1973), 351–368, [doi:10.1090/S0002-9947-1973-0321386-0](https://doi.org/10.1090/S0002-9947-1973-0321386-0).
- D. G. Saari, *A global existence theorem for the four-body problem of Newtonian mechanics*, J. Differential Equations **26** (1977), no. 1, 80–111, [doi:10.1016/0022-0396(77)90100-0](https://doi.org/10.1016/0022-0396(77)90100-0).
- Z. Xia, *The existence of noncollision singularities in Newtonian systems*, Ann. of Math. (2) **135** (1992), no. 3, 411–468, [doi:10.2307/2946572](https://doi.org/10.2307/2946572).
- J. Xue, *Non-collision singularities in a planar 4-body problem*, Acta Math. **224** (2020), no. 2, 253–388, [doi:10.4310/ACTA.2020.v224.n2.a2](https://doi.org/10.4310/ACTA.2020.v224.n2.a2).
- J. N. Mather and R. McGehee, *Solutions of the collinear four body problem which become unbounded in finite time*, Lecture Notes in Physics **38** (1975), 573–597, [doi:10.1007/3-540-07171-7_18](https://doi.org/10.1007/3-540-07171-7_18).
- J. L. Gerver, *The existence of pseudocollisions in the plane*, J. Differential Equations **89** (1991), no. 1, 1–68, [doi:10.1016/0022-0396(91)90110-U](https://doi.org/10.1016/0022-0396(91)90110-U).
- M. Quaschner, *Improbability results for non-collision orbits of Xia type*, Dissertationes Math. **601** (2025), 1–88, [doi:10.4064/dm231110-23-1](https://doi.org/10.4064/dm231110-23-1).
- N. Duignan and M. Quaschner, *Blow-Up, Asymptotics, and Improbability of Collision Singularities in the n-Body Problem*, [arXiv:2609.00793](https://arxiv.org/abs/2609.00793) (2026).
- M. Quaschner, *A general improbability result for non-collision singularities as subsystems with at most four particles*, [arXiv:2609.00876](https://arxiv.org/abs/2609.00876) (2026).
- P. Painlevé, *Leçons sur la théorie analytique des équations différentielles, professées à Stockholm*, A. Hermann, Paris, 1897.
- H. von Zeipel, *Sur les singularités du problème des n corps*, Ark. Mat. Astron. Fys. **4** (1908), no. 32, 1–4.

## Authorship, AI Disclosure, and License

- **Human sponsor and maintainer**: Toru Tanaka ([ORCID 0009-0000-1892-9641](https://orcid.org/0009-0000-1892-9641)).
- **Upstream provenance**: Carried forward from [`tomato414941/truth-mines`](https://github.com/tomato414941/truth-mines/tree/9286830d8ae2cda28bc87ec04a8d87cb0a7729ca/TruthMines/FiveBody) (`TruthMines/FiveBody` at commit `9286830d8ae2cda28bc87ec04a8d87cb0a7729ca`, PR `#759`), porting all 181 Lean modules into the standalone `FiveBodyGlobalMotion` namespace in Lean 4.35.0 `module` syntax and isolating `FiveBodyGlobalMotion.almost_everywhere_global` in a zero-custom-definition `Challenge.lean` for Palomar Comparator verification.
- **AI disclosure**: AI systems (OpenAI Codex, Google Gemini, and Anthropic Claude) materially contributed across proof development, Lean 4 formalization, standalone packaging, and pre-submission auditing under human supervision. No independent human mathematical peer review has been completed; verification rests on Lean 4.35.0 kernel checking and Palomar Comparator.
- **License**: Released under the MIT License; see [`LICENSE`](LICENSE).
