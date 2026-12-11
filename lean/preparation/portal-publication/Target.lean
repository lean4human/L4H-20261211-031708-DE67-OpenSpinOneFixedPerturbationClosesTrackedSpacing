import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let singletAmplitude (a b : Fin 3) : ℂ :=
      if a.val + b.val = 2 then (if a.val = 1 then -1 else 1) else 0
    let hamiltonian (L : ℕ) (ε : ℝ) : Matrix (Fin L → Fin 3) (Fin L → Fin 3) ℂ :=
      Matrix.of fun u v =>
        Finset.univ.sum fun i : Fin (L - 1) =>
          let left : Fin L := ⟨i.val, by omega⟩
          let right : Fin L := ⟨i.val + 1, by omega⟩
          if ∀ j : Fin L, j ≠ left → j ≠ right → u j = v j then
            let singlet :=
              singletAmplitude (u left) (u right) * singletAmplitude (v left) (v right) / 3
            let direct : ℂ := if u left = v left ∧ u right = v right then 1 else 0
            let exchanged : ℂ := if u left = v right ∧ u right = v left then 1 else 0
            singlet - (ε : ℂ) * ((direct - exchanged) / 2)
          else 0
    let groundDimension (L : ℕ) : ℕ :=
      Module.finrank ℂ (LinearMap.ker (Matrix.toLin' (hamiltonian L 0)))
    ∀ ε : ℝ, 0 < |ε| → |ε| < 1 →
      ∃ levels : (L : ℕ) → Fin (3 ^ L) → ℝ,
        (∀ L : ℕ, 2 ≤ L →
          (0 < groundDimension L ∧ groundDimension L < 3 ^ L) ∧
          Monotone (levels L) ∧
          (hamiltonian L ε).charpoly =
            Finset.univ.prod (fun k : Fin (3 ^ L) =>
              Polynomial.X - Polynomial.C (↑(levels L k) : ℂ))) ∧
        Filter.Tendsto
          (fun L : ℕ =>
            let D := groundDimension L
            if h : 0 < D ∧ D < 3 ^ L then
              levels L ⟨D, h.2⟩ - levels L ⟨D - 1, lt_of_le_of_lt (Nat.sub_le D 1) h.2⟩
            else 0)
          Filter.atTop (nhds (0 : ℝ))
