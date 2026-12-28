/-
Copyright (c) 2026 Clayton K. Anderson. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Clayton K. Anderson
-/

module
-- upstream: candidate

public import CslibFrontier.Foundations.Combinatorics.SimpleGraph.TwoAffineSelectors
public import CslibFrontier.Logics.SecondOrder.Horn.NegationBounded.Spec
public import Mathlib.Data.Finset.Powerset
import CslibFrontier.Foundations.Data.Finset.CardCover
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
# Adaptive block-halving stage elimination via Two Affine Selectors

This module transports `Cslib.TwoAffineSelectors` onto `Fin v` along any equivalence
`e : Vertex s p ≃ Fin v` via Mathlib's `SimpleGraph.comap` and performs adaptive block-halving
across `B = b v` stratified negation stages whenever `2 ^ B ≤ p ^ 4` and `B < v`
[Thompson2026, Section 2.2, Lemma 6], [Anderson2026, Section 3.2, Theorem 1].

At each stage `j < B`, the remaining active block set `I_j` (of size at least `2 ^ (B - j)`) is
split into two disjoint halves `I_left, I_right` of size at least `2 ^ (B - j - 1)`:

* If some `K_h`-free block union `P_g` on `I_right` forces `DerivesGoal Φ_step` at stage `j`, we
  permanently freeze `P_g` into the padding `H` and recurse on `I_left`. By `derivesGoal_mono`,
  stage `j`'s bit is now fixed to `false` for every graph on `I_left`.
* Otherwise, no `K_h`-free block union on `I_right` triggers stage `j`, so we keep `H` unchanged
  and recurse on `I_right`, where stage `j`'s bit is fixed to `true`.

After `B` rounds, at least one surviving block `B₀ ∈ I_B` remains, yielding a fixed `s`-vertex
block `U ⊆ Fin v`, fixed padding `H`, and a single monotone stage (`Φ_step` at some `j < B`, or
`Φ_final` at `B`) that rejects every `K_h`-free graph supported on `U` while accepting at least
a `1 / (B + 1)` fraction of all `h`-cliques on `U` (`stage_elimination`).

## Main results

* `Cslib.Logic.ESO.Horn.NegationBounded.block_halving_ind`: `j`-round adaptive block halving
  preserving `2 ^ (B - j)` active blocks and fixing `evalNegBits` across all `K_h`-free unions.
* `Cslib.Logic.ESO.Horn.NegationBounded.stage_elimination`: eliminates `b v` stratified negation
  stages into one monotone clique/clique-free separator stage on an `s`-vertex block `U`.

## References

* [E. C. Thompson, *Negation Bounds for CLIQUE via Edge Packing*][Thompson2026],
  Section 2.2, Lemma 6.
* [C. K. Anderson, *Mechanized Negation-Limited and Symmetry-Breaking SO-Horn Lower Bounds for
  k-Clique in Lean 4*][Anderson2026], Section 3.2, Theorem 1.
-/

public section

namespace Cslib.Logic.ESO.Horn.NegationBounded

open Finset Cslib.ForMathlib.SimpleGraph Cslib.TwoAffineSelectors

/-! ### Internal `SimpleGraph.comap` transport helpers -/

private theorem comap_bot {α β : Type*} (e : α ≃ β) :
    (⊥ : SimpleGraph β).comap e = ⊥ := by
  ext x y; rfl

private theorem comap_sup {α β : Type*} (e : α ≃ β) (G₁ G₂ : SimpleGraph β) :
    (G₁ ⊔ G₂).comap e = G₁.comap e ⊔ G₂.comap e := by
  ext x y; rfl

private theorem comap_comap_symm {α β : Type*} (e : α ≃ β) (G : SimpleGraph α) :
    (G.comap e.symm).comap e = G := by
  ext x y
  simp only [SimpleGraph.comap_adj, Equiv.symm_apply_apply]

