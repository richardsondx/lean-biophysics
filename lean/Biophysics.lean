import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-biophysics, Tier 1 pilot

This library builds the recorded problem-level layer of
biophysics in Lean: Michaelis-Menten enzyme kinetics
algebra, molecular motor speed and efficiency algebra,
the recorded folding equilibrium factor, and the
recorded metabolic scaling law. It states the protein
folding kinetics class, the molecular machine class,
and the metabolic scaling class as recorded schema
forms in the same file.

The proved layer is elementary real algebra. The
Michaelis-Menten rate is recorded as
vmax * S / (Km + S), and this file proves its
positivity, that it stays below vmax, and that it
equals vmax / 2 at S = Km. The motor speed is recorded
as step * rate, and this file proves its positivity and
its doubling in the rate. The motor efficiency is
recorded as wOut / wIn, and this file proves its
positivity and that it is at most 1 when the output
work is at most the input work. The folding equilibrium
factor is recorded as c * exp (-(dG / T)), and this
file proves its positivity. The metabolic rate is
recorded as b0 * s, with s the recorded mass factor,
and this file proves its positivity and its doubling
in b0.

The stated layer is the mechanism layer. The protein
folding kinetics class (Commons PC-000784, the
Levinthal area), the molecular machine class (the
Hsp90 ATP area, Commons PC-000802), and the metabolic
scaling class (Commons PC-000794) are stated as
recorded schema forms with named parameters. Each one
is labelled a recorded schema form in its docstring.
No folding, motor mechanism, or scaling origin result
of that layer is proved here. That layer is the GAP
step.

Physlib holds zero files on biophysics, protein
folding, molecular motors, kinesin, metabolic scaling,
Levinthal, and Michaelis-Menten kinetics. Mathlib
holds none of these topics. The audit is in the
expansion run workspace, file evidence/audit-y6.txt.

The OpenRSI problem classes this library records: the
biophysics Commons field, 27 problems, with PC-000404
(the radical pair avian compass), PC-000777 (the route
to evolvable protocells), PC-000784 (fast protein
folding kinetics), PC-000785 (native protein states),
PC-000787 (photosynthetic energy transfer coherence),
PC-000792 (the bacterial cell size adder), PC-000794
(basal metabolic scaling), and PC-000802 (ATP in Hsp90
client maturation) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the mechanism classes. It does not prove them.
GAP.md names each gap.
-/

namespace Biophysics

/-- The recorded Michaelis-Menten rate:
vmax * S / (Km + S), with maximum rate vmax, substrate
value S, and Michaelis constant Km. -/
noncomputable def michaelisRate (vmax S Km : ℝ) : ℝ :=
  vmax * S / (Km + S)

/-- The recorded molecular motor speed: step * rate,
with step size step and stepping rate rate. -/
def motorSpeed (step rate : ℝ) : ℝ := step * rate

/-- The recorded motor efficiency: wOut / wIn, with
output work wOut and input work wIn. -/
noncomputable def motorEfficiency (wOut wIn : ℝ) : ℝ :=
  wOut / wIn

/-- The recorded folding equilibrium factor:
c * exp (-(dG / T)), with recorded constant c, free
energy difference dG, and temperature T. -/
noncomputable def foldEq (c dG T : ℝ) : ℝ :=
  c * Real.exp (-(dG / T))

/-- The recorded metabolic rate: b0 * s, with
normalization b0 and the recorded mass factor s. The
mass factor records the mass power law value, the
three-quarter power of the mass in the Kleiber area.
The power law itself is not built here. -/
def metabolicRate (b0 s : ℝ) : ℝ := b0 * s

/-- A recorded schema form of the protein folding
kinetics class, Commons PC-000784. `FoldingTime` is a
parameter: `FoldingTime tau` marks the time value tau
as a folding time of a fast folding protein, in the
sense of the Levinthal area. The schema says a
positive folding time exists in the recorded class.
The folding mechanism itself, the route a chain takes
to its native state, is not built here. That layer is
the GAP step. This file does not prove this statement. -/
def ProteinFoldingStatement (FoldingTime : ℝ → Prop) :
    Prop :=
  ∃ tau : ℝ, FoldingTime tau ∧ 0 < tau

/-- A recorded schema form of the molecular machine
class, the Hsp90 ATP area of Commons PC-000802.
`MachineCycle` is a parameter: `MachineCycle r` marks
the rate value r as a cycle rate of an ATP driven
molecular machine. The schema says a positive cycle
rate exists in the recorded class. The role of ATP
binding and hydrolysis in the cycle itself is not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def MolecularMotorStatement (MachineCycle : ℝ → Prop) :
    Prop :=
  ∃ r : ℝ, MachineCycle r ∧ 0 < r

