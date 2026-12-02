# lean-biophysics

[![Lean](https://github.com/richardsondx/lean-biophysics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-biophysics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Biophysics in Lean. The library builds the recorded problem-level layer of biophysics: the Michaelis-Menten rate is recorded as vmax * S / (Km + S), the motor speed is recorded as step * rate, the motor efficiency is recorded as wOut / wIn, the folding equilibrium factor is recorded as c * exp (-(dG / T)), and the metabolic rate is recorded as b0 * s with s the recorded mass factor. It proves Michaelis-Menten positivity, the below-maximum bound, and the half-maximum point, motor speed positivity and doubling, motor efficiency positivity and the at-most-one bound, folding equilibrium factor positivity, and metabolic rate positivity and doubling. It states the protein folding kinetics class, the molecular machine class, and the metabolic scaling class as recorded schema forms with named parameters. No folding, motor mechanism, or scaling origin result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: enzyme kinetics algebra, motor algebra, and scaling algebra, with the mechanism layer as recorded schema forms. Physlib holds zero files on biophysics. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on biophysics, protein folding, molecular motors, kinesin, metabolic scaling, Levinthal, and Michaelis-Menten kinetics. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: biophysics 0 files in Physlib, 0 in Mathlib. Protein folding 0 and 0. Molecular motor 0 and 0. Kinesin 0 and 0. Metabolic scaling 0 and 0. Levinthal 0 and 0. Michaelis 0 and 0. No Physlib or Mathlib file holds an enzyme rate law, a motor, or a folding time.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `michaelisRate_pos` in [lean/Biophysics.lean](lean/Biophysics.lean): the Michaelis-Menten rate is positive at positive data. The positivity of vmax, of S, and of Km are hypotheses of the theorem.
- `michaelisRate_lt_vmax` in [lean/Biophysics.lean](lean/Biophysics.lean): the Michaelis-Menten rate stays below vmax at positive data. The positivity of vmax, of S, and of Km are hypotheses of the theorem.
- `michaelisRate_half_at_Km` in [lean/Biophysics.lean](lean/Biophysics.lean): the Michaelis-Menten rate at S = Km is half the maximum rate. The Michaelis constant is nonzero, a hypothesis of the theorem.
- `motorSpeed_pos` in [lean/Biophysics.lean](lean/Biophysics.lean): the motor speed is positive at positive data. The positivity of step and of rate are hypotheses of the theorem.
- `motorSpeed_double_rate` in [lean/Biophysics.lean](lean/Biophysics.lean): doubling the stepping rate doubles the motor speed.
- `motorEfficiency_pos` in [lean/Biophysics.lean](lean/Biophysics.lean): the motor efficiency is positive at positive data. The positivity of wOut and of wIn are hypotheses of the theorem.
- `motorEfficiency_le_one` in [lean/Biophysics.lean](lean/Biophysics.lean): the motor efficiency is at most 1 when the output work is at most the input work. The order fact wOut ≤ wIn and the positivity of wIn are hypotheses of the theorem.
- `foldEq_pos` in [lean/Biophysics.lean](lean/Biophysics.lean): the folding equilibrium factor is positive at positive constant. The positivity of c is a hypothesis of the theorem.
- `metabolicRate_pos` in [lean/Biophysics.lean](lean/Biophysics.lean): the metabolic rate is positive at positive data. The positivity of b0 and of s are hypotheses of the theorem.
- `metabolicRate_double_b0` in [lean/Biophysics.lean](lean/Biophysics.lean): doubling the normalization doubles the metabolic rate.

Three statements sit in the same file, stated and not proved:

- `ProteinFoldingStatement`: a recorded schema form of the protein folding kinetics class, Commons PC-000784. `FoldingTime` is a parameter that marks a time value as a folding time of a fast folding protein. The schema says a positive folding time exists in the recorded class.
- `MolecularMotorStatement`: a recorded schema form of the molecular machine class, the Hsp90 ATP area of Commons PC-000802. `MachineCycle` is a parameter that marks a rate value as a cycle rate of an ATP driven molecular machine. The schema says a positive cycle rate exists in the recorded class.
- `MetabolicScalingStatement`: a recorded schema form of the metabolic scaling class, Commons PC-000794. `ScalingOrigin` is a parameter that marks an exponent value as the basal metabolic scaling exponent a mechanism assigns. The schema says such an exponent exists in the recorded class and lies strictly between 0 and 1.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded enzyme kinetics class: Michaelis-Menten positivity, the below-maximum bound, and the half-maximum point.
- The motor class: speed positivity and doubling, efficiency positivity and the at-most-one bound.
- The folding equilibrium factor positivity fact.
- The metabolic rate class: positivity and doubling in the normalization.
- Recorded schema forms, in Lean, of the protein folding kinetics class, the molecular machine class, and the metabolic scaling class.

## What this project does not claim

- It does not explain how any protein folds. The folding mechanism is a GAP item.
- It does not explain how any motor steps or how ATP drives it.
- It does not explain why metabolic scaling holds. The origin is a GAP item, and the mass power law itself is not built here.
- It does not build a chain, a landscape, or a cell.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build Biophysics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/Biophysics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on biophysics, protein folding, molecular motors, kinesin, metabolic scaling, Levinthal, and Michaelis-Menten kinetics. Mathlib holds none of these topics. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y6.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-biophysics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-biophysics: Biophysics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-biophysics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