private theorem exists_isNClique_comap_iff {α β : Type*} (e : α ≃ β) {G : SimpleGraph β} {n : ℕ} :
    (∃ C : Finset α, (G.comap e).IsNClique n C) ↔ ∃ C : Finset β, G.IsNClique n C := by
  classical
  constructor
  · rintro ⟨C, hcl, hcard⟩
    refine ⟨C.image e, fun x hx y hy hxy => ?_,
      by rw [card_image_of_injective _ e.injective, hcard]⟩
    obtain ⟨u, hu, rfl⟩ := mem_image.mp hx
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hy
    exact hcl hu hv (fun h => hxy (congrArg e h))
  · rintro ⟨C, hcl, hcard⟩
    refine ⟨C.image e.symm, fun u hu v hv huv => ?_,
      by rw [card_image_of_injective _ e.symm.injective, hcard]⟩
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hu
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hv
    rw [SimpleGraph.comap_adj, e.apply_symm_apply, e.apply_symm_apply]
    exact hcl hx hy (fun h => huv (congrArg e.symm h))

private theorem cliqueFree_comap_iff {α β : Type*} (e : α ≃ β) {G : SimpleGraph β} {n : ℕ} :
    (G.comap e).CliqueFree n ↔ G.CliqueFree n := by
  simp only [SimpleGraph.CliqueFree]
  rw [← not_exists, ← not_exists]
  exact not_congr (exists_isNClique_comap_iff e)

private theorem blockUnion_bot {s p v h : ℕ} (e : Vertex s p ≃ Fin v) (hh : 2 ≤ h)
    (I : Finset (Block p)) :
    IsBlockUnionCliqueFree s p h I ((⊥ : SimpleGraph (Fin v)).comap e) := by
  rw [comap_bot]
  exact isBlockUnionCliqueFree_bot hh I

private theorem blockUnion_single {s p v h : ℕ} {e : Vertex s p ≃ Fin v}
    {I : Finset (Block p)} {B₀ : Block p} (hB₀ : B₀ ∈ I) {N : SimpleGraph (Fin v)}
    (hsupp : N.support ⊆ ((blockVertices s B₀).image e : Set (Fin v))) (hcf : N.CliqueFree h) :
    IsBlockUnionCliqueFree s p h I (N.comap e) := by
  refine isBlockUnionCliqueFree_single hB₀ ?_ ((cliqueFree_comap_iff e).mpr hcf)
  intro u ⟨w, huw⟩
  obtain ⟨u', hu', hu'eq⟩ := mem_image.mp (hsupp ⟨e w, huw⟩)
  exact e.injective hu'eq ▸ hu'

private theorem blockUnion_sup {s p v h : ℕ} {e : Vertex s p ≃ Fin v}
    {I₁ I₂ : Finset (Block p)} (hdisj : Disjoint I₁ I₂) {G₁ G₂ : SimpleGraph (Fin v)}
    (h₁ : IsBlockUnionCliqueFree s p h I₁ (G₁.comap e))
    (h₂ : IsBlockUnionCliqueFree s p h I₂ (G₂.comap e)) :
    IsBlockUnionCliqueFree s p h (I₁ ∪ I₂) ((G₁ ⊔ G₂).comap e) := by
  rw [comap_sup]
  exact isBlockUnionCliqueFree_sup_of_disjoint hdisj h₁ h₂

/-! ### Adaptive block-halving stage elimination -/

private theorem finset_halve {α : Type*} {I : Finset α} {m : ℕ}
    (hcard : 2 * m ≤ I.card) :
    ∃ I₁ I₂ : Finset α, I₁ ⊆ I ∧ I₂ ⊆ I ∧ Disjoint I₁ I₂ ∧ m ≤ I₁.card ∧ m ≤ I₂.card := by
  classical
  obtain ⟨I₁, hI₁sub, hI₁card⟩ :=
    exists_subset_card_eq (le_trans (by omega : m ≤ 2 * m) hcard)
  refine ⟨I₁, I \ I₁, hI₁sub, sdiff_subset, disjoint_sdiff, le_of_eq hI₁card.symm, ?_⟩
  rw [card_sdiff_of_subset hI₁sub, hI₁card]
  omega

