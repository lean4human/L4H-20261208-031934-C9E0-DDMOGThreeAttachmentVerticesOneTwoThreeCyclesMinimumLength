-- trureturing-ref: 16ce4fe3b8422b0542e46736327f4bcae9168545
import Target
import D5.S3.Combinatorics.EdgeLabeling.DDMOGThreeNodeOrnaments

open D5.S3.Combinatorics.EdgeLabeling.DDMOGThreeNodeOrnaments

private theorem feasible_iff_threeNodeLengths {p L : ℕ} :
    L ∈ ThreeNodeOrnament.feasibleLengths p ↔ L ∈ threeNodeLengths p := by
  constructor
  · rintro ⟨hL, n, offset, labels⟩
    let : NeZero L := ⟨by omega⟩
    let G : Digraph (Fin n) := ⊥
    let g (i : Fin n) : ℤ := i.val + 1
    have hg : D5.S3.Combinatorics.EdgeLabeling.AceskaLortRippergerSparsest14.IsDDMLabeling G g :=
      edgeless_ddm n
    have hG : Std.Asymm G.Adj := asymm_def.mpr (by simp [G])
    have ho : WeightedSum.CycleLabel n offset := labels
    have ho' : WeightedSum.CycleLabel (Fintype.card (Fin n)) offset := by simpa using ho
    obtain ⟨h, hh⟩ := (WeightedSum.exists_cycleLabel_iff_attachment hL hG hg).mp ⟨offset, ho'⟩
    exact ⟨hL, Fin n, inferInstance, G, g, h, hG, hg, hh⟩
  · rintro ⟨hL, V, _, G, g, h, hG, hg, hh⟩
    let : NeZero L := ⟨by omega⟩
    obtain ⟨offset, ho⟩ := (WeightedSum.exists_cycleLabel_iff_attachment hL hG hg).mpr ⟨h, hh⟩
    exact ⟨hL, Fintype.card V, offset, ho⟩

theorem wishpool_solution : wishpool_target_prop := by
  have transfer {p L : ℕ} (h : IsLeast (threeNodeLengths p) L) :
      IsLeast (ThreeNodeOrnament.feasibleLengths p) L :=
    ⟨feasible_iff_threeNodeLengths.mpr h.1, fun _ hK =>
      h.2 (feasible_iff_threeNodeLengths.mp hK)⟩
  obtain ⟨hOne, hTwo, hThree⟩ := threeNode_minimum_lengths
  exact ⟨transfer hOne, transfer hTwo, transfer hThree⟩