/-- A recorded schema form of the metabolic scaling
class, Commons PC-000794. `ScalingOrigin` is a
parameter: `ScalingOrigin q` marks the exponent value
q as the basal metabolic scaling exponent a mechanism
assigns. The schema says such an exponent exists in
the recorded class and lies strictly between 0 and 1.
The mechanistic origin of the scaling itself is not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def MetabolicScalingStatement
    (ScalingOrigin : ℝ → Prop) : Prop :=
  ∃ q : ℝ, ScalingOrigin q ∧ 0 < q ∧ q < 1

/-- The Michaelis-Menten rate is positive at positive
data. The positivity of vmax, of S, and of Km are
hypotheses of the theorem. -/
theorem michaelisRate_pos {vmax S Km : ℝ}
    (hv : 0 < vmax) (hS : 0 < S) (hKm : 0 < Km) :
    0 < michaelisRate vmax S Km := by
  unfold michaelisRate
  positivity

/-- The Michaelis-Menten rate stays below vmax at
positive data. The positivity of vmax, of S, and of Km
are hypotheses of the theorem. -/
theorem michaelisRate_lt_vmax {vmax S Km : ℝ}
    (hv : 0 < vmax) (hS : 0 < S) (hKm : 0 < Km) :
    michaelisRate vmax S Km < vmax := by
  unfold michaelisRate
  rw [div_lt_iff₀ (by positivity : (0:ℝ) < Km + S)]
  nlinarith [mul_pos hv hKm]

/-- The Michaelis-Menten rate at S = Km is half the
maximum rate. The Michaelis constant is nonzero, a
hypothesis of the theorem. -/
theorem michaelisRate_half_at_Km {vmax Km : ℝ}
    (hKm : Km ≠ 0) :
    michaelisRate vmax Km Km = vmax / 2 := by
  have h2 : (Km + Km) ≠ 0 := by
    have h3 : Km + Km = 2 * Km := by ring
    rw [h3]
    exact mul_ne_zero (by norm_num) hKm
  unfold michaelisRate
  rw [div_eq_iff h2]
  ring

/-- The motor speed is positive at positive data. The
positivity of step and of rate are hypotheses of the
theorem. -/
theorem motorSpeed_pos {step rate : ℝ} (h1 : 0 < step)
    (h2 : 0 < rate) : 0 < motorSpeed step rate :=
  mul_pos h1 h2

/-- Doubling the stepping rate doubles the motor
speed. -/
theorem motorSpeed_double_rate (step rate : ℝ) :
    motorSpeed step (2 * rate) = 2 * motorSpeed step rate := by
  unfold motorSpeed
  ring

/-- The motor efficiency is positive at positive data.
The positivity of wOut and of wIn are hypotheses of
the theorem. -/
theorem motorEfficiency_pos {wOut wIn : ℝ}
    (h1 : 0 < wOut) (h2 : 0 < wIn) :
    0 < motorEfficiency wOut wIn :=
  div_pos h1 h2

/-- The motor efficiency is at most 1 when the output
work is at most the input work. The order fact
wOut ≤ wIn and the positivity of wIn are hypotheses of
the theorem. -/
theorem motorEfficiency_le_one {wOut wIn : ℝ}
    (h : wOut ≤ wIn) (h2 : 0 < wIn) :
    motorEfficiency wOut wIn ≤ 1 := by
  unfold motorEfficiency
  exact div_le_one_of_le₀ h h2.le

/-- The folding equilibrium factor is positive at
positive constant. The positivity of c is a hypothesis
of the theorem. -/
theorem foldEq_pos {c dG T : ℝ} (hc : 0 < c) :
    0 < foldEq c dG T :=
  mul_pos hc (Real.exp_pos _)

/-- The metabolic rate is positive at positive data.
The positivity of b0 and of s are hypotheses of the
theorem. -/
theorem metabolicRate_pos {b0 s : ℝ} (h1 : 0 < b0)
    (h2 : 0 < s) : 0 < metabolicRate b0 s :=
  mul_pos h1 h2

/-- Doubling the normalization doubles the metabolic
rate. -/
theorem metabolicRate_double_b0 (b0 s : ℝ) :
    metabolicRate (2 * b0) s = 2 * metabolicRate b0 s := by
  unfold metabolicRate
  ring

end Biophysics

#print axioms Biophysics.michaelisRate_pos
#print axioms Biophysics.michaelisRate_lt_vmax
#print axioms Biophysics.michaelisRate_half_at_Km
#print axioms Biophysics.motorSpeed_pos
#print axioms Biophysics.motorSpeed_double_rate
#print axioms Biophysics.motorEfficiency_pos
#print axioms Biophysics.motorEfficiency_le_one
#print axioms Biophysics.foldEq_pos
#print axioms Biophysics.metabolicRate_pos
#print axioms Biophysics.metabolicRate_double_b0