/-- **Inductive adaptive block-halving** across `j ≤ B` stages over
`(selectorGraph s p).comap e.symm`. At each stage, half of the surviving blocks are traded to
freeze stage `j`'s negated bit across all `K_h`-free block unions on the remaining `2 ^ (B - j)`
blocks. -/
theorem block_halving_ind {s p v h B : ℕ} [Fact (2 ≤ v)] (e : Vertex s p ≃ Fin v)
    (Φ_step : ESO.Horn.Sentence GraphStageLang) (hStep : EPosSentence Φ_step)
    (k : Fin (v + 1)) (hh : 2 ≤ h)
    (I₀ : Finset (Block p)) (hI₀ : 2 ^ B ≤ I₀.card) :
    ∀ j ≤ B,
      ∃ (I_j : Finset (Block p)) (H'_j : SimpleGraph (Fin v)),
        I_j ⊆ I₀ ∧
        2 ^ (B - j) ≤ I_j.card ∧
        IsBlockUnionCliqueFree s p h (I₀ \ I_j) (H'_j.comap e) ∧
        ∀ j' ≤ j, ∀ Q₁ Q₂ : SimpleGraph (Fin v),
          IsBlockUnionCliqueFree s p h I_j (Q₁.comap e) →
          IsBlockUnionCliqueFree s p h I_j (Q₂.comap e) →
          evalNegBits Φ_step (Q₁ ⊔ (H'_j ⊔ (selectorGraph s p).comap e.symm)) k j' =
          evalNegBits Φ_step (Q₂ ⊔ (H'_j ⊔ (selectorGraph s p).comap e.symm)) k j' := by
  intro j
  induction j with
  | zero =>
    intro _
    refine ⟨I₀, ⊥, Subset.rfl, by simpa only [Nat.sub_zero] using hI₀, blockUnion_bot e hh _, ?_⟩
    intro j' hj' _ _ _ _
    rw [Nat.eq_zero_of_le_zero hj']
    rfl
  | succ j ih =>
    intro hjB
    obtain ⟨I_j, H'_j, hI_sub, hI_card, hH_cf, h_agree⟩ := ih (Nat.le_of_succ_le hjB)
    have h2mul : 2 * 2 ^ (B - (j + 1)) ≤ I_j.card := by
      have hexp : B - j = (B - (j + 1)) + 1 := by omega
      rw [hexp, pow_succ'] at hI_card
      exact hI_card
    obtain ⟨I_left, I_right, hLsub, hRsub, hLRdisj, hLcard, hRcard⟩ := finset_halve h2mul
    let sel := (selectorGraph s p).comap e.symm
    let H_j := H'_j ⊔ sel
    let bits_j := evalNegBits Φ_step H_j k j
    have hbits_eq : ∀ Q : SimpleGraph (Fin v), IsBlockUnionCliqueFree s p h I_j (Q.comap e) →
        evalNegBits Φ_step (Q ⊔ H_j) k j = bits_j := fun Q hQ => by
      simpa only [bits_j, H_j, sel, bot_sup_eq] using
        h_agree j le_rfl Q ⊥ hQ (blockUnion_bot e hh I_j)
    by_cases hP : ∃ P_g : SimpleGraph (Fin v),
        IsBlockUnionCliqueFree s p h I_right (P_g.comap e) ∧
          DerivesGoal Φ_step (P_g ⊔ H_j) k j bits_j
    · rcases hP with ⟨P_g, hPcf, hPder⟩
      refine ⟨I_left, P_g ⊔ H'_j, Subset.trans hLsub hI_sub, hLcard, ?_, ?_⟩
      · have hdisj_R : Disjoint I_right (I₀ \ I_j) :=
          disjoint_left.mpr fun _ hxR hxS => (mem_sdiff.mp hxS).2 (hRsub hxR)
        have hsub_u : I_right ∪ (I₀ \ I_j) ⊆ I₀ \ I_left := fun _ hx =>
          mem_sdiff.mpr <| (mem_union.mp hx).elim
            (fun hxR => ⟨hI_sub (hRsub hxR), disjoint_right.mp hLRdisj hxR⟩)
            (fun hxS => ⟨(mem_sdiff.mp hxS).1, fun hxL => (mem_sdiff.mp hxS).2 (hLsub hxL)⟩)
        exact isBlockUnionCliqueFree_mono hh hsub_u (blockUnion_sup hdisj_R hPcf hH_cf)
      · intro j' hj' Q₁ Q₂ hQ₁ hQ₂
        have hQ₁P := isBlockUnionCliqueFree_mono hh (union_subset hLsub hRsub)
          (blockUnion_sup hLRdisj hQ₁ hPcf)
        have hQ₂P := isBlockUnionCliqueFree_mono hh (union_subset hLsub hRsub)
          (blockUnion_sup hLRdisj hQ₂ hPcf)
        change evalNegBits Φ_step (Q₁ ⊔ ((P_g ⊔ H'_j) ⊔ sel)) k j' =
          evalNegBits Φ_step (Q₂ ⊔ ((P_g ⊔ H'_j) ⊔ sel)) k j'
        rw [show Q₁ ⊔ ((P_g ⊔ H'_j) ⊔ sel) = (Q₁ ⊔ P_g) ⊔ H_j by simp only [H_j, sup_assoc],
            show Q₂ ⊔ ((P_g ⊔ H'_j) ⊔ sel) = (Q₂ ⊔ P_g) ⊔ H_j by simp only [H_j, sup_assoc]]
        by_cases hlt : j' ≤ j
        · exact h_agree j' hlt (Q₁ ⊔ P_g) (Q₂ ⊔ P_g) hQ₁P hQ₂P
        · obtain rfl : j' = j + 1 := by omega
          have hp1 := hbits_eq _ hQ₁P
          have hp2 := hbits_eq _ hQ₂P
          have hder1 : DerivesGoal Φ_step ((Q₁ ⊔ P_g) ⊔ H_j) k j bits_j :=
            derivesGoal_mono hStep (by rw [sup_assoc]; exact le_sup_right) (prevLe_refl _) hPder
          have hder2 : DerivesGoal Φ_step ((Q₂ ⊔ P_g) ⊔ H_j) k j bits_j :=
            derivesGoal_mono hStep (by rw [sup_assoc]; exact le_sup_right) (prevLe_refl _) hPder
          exact evalNegBits_succ_eq_of_iff (hp1.trans hp2.symm)
            (by rw [hp1, hp2]; exact ⟨fun _ => hder2, fun _ => hder1⟩)
    · push Not at hP
      refine ⟨I_right, H'_j, Subset.trans hRsub hI_sub, hRcard,
        isBlockUnionCliqueFree_mono hh (sdiff_subset_sdiff Subset.rfl hRsub) hH_cf, ?_⟩
      intro j' hj' Q₁ Q₂ hQ₁ hQ₂
      have hQ₁' := isBlockUnionCliqueFree_mono hh hRsub hQ₁
      have hQ₂' := isBlockUnionCliqueFree_mono hh hRsub hQ₂
      by_cases hlt : j' ≤ j
      · exact h_agree j' hlt Q₁ Q₂ hQ₁' hQ₂'
      · obtain rfl : j' = j + 1 := by omega
        have hp1 := hbits_eq _ hQ₁'
        have hp2 := hbits_eq _ hQ₂'
        exact evalNegBits_succ_eq_of_iff (hp1.trans hp2.symm)
          (by rw [hp1, hp2]; exact ⟨fun h1 => absurd h1 (hP Q₁ hQ₁),
            fun h2 => absurd h2 (hP Q₂ hQ₂)⟩)

private theorem exists_first_bit_diff {v : ℕ} [Fact (2 ≤ v)]
    (Φ_step : ESO.Horn.Sentence GraphStageLang)
    (G₁ G₂ : SimpleGraph (Fin v)) (k : Fin (v + 1)) :
    ∀ B : ℕ,
      evalNegBits Φ_step G₁ k B ≠ evalNegBits Φ_step G₂ k B →
      ∃ j < B,
        evalNegBits Φ_step G₁ k j = evalNegBits Φ_step G₂ k j ∧
        evalNegBits Φ_step G₁ k (j + 1) ≠ evalNegBits Φ_step G₂ k (j + 1)
  | 0, hne => False.elim (hne rfl)
  | B + 1, hne => by
    by_cases heq : evalNegBits Φ_step G₁ k B = evalNegBits Φ_step G₂ k B
    · exact ⟨B, Nat.lt_succ_self B, heq, hne⟩
    · obtain ⟨j, hjB, h1, h2⟩ := exists_first_bit_diff Φ_step G₁ G₂ k B heq
      exact ⟨j, Nat.lt_succ_of_lt hjB, h1, h2⟩

/-- **Stage elimination via Two Affine Selectors.** Eliminates `B = b v` stratified negation stages
whenever `2 ^ B ≤ p ^ 4` and `B < v`, yielding an `s`-vertex block `U`, fixed padding `H`, and a
single monotone stage (`Φ_step` at some `j < B`, or `Φ_final` at `B`) rejecting every `K_h`-free
graph supported on `U` while accepting at least `1 / (B + 1)` of all `h`-cliques on `U`. -/
theorem stage_elimination {s p v h : ℕ} [Fact p.Prime] [Fact (2 ≤ v)] (hs : s ≤ p)
    (e : Vertex s p ≃ Fin v) (b : ℕ → ℕ)
    (Φ_step : ESO.Horn.Sentence GraphStageLang) (hStep : EPosSentence Φ_step)
    (Φ_final : ESO.Horn.Sentence GraphStageLang)
    (k : Fin (v + 1)) (hk_eq : k.val = h + 2 * s) (hh : 2 ≤ h)
    (hDec : ∀ G : SimpleGraph (Fin v),
      EvalStratified b Φ_step Φ_final G k ↔ ∃ S : Finset (Fin v), G.IsNClique k.val S)
    (hB_card : 2 ^ b v ≤ p ^ 4) (hBv : b v < v) :
    ∃ (U : Finset (Fin v)) (H : SimpleGraph (Fin v)),
      U.card = s ∧
      ((∃ (j : ℕ) (prevBits : Fin v → Bool),
          j < b v ∧
          (∀ N : SimpleGraph (Fin v), N.support ⊆ (U : Set (Fin v)) → N.CliqueFree h →
            ¬ DerivesGoal Φ_step (N ⊔ H) k j prevBits) ∧
          Nat.choose U.card h ≤ (b v + 1) *
            (@Finset.filter (Finset (Fin v))
              (fun S => DerivesGoal Φ_step (cliqueOn S ⊔ H) k j prevBits)
              (fun _ => Classical.propDecidable _) (U.powersetCard h)).card) ∨
       (∃ (prevBits : Fin v → Bool),
          (∀ N : SimpleGraph (Fin v), N.support ⊆ (U : Set (Fin v)) → N.CliqueFree h →
            ¬ DerivesGoal Φ_final (N ⊔ H) k (b v) prevBits) ∧
          Nat.choose U.card h ≤ (b v + 1) *
            (@Finset.filter (Finset (Fin v))
              (fun S => DerivesGoal Φ_final (cliqueOn S ⊔ H) k (b v) prevBits)
              (fun _ => Classical.propDecidable _) (U.powersetCard h)).card)) := by
  classical
  have : NeZero p := ⟨Nat.Prime.ne_zero Fact.out⟩
  set B := b v with hB_def
  obtain ⟨I_B, H'_B, hIB_sub, hIB_card, hH'_cf, h_agree⟩ :=
    block_halving_ind e Φ_step hStep k hh Finset.univ (by simpa using hB_card) B le_rfl
  obtain ⟨B₀, hB₀⟩ := card_pos.mp (by rw [Nat.sub_self, pow_zero] at hIB_card; omega : 0 < I_B.card)
  let U := (blockVertices s B₀).image e
  let sel := (selectorGraph s p).comap e.symm
  let H := H'_B ⊔ sel
  let bits : ℕ → (Fin v → Bool) := fun j => evalNegBits Φ_step H k j
  have hN_agree : ∀ N : SimpleGraph (Fin v), N.support ⊆ (U : Set (Fin v)) → N.CliqueFree h →
      ∀ j ≤ B, evalNegBits Φ_step (N ⊔ H) k j = bits j := fun N hsupp hcf j hjB => by
    simpa only [bits, H, sel, bot_sup_eq] using
      h_agree j hjB N ⊥ (blockUnion_single hB₀ hsupp hcf) (blockUnion_bot e hh I_B)
  have hNH_cf : ∀ N : SimpleGraph (Fin v), N.support ⊆ (U : Set (Fin v)) → N.CliqueFree h →
      (N ⊔ H).CliqueFree k.val := fun N hsupp hcf => by
    have htot := blockUnion_sup disjoint_sdiff (blockUnion_single hB₀ hsupp hcf) hH'_cf
    rw [union_sdiff_of_subset hIB_sub] at htot
    have hcf' := cliqueFree_sup_selectorGraph hs hh htot
    have hrew : (N ⊔ H).comap e = (N ⊔ H'_B).comap e ⊔ selectorGraph s p := by
      rw [← sup_assoc, comap_sup, comap_comap_symm]
    exact hk_eq ▸ (cliqueFree_comap_iff e).mp (hrew.symm ▸ hcf')
  let bucketStep (j : ℕ) : Finset (Finset (Fin v)) :=
    if ¬ DerivesGoal Φ_step H k j (bits j) then
      (U.powersetCard h).filter fun S => DerivesGoal Φ_step (cliqueOn S ⊔ H) k j (bits j)
    else ∅
  let bucketFinal : Finset (Finset (Fin v)) :=
    (U.powersetCard h).filter fun S => DerivesGoal Φ_final (cliqueOn S ⊔ H) k B (bits B)
  have hsum_card : Nat.choose U.card h ≤ bucketFinal.card + ∑ j ∈ range B, (bucketStep j).card := by
    rw [← card_powersetCard]
    refine (card_le_card_add_card (t₁ := bucketFinal)
      (t₂ := (range B).biUnion bucketStep) fun S hS => ?_).trans
      (Nat.add_le_add_left card_biUnion_le _)
    have hcl : ∃ C : Finset (Fin v), (cliqueOn S ⊔ H).IsNClique k.val C := by
      have hS'sub : S.image e.symm ⊆ blockVertices s B₀ := fun u hu => by
        obtain ⟨x, hx, rfl⟩ := mem_image.mp hu
        obtain ⟨w, hw, hweq⟩ := mem_image.mp ((mem_powersetCard.mp hS).1 hx)
        exact (e.symm_apply_eq.mpr hweq.symm) ▸ hw
      obtain ⟨C', _, hC'⟩ := exists_isNClique_cliqueOn_sup_selectorGraph hS'sub
        (by rw [card_image_of_injective _ e.symm.injective, (mem_powersetCard.mp hS).2])
      have hle : cliqueOn (S.image e.symm) ⊔ selectorGraph s p ≤ (cliqueOn S ⊔ H).comap e := by
        rintro x y (⟨hx, hy, hne⟩ | hsel)
        · obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
          obtain ⟨b, hb, rfl⟩ := mem_image.mp hy
          exact Or.inl ⟨by simpa using ha, by simpa using hb, fun h => hne (e.injective h)⟩
        · exact Or.inr (Or.inr (by simpa [sel] using hsel))
      exact hk_eq ▸ (exists_isNClique_comap_iff e).mp ⟨C', hC'.mono hle⟩
    have heval := (hDec (cliqueOn S ⊔ H)).mpr hcl
    by_cases hsame : evalNegBits Φ_step (cliqueOn S ⊔ H) k B = bits B
    · exact Or.inl (mem_filter.mpr ⟨hS, hsame ▸ heval⟩)
    · obtain ⟨j, hjB, heq_j, hne_j1⟩ :=
        exists_first_bit_diff Φ_step (cliqueOn S ⊔ H) H k B hsame
      have hnotH : ¬ DerivesGoal Φ_step H k j (bits j) := fun hH =>
        hne_j1 (evalNegBits_succ_eq_of_iff heq_j (by
          rw [heq_j]
          exact ⟨fun _ => hH, fun _ => derivesGoal_mono hStep le_sup_right (prevLe_refl _) hH⟩))
      have hderS : DerivesGoal Φ_step (cliqueOn S ⊔ H) k j (bits j) := by
        by_contra hnotS
        exact hne_j1 (evalNegBits_succ_eq_of_iff heq_j (by
          rw [heq_j]; exact ⟨fun h1 => absurd h1 hnotS, fun h2 => absurd h2 hnotH⟩))
      exact Or.inr (mem_biUnion.mpr ⟨j, mem_range.mpr hjB, by
        simp only [bucketStep, hnotH, not_false_eq_true, ↓reduceIte]
        exact mem_filter.mpr ⟨hS, hderS⟩⟩)
  refine ⟨U, H, by rw [card_image_of_injective _ e.injective, card_blockVertices], ?_⟩
  by_cases hfin : Nat.choose U.card h ≤ (B + 1) * bucketFinal.card
  · exact Or.inr ⟨bits B, fun N hsupp hcf hder =>
      let ⟨C, hC⟩ := (hDec (N ⊔ H)).mp
        (by rw [EvalStratified, ← hB_def, hN_agree N hsupp hcf B le_rfl]; exact hder)
      hNH_cf N hsupp hcf C hC, hfin⟩
  · left
    have hex : ∃ j ∈ range B, Nat.choose U.card h ≤ (B + 1) * (bucketStep j).card := by
      by_contra hall
      push Not at hall
      have h2 : ∑ j ∈ range B, (B + 1) * (bucketStep j).card ≤ B * Nat.choose U.card h :=
        (sum_le_sum fun j hj => le_of_lt (hall j hj)).trans_eq (by simp)
      have h4 := Nat.mul_le_mul_left (B + 1) hsum_card
      rw [Nat.mul_add, Finset.mul_sum] at h4
      linarith
    obtain ⟨j, hjrange, hjcard⟩ := hex
    have hjB : j < B := mem_range.mp hjrange
    have hnotH : ¬ DerivesGoal Φ_step H k j (bits j) := fun hH => by
      have hemp : bucketStep j = ∅ := by simp only [bucketStep, hH, not_true_eq_false, ↓reduceIte]
      rw [hemp, card_empty, Nat.mul_zero] at hjcard
      omega
    have hbuck : bucketStep j = (U.powersetCard h).filter
        fun S => DerivesGoal Φ_step (cliqueOn S ⊔ H) k j (bits j) := by
      simp only [bucketStep, hnotH, not_false_eq_true, ↓reduceIte]
    refine ⟨j, bits j, hjB, fun N hsupp hcf hderN => ?_, hbuck ▸ hjcard⟩
    have hx := congrFun (hN_agree N hsupp hcf (j + 1) hjB) ⟨j, lt_trans hjB hBv⟩
    simp only [bits, evalNegBits_succ, hN_agree N hsupp hcf j (le_of_lt hjB), ↓reduceIte,
      decide_eq_decide] at hx
    exact hx.mpr hnotH hderN

end Cslib.Logic.ESO.Horn.NegationBounded
