import Mathlib.Algebra.LinearRecurrence
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic

private def tetrahelixRecurrence : LinearRecurrence ℚ :=
  ⟨4, ![(-1 : ℚ), 2 / 3, 2 / 3, 2 / 3]⟩

private def tetrahelixInitial : Fin 4 → Fin 3 → ℚ :=
  fun j i =>
    if j = 0 then -1
    else if j = 1 then if i = 0 then -1 else 1
    else if j = 2 then if i = 1 then -1 else 1
    else if i = 2 then -1 else 1

private noncomputable def tetrahelixVertex (n : ℕ) : Fin 3 → ℚ :=
  fun i => tetrahelixRecurrence.mkSol (fun j => tetrahelixInitial j i) n

private def tetrahelixScale (n : ℕ) : ℚ :=
  if n ≤ 3 then 1 else (3 : ℚ) ^ (n - 3)

private noncomputable def tetrahelixScaled (n : ℕ) (i : Fin 3) : ℚ :=
  tetrahelixScale n * tetrahelixVertex n i

/-- The three coordinate series of the ordered helix in OEIS A400216–A400218. -/
def wishpool_target_prop : Prop :=
  PowerSeries.mk (fun n => tetrahelixScaled n (0 : Fin 3)) =
    (54 * PowerSeries.X ^ 6 - 84 * PowerSeries.X ^ 5 -
      66 * PowerSeries.X ^ 4 + 23 * PowerSeries.X ^ 3 +
      9 * PowerSeries.X ^ 2 + PowerSeries.X - 1 : PowerSeries ℚ) *
    PowerSeries.invOfUnit
      ((3 * PowerSeries.X - 1) ^ 2 *
        (9 * PowerSeries.X ^ 2 + 4 * PowerSeries.X + 1)) 1 ∧
  PowerSeries.mk (fun n => tetrahelixScaled n (1 : Fin 3)) =
    (-54 * PowerSeries.X ^ 6 + 84 * PowerSeries.X ^ 5 -
      90 * PowerSeries.X ^ 4 + 15 * PowerSeries.X ^ 3 +
      3 * PowerSeries.X ^ 2 + 3 * PowerSeries.X - 1 : PowerSeries ℚ) *
    PowerSeries.invOfUnit
      ((3 * PowerSeries.X - 1) ^ 2 *
        (9 * PowerSeries.X ^ 2 + 4 * PowerSeries.X + 1)) 1 ∧
  PowerSeries.mk (fun n => tetrahelixScaled n (2 : Fin 3)) =
    (18 * PowerSeries.X ^ 5 + 26 * PowerSeries.X ^ 4 -
      24 * PowerSeries.X ^ 3 - 5 * PowerSeries.X ^ 2 + 1 : PowerSeries ℚ) *
    PowerSeries.invOfUnit
      (27 * PowerSeries.X ^ 3 + 3 * PowerSeries.X ^ 2 -
        PowerSeries.X - 1) (-1)
