import Target

private def witnessAdj (u v : Fin 5) : Prop :=
  (u.val < 2 ∧ 2 ≤ v.val) ∨ (v.val < 2 ∧ 2 ≤ u.val)

private def witness : SimpleGraph (Fin 5) where
  Adj := witnessAdj
  symm := ⟨by
    intro u v h
    rcases h with h | h
    · exact Or.inr h
    · exact Or.inl h⟩
  loopless := ⟨by
    intro u h
    rcases h with h | h <;> omega⟩

private instance : DecidableRel witness.Adj := by
  intro u v
  change Decidable (witnessAdj u v)
  unfold witnessAdj
  infer_instance

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hflat : ∀ u v, witness.Adj u v →
      (Finset.univ.filter fun w => witness.Adj u w ∧ witness.Adj v w).card ≤ 2 := by
    decide +kernel
  have hsum :
      (Finset.range (Fintype.card (Fin 5) + 1)).sum (fun k =>
        (-1 : ℤ) ^ k * ((witness.cliqueFinset k).card : ℤ)) = 2 := by
    decide +kernel
  have hbound := h (Fin 5) witness hflat
  change Int.natAbs ((Finset.range (Fintype.card (Fin 5) + 1)).sum (fun k =>
    (-1 : ℤ) ^ k * ((witness.cliqueFinset k).card : ℤ))) ≤ 1 at hbound
  rw [hsum] at hbound
  exact (by decide : ¬ Int.natAbs (2 : ℤ) ≤ 1) hbound
