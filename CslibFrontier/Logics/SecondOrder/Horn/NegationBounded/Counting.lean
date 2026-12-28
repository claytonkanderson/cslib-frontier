/-
Copyright (c) 2026 Clayton K. Anderson. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Clayton K. Anderson
-/

module
-- upstream: candidate

public import CslibFrontier.Foundations.Combinatorics.SimpleGraph.CliqueOn
public import CslibFrontier.Foundations.Combinatorics.Sunflower.Pluck
public import Mathlib.Combinatorics.SimpleGraph.Clique
import CslibFrontier.Foundations.Data.Finset.CardCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Sunflower-plucking counting bounds on colorings and cliques

This module provides the `U`-scoped Razborov–Alon–Boppana counting layer [Razborov1985]
[AlonBoppana1987] [Jukna2012, Chapter 9] over a surviving vertex subset `U : Finset (Fin v)`,
building directly on `Cslib.pluckNormalForm` (`Sunflower.Pluck`) and
`Cslib.ForMathlib.SimpleGraph.cliqueOn` (`CliqueOn`) [Anderson2026, Section 3.1].

For a family `ℱ : Finset (Finset (Fin v))` of vertex subsets of `U` of size at most `ℓ`, define
`evalFam G ℱ := ∃ A ∈ ℱ, G.IsClique (A : Set (Fin v))`. On colorings `χ : Fin v → Fin c`
generating the `U`-scoped Turán graph `colorGraph U χ` (`Adj x y ↔ x ∈ U ∧ y ∈ U ∧ χ x ≠ χ y`):

* Plucking `ℱ` to its sunflower normal form `Cslib.pluckNormalForm p ℱ` reduces the family size to
  at most `Cslib.sunflowerBound p ℓ`, preserves acceptance of every `cliqueOn S`, and introduces at
  most `ℱ.card * c ^ v / 2 ^ p` false positives among colorings (`pluckNormalForm_spec`).
* Every nonempty family of subsets of `U` of size at most `ℓ` accepts at least half of all
  `c`-colorings whenever `2 * ℓ ^ 2 ≤ c` (`card_evalFam_nonempty_ge`).
* Dropping a single subset `C ⊆ U` of size at least `ℓ + 1` causes at most
  `((2 * h) / |U|) ^ (ℓ + 1) * Nat.choose |U| h` false negatives among `h`-cliques inside `U`
  (`card_powersetCard_superset_le`).

## Main definitions

* `Cslib.Logic.ESO.Horn.NegationBounded.colorGraph`: the `U`-scoped `c`-coloring graph.
* `Cslib.Logic.ESO.Horn.NegationBounded.evalFam`: monotone DNF clique evaluation of a set family.

## Main results

* `Cslib.Logic.ESO.Horn.NegationBounded.support_colorGraph_subset`: `colorGraph U χ` is supported
  on `U`.
* `Cslib.Logic.ESO.Horn.NegationBounded.cliqueFree_colorGraph`: any `(h - 1)`-coloring graph is
  `h`-clique-free.
* `Cslib.Logic.ESO.Horn.NegationBounded.card_bad_sunflower`: single-sunflower false-positive bound
  on colorings.
* `Cslib.Logic.ESO.Horn.NegationBounded.pluckNormalForm_spec`: full specification of
  `Cslib.pluckNormalForm` on `U`-scoped colorings and cliques.
* `Cslib.Logic.ESO.Horn.NegationBounded.card_evalFam_nonempty_ge`: every nonempty small family
  accepts at least half of all colorings.
* `Cslib.Logic.ESO.Horn.NegationBounded.card_powersetCard_superset_le`: false-negative truncation
  bound for a single large subset.

## References

* [A. A. Razborov, *Lower bounds on the monotone complexity of some Boolean
  functions*][Razborov1985]. Section and theorem locators are unverified.
* [N. Alon and R. B. Boppana, *The monotone circuit complexity of Boolean
  functions*][AlonBoppana1987]. Section and theorem locators are unverified.
* [S. Jukna, *Boolean Function Complexity: Advances and Frontiers*][Jukna2012], Chapter 9.
* [C. K. Anderson, *Mechanized Negation-Limited and Symmetry-Breaking SO-Horn Lower Bounds for
  k-Clique in Lean 4*][Anderson2026], Section 3.1.
-/

public section

namespace Cslib.Logic.ESO.Horn.NegationBounded

open Finset Cslib.ForMathlib.SimpleGraph

/-! ### `U`-scoped coloring graphs and family evaluation -/

/-- The `U`-scoped graph induced by a coloring `χ : Fin v → Fin c`: vertices `x, y` are adjacent
iff both lie in `U` and receive distinct colors. -/
@[expose]
def colorGraph {v c : ℕ} (U : Finset (Fin v)) (χ : Fin v → Fin c) : SimpleGraph (Fin v) where
  Adj x y := x ∈ U ∧ y ∈ U ∧ χ x ≠ χ y
  symm := ⟨fun _ _ h => ⟨h.2.1, h.1, h.2.2.symm⟩⟩
  loopless := ⟨fun _ h => h.2.2 rfl⟩

/-- `colorGraph U χ` is supported on `U`. -/
theorem support_colorGraph_subset {v c : ℕ} (U : Finset (Fin v)) (χ : Fin v → Fin c) :
    (colorGraph U χ).support ⊆ (U : Set (Fin v)) :=
  fun _ ⟨_, h⟩ => h.1

/-- Every `(h - 1)`-coloring graph is `h`-clique-free (`1 ≤ h`). -/
theorem cliqueFree_colorGraph {v h : ℕ} (hh : 1 ≤ h) (U : Finset (Fin v))
    (χ : Fin v → Fin (h - 1)) : (colorGraph U χ).CliqueFree h := by
  classical
  intro S hS
  have hcard : (S.image χ).card < S.card := by
    calc (S.image χ).card
        ≤ (Finset.univ : Finset (Fin (h - 1))).card := card_le_univ _
      _ = h - 1 := by simp
      _ < h := by omega
      _ = S.card := hS.card_eq.symm
  obtain ⟨x, hx, y, hy, hne, heq⟩ := exists_ne_map_eq_of_card_image_lt hcard
  exact (hS.isClique hx hy hne).2.2 heq

/-- On a subset `A ⊆ U`, `A` is a clique in `colorGraph U χ` iff `χ` is injective on `A`. -/
theorem isClique_colorGraph_iff {v c : ℕ} {U A : Finset (Fin v)} (hAU : A ⊆ U)
    (χ : Fin v → Fin c) :
    (colorGraph U χ).IsClique (A : Set (Fin v)) ↔ Set.InjOn χ (A : Set (Fin v)) := by
  constructor
  · intro hcl x hx y hy heq
    by_contra hne
    exact (hcl hx hy hne).2.2 heq
  · intro hinj x hx y hy hne
    exact ⟨hAU hx, hAU hy, fun heq => hne (hinj hx hy heq)⟩

/-- If `A ⊆ S`, then `A` is a clique in `cliqueOn S`. -/
theorem isClique_cliqueOn_of_subset {v : ℕ} {S A : Finset (Fin v)} (hAS : A ⊆ S) :
    (cliqueOn S).IsClique (A : Set (Fin v)) :=
  fun _ hx _ hy hne => ⟨hAS hx, hAS hy, hne⟩

/-- Conversely, any clique `A` in `cliqueOn S` of size at least `2` is contained in `S`. -/
theorem subset_of_isClique_cliqueOn {v : ℕ} {S A : Finset (Fin v)} (hcard : 2 ≤ A.card)
    (hcl : (cliqueOn S).IsClique (A : Set (Fin v))) : A ⊆ S := by
  intro x hx
  have hne : (A.erase x).Nonempty := by
    rw [← card_pos, card_erase_of_mem hx]
    omega
  obtain ⟨y, hy⟩ := hne
  exact (hcl hx (mem_of_mem_erase hy) (ne_of_mem_erase hy).symm).1

/-- Monotone DNF evaluation of a family of vertex subsets on a graph `G`: some member of `ℱ` forms
a clique in `G`. -/
@[expose]
def evalFam {v : ℕ} (G : SimpleGraph (Fin v)) (ℱ : Finset (Finset (Fin v))) : Prop :=
  ∃ A ∈ ℱ, G.IsClique (A : Set (Fin v))

/-- `evalFam` is empty on `∅`. -/
@[simp]
theorem evalFam_empty {v : ℕ} (G : SimpleGraph (Fin v)) :
    evalFam G ∅ ↔ False := by
  simp [evalFam]

/-- `evalFam` distributes over union. -/
theorem evalFam_union {v : ℕ} (G : SimpleGraph (Fin v))
    (ℱ₁ ℱ₂ : Finset (Finset (Fin v))) :
    evalFam G (ℱ₁ ∪ ℱ₂) ↔ evalFam G ℱ₁ ∨ evalFam G ℱ₂ := by
  simp only [evalFam, mem_union]
  constructor
  · rintro ⟨A, h1 | h2, hcl⟩
    · exact Or.inl ⟨A, h1, hcl⟩
    · exact Or.inr ⟨A, h2, hcl⟩
  · rintro (⟨A, h1, hcl⟩ | ⟨A, h2, hcl⟩)
    · exact ⟨A, Or.inl h1, hcl⟩
    · exact ⟨A, Or.inr h2, hcl⟩

/-- `evalFam` is monotone in the graph `G`. -/
theorem evalFam_mono_graph {v : ℕ} {G₁ G₂ : SimpleGraph (Fin v)} (hG : G₁ ≤ G₂)
    {ℱ : Finset (Finset (Fin v))} (h : evalFam G₁ ℱ) : evalFam G₂ ℱ := by
  obtain ⟨A, hA, hcl⟩ := h
  exact ⟨A, hA, hcl.mono hG⟩

/-! ### Sunflower false-positive bound and `pluckNormalForm_spec` -/

open scoped Classical in
/-- **Single-sunflower false-positive bound.** For a `Cslib.IsSunflower 𝒮 C` of sets of size at
most `ℓ` (`2 * ℓ ^ 2 ≤ c`), at most `c ^ v / 2 ^ 𝒮.card` colorings make `C` rainbow while failing
to make any petal rainbow. -/
theorem card_bad_sunflower {v c ℓ : ℕ} (hc : 2 * ℓ ^ 2 ≤ c)
    {𝒮 : Finset (Finset (Fin v))} {C : Finset (Fin v)}
    (hsf : Cslib.IsSunflower 𝒮 C) (hcard : ∀ A ∈ 𝒮, A.card ≤ ℓ) :
    2 ^ 𝒮.card *
      (Finset.univ.filter fun χ : Fin v → Fin c =>
        Set.InjOn χ (C : Set (Fin v)) ∧ ∀ A ∈ 𝒮, ¬ Set.InjOn χ (A : Set (Fin v))).card
      ≤ c ^ v := by
  let Target := Finset.univ.filter fun χ : Fin v → Fin c =>
    Set.InjOn χ (C : Set (Fin v)) ∧ ∀ A ∈ 𝒮, ¬ Set.InjOn χ (A : Set (Fin v))
  rcases Target.eq_empty_or_nonempty with hemp | ⟨χ₀, hχ₀⟩
  · change 2 ^ 𝒮.card * Target.card ≤ c ^ v
    rw [hemp, card_empty, Nat.mul_zero]
    exact Nat.zero_le _
  let pairs (A : Finset (Fin v)) : Finset (Fin v × Fin v) :=
    ((A \ C) ×ˢ A).filter fun uv => uv.1 ≠ uv.2
  let Prof := ∀ A : 𝒮, pairs A.val
  have hex_pair : ∀ (χ : Fin v → Fin c), χ ∈ Target →
      ∃ π : Prof, ∀ A : 𝒮, χ (π A).val.1 = χ (π A).val.2 := fun χ hχ => by
    obtain ⟨hC, hS⟩ := (mem_filter.mp hχ).2
    have hstep : ∀ A : 𝒮, ∃ uv : pairs A.val, χ uv.val.1 = χ uv.val.2 := fun A => by
      have hnot := hS A.val A.property
      simp only [Set.InjOn, not_forall] at hnot
      obtain ⟨u, hu, w, hw, heq, hne⟩ := hnot
      by_cases huC : u ∈ C
      · have hwC : w ∉ C := fun hwC => hne (hC huC hwC heq)
        exact ⟨⟨(w, u), mem_filter.mpr ⟨mem_product.mpr ⟨mem_sdiff.mpr ⟨hw, hwC⟩, hu⟩,
          Ne.symm hne⟩⟩, heq.symm⟩
      · exact ⟨⟨(u, w), mem_filter.mpr ⟨mem_product.mpr ⟨mem_sdiff.mpr ⟨hu, huC⟩, hw⟩, hne⟩⟩, heq⟩
    exact Classical.axiomOfChoice hstep
  have hfst_inj : ∀ π : Prof, Function.Injective fun A : 𝒮 => (π A).val.1 := fun π A B hAB => by
    by_contra hne
    have hAB' : (π A).val.1 = (π B).val.1 := hAB
    have hA := mem_sdiff.mp (mem_product.mp (mem_filter.mp (π A).property).1).1
    have hB := mem_sdiff.mp (mem_product.mp (mem_filter.mp (π B).property).1).1
    have hAB_ne : A.val ≠ B.val := fun e => hne (Subtype.ext e)
    exact hA.2 (hsf.2 A.property B.property hAB_ne ▸ mem_inter.mpr ⟨hA.1, hAB' ▸ hB.1⟩)
  have hScard_le : 𝒮.card ≤ v := by
    obtain ⟨π₀, _⟩ := hex_pair χ₀ hχ₀
    simpa only [Fintype.card_coe, Fintype.card_fin] using
      Fintype.card_le_of_injective _ (hfst_inj π₀)
  have hprof_card : Fintype.card Prof ≤ (ℓ ^ 2) ^ 𝒮.card := by
    rw [Fintype.card_pi]
    calc ∏ A : 𝒮, Fintype.card (pairs A.val)
        ≤ ∏ _A : 𝒮, ℓ ^ 2 := prod_le_prod fun A _ => by
          rw [Fintype.card_coe]
          calc (pairs A.val).card ≤ ((A.val \ C) ×ˢ A.val).card := card_le_card (filter_subset _ _)
            _ = (A.val \ C).card * A.val.card := card_product _ _
            _ ≤ ℓ * ℓ := Nat.mul_le_mul ((card_le_card sdiff_subset).trans (hcard A.val A.property))
                (hcard A.val A.property)
            _ = ℓ ^ 2 := (pow_two ℓ).symm
      _ = (ℓ ^ 2) ^ 𝒮.card := by simp
  have hfiber_le : ∀ π : Prof,
      (univ.filter fun χ : Fin v → Fin c => ∀ A : 𝒮, χ (π A).val.1 = χ (π A).val.2).card ≤
        c ^ (v - 𝒮.card) := fun π => by
    let sel : Finset (Fin v) := univ.image fun A : 𝒮 => (π A).val.1
    let O := (univ : Finset (Fin v)) \ sel
    have hsel_card : sel.card = 𝒮.card := by
      rw [card_image_of_injective _ (hfst_inj π), card_univ, Fintype.card_coe]
    have hsnd_not : ∀ A : 𝒮, (π A).val.2 ∉ sel := fun A hmem => by
      obtain ⟨B, _, hBA⟩ := mem_image.mp hmem
      have hAp := mem_filter.mp (π A).property
      have hBp := mem_filter.mp (π B).property
      by_cases hAB : A = B
      · subst hAB
        exact hAp.2 hBA
      · have hB1 := mem_sdiff.mp (mem_product.mp hBp.1).1
        have hA2 := (mem_product.mp hAp.1).2
        have hne : A.val ≠ B.val := fun e => hAB (Subtype.ext e)
        exact hB1.2 (hsf.2 A.property B.property hne ▸ mem_inter.mpr ⟨hBA ▸ hA2, hB1.1⟩)
    let fib := univ.filter fun χ : Fin v → Fin c => ∀ A : 𝒮, χ (π A).val.1 = χ (π A).val.2
    have hinj : Function.Injective fun (χ : fib) (x : O) => χ.val x.val := fun χ₁ χ₂ heq =>
      Subtype.ext <| funext fun x => by
        by_cases hx : x ∈ sel
        · obtain ⟨A, _, rfl⟩ := mem_image.mp hx
          rw [(mem_filter.mp χ₁.property).2 A, (mem_filter.mp χ₂.property).2 A]
          exact congrFun heq ⟨_, mem_sdiff.mpr ⟨mem_univ _, hsnd_not A⟩⟩
        · exact congrFun heq ⟨x, mem_sdiff.mpr ⟨mem_univ _, hx⟩⟩
    have hcard_O : O.card = v - 𝒮.card := by
      rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, hsel_card]
    simpa only [Fintype.card_coe, Fintype.card_fun, Fintype.card_fin, hcard_O] using
      Fintype.card_le_of_injective _ hinj
  have hTarget_le : Target.card ≤ (ℓ ^ 2) ^ 𝒮.card * c ^ (v - 𝒮.card) := by
    have hcov := card_le_card_mul_of_forall_exists (t := (univ : Finset Prof))
      (fun π => univ.filter fun χ : Fin v → Fin c => ∀ A : 𝒮, χ (π A).val.1 = χ (π A).val.2)
      (fun χ hχ => let ⟨π, hπ⟩ := hex_pair χ hχ; ⟨π, mem_univ π, mem_filter.mpr ⟨mem_univ χ, hπ⟩⟩)
      (fun π _ => hfiber_le π)
    rw [card_univ] at hcov
    exact hcov.trans (Nat.mul_le_mul_right _ hprof_card)
  calc 2 ^ 𝒮.card * Target.card
      ≤ 2 ^ 𝒮.card * ((ℓ ^ 2) ^ 𝒮.card * c ^ (v - 𝒮.card)) := Nat.mul_le_mul_left _ hTarget_le
    _ = (2 * ℓ ^ 2) ^ 𝒮.card * c ^ (v - 𝒮.card) := by rw [mul_pow, Nat.mul_assoc]
    _ ≤ c ^ 𝒮.card * c ^ (v - 𝒮.card) :=
        Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hc 𝒮.card)
    _ = c ^ (𝒮.card + (v - 𝒮.card)) := (pow_add c _ _).symm
    _ = c ^ v := by rw [Nat.add_sub_of_le hScard_le]

open scoped Classical in
/-- **Full specification of `Cslib.pluckNormalForm` on `U`-scoped graphs.** Plucking any family
`ℱ` of subsets of `U` of size at most `ℓ` yields a family of size at most
`Cslib.sunflowerBound p ℓ`, preserves membership inside `U` and cardinality `≤ ℓ`, preserves
acceptance on every `cliqueOn S`, and introduces at most `ℱ.card * c ^ v / 2 ^ p` false positives
on `U`-scoped `c`-colorings. -/
theorem pluckNormalForm_spec {v c ℓ p : ℕ} (hp : 2 ≤ p) (hc : 2 * ℓ ^ 2 ≤ c)
    (U : Finset (Fin v)) (ℱ : Finset (Finset (Fin v)))
    (hℱ : ∀ A ∈ ℱ, A ⊆ U ∧ A.card ≤ ℓ) :
    (Cslib.pluckNormalForm p ℱ).card ≤ Cslib.sunflowerBound p ℓ ∧
    (∀ A ∈ Cslib.pluckNormalForm p ℱ, A ⊆ U ∧ A.card ≤ ℓ) ∧
    (∀ S : Finset (Fin v), evalFam (cliqueOn S) ℱ →
      evalFam (cliqueOn S) (Cslib.pluckNormalForm p ℱ)) ∧
    2 ^ p *
      (Finset.univ.filter fun χ : Fin v → Fin c =>
        evalFam (colorGraph U χ) (Cslib.pluckNormalForm p ℱ) ∧
          ¬ evalFam (colorGraph U χ) ℱ).card
      ≤ ℱ.card * c ^ v := by
  obtain ⟨m, hm, hrel⟩ := Cslib.relatesInSteps_pluckNormalForm (p := p) ℱ
  have hsteps : ∀ {𝒢 : Finset (Finset (Fin v))} {k : ℕ},
      Relation.RelatesInSteps (Cslib.Pluck p) ℱ 𝒢 k →
      (∀ A ∈ 𝒢, A ⊆ U ∧ A.card ≤ ℓ) ∧
      2 ^ p * (Finset.univ.filter fun χ : Fin v → Fin c =>
        evalFam (colorGraph U χ) 𝒢 ∧ ¬ evalFam (colorGraph U χ) ℱ).card ≤ k * c ^ v := by
    intro 𝒢 k h
    induction h with
    | refl =>
      refine ⟨hℱ, ?_⟩
      have hemp : (Finset.univ.filter fun χ : Fin v → Fin c =>
          evalFam (colorGraph U χ) ℱ ∧ ¬ evalFam (colorGraph U χ) ℱ) = ∅ := by
        rw [filter_eq_empty_iff]
        rintro _ _ ⟨h1, h2⟩
        exact h2 h1
      rw [hemp, card_empty, Nat.mul_zero]
      exact Nat.zero_le _
    | @tail ℋ 𝒢' n _ hstep ih =>
      obtain ⟨hℋ, ih_fp⟩ := ih
      refine ⟨fun A hA => let ⟨B, hB, hAB⟩ := hstep.exists_superset hA
        ⟨Subset.trans hAB (hℋ B hB).1, le_trans (card_le_card hAB) (hℋ B hB).2⟩, ?_⟩
      obtain ⟨_, S, hSℋ, hScard, K, hSK, rfl⟩ := hstep
      obtain ⟨A₀, hA₀⟩ := card_pos.mp (by omega : 0 < S.card)
      have hKU : K ⊆ U := Subset.trans (hSK.subset_of_mem hA₀) (hℋ A₀ (hSℋ hA₀)).1
      have hcov := card_le_card_add_card
        (s := Finset.univ.filter fun χ : Fin v → Fin c =>
          evalFam (colorGraph U χ) (insert K (ℋ \ S)) ∧ ¬ evalFam (colorGraph U χ) ℱ)
        (t₁ := Finset.univ.filter fun χ : Fin v → Fin c =>
          evalFam (colorGraph U χ) ℋ ∧ ¬ evalFam (colorGraph U χ) ℱ)
        (t₂ := Finset.univ.filter fun χ : Fin v → Fin c =>
          Set.InjOn χ (K : Set (Fin v)) ∧ ∀ A ∈ S, ¬ Set.InjOn χ (A : Set (Fin v)))
        (fun χ hχ => by
          obtain ⟨hins, hnotℱ⟩ := (mem_filter.mp hχ).2
          by_cases hℋev : evalFam (colorGraph U χ) ℋ
          · exact Or.inl (mem_filter.mpr ⟨mem_univ _, hℋev, hnotℱ⟩)
          · right
            refine mem_filter.mpr ⟨mem_univ _, ?_⟩
            rcases hins with ⟨A, hA, hclA⟩
            rcases mem_insert.mp hA with rfl | hA'
            · exact ⟨(isClique_colorGraph_iff hKU χ).mp hclA, fun B hB hinjB =>
                hℋev ⟨B, hSℋ hB, (isClique_colorGraph_iff (hℋ B (hSℋ hB)).1 χ).mpr hinjB⟩⟩
            · exact False.elim (hℋev ⟨A, (mem_sdiff.mp hA').1, hclA⟩))
      have hbad := hScard ▸ card_bad_sunflower hc hSK (fun A hA => (hℋ A (hSℋ hA)).2)
      calc 2 ^ p * _ ≤ 2 ^ p * (_ + _) := Nat.mul_le_mul_left _ hcov
        _ = 2 ^ p * _ + 2 ^ p * _ := Nat.mul_add _ _ _
        _ ≤ n * c ^ v + c ^ v := Nat.add_le_add ih_fp hbad
        _ = (n + 1) * c ^ v := by ring
  obtain ⟨hsub, hfp⟩ := hsteps hrel
  refine ⟨Cslib.card_pluckNormalForm_le hp (fun A hA => (hℱ A hA).2), hsub, ?_,
    le_trans hfp (Nat.mul_le_mul_right _ hm)⟩
  intro S ⟨A, hA, hclA⟩
  obtain ⟨B, hB, hBA⟩ := Cslib.exists_subset_of_mem_pluckNormalForm (p := p) hA
  exact ⟨B, hB, hclA.subset (coe_subset.mpr hBA)⟩

/-! ### Nonempty-family coloring lower bound -/

open scoped Classical in
/-- Any nonempty family `ℱ` of subsets of `U` of size at most `ℓ` accepts at least half of all
`c`-colorings (`2 * ℓ ^ 2 ≤ c`). -/
theorem card_evalFam_nonempty_ge {v c ℓ : ℕ} (hc : 2 * ℓ ^ 2 ≤ c)
    (U : Finset (Fin v)) {ℱ : Finset (Finset (Fin v))} (hne : ℱ.Nonempty)
    (hℱ : ∀ A ∈ ℱ, A ⊆ U ∧ A.card ≤ ℓ) :
    c ^ v ≤ 2 * (Finset.univ.filter fun χ : Fin v → Fin c =>
      evalFam (colorGraph U χ) ℱ).card := by
  obtain ⟨A, hA⟩ := hne
  have hsf : Cslib.IsSunflower ({A} : Finset (Finset (Fin v))) ∅ :=
    ⟨by simp, fun _ h₁ _ h₂ hne => absurd (by rw [mem_singleton.mp h₁, mem_singleton.mp h₂]) hne⟩
  have hbad := card_bad_sunflower (c := c) hc hsf (fun B hB => (mem_singleton.mp hB) ▸ (hℱ A hA).2)
  rw [card_singleton, pow_one] at hbad
  have hsplit := card_filter_add_card_filter_not (s := (univ : Finset (Fin v → Fin c)))
    (p := fun χ => Set.InjOn χ (A : Set (Fin v)))
  rw [card_univ, Fintype.card_fun, Fintype.card_fin, Fintype.card_fin] at hsplit
  have hnot_le : (univ.filter fun χ : Fin v → Fin c => ¬ Set.InjOn χ (A : Set (Fin v))).card ≤
      (Finset.univ.filter fun χ : Fin v → Fin c =>
        Set.InjOn χ ((∅ : Finset (Fin v)) : Set (Fin v)) ∧
          ∀ B ∈ ({A} : Finset (Finset (Fin v))), ¬ Set.InjOn χ (B : Set (Fin v))).card :=
    card_filter_le_card_filter fun _ _ h =>
      ⟨by simp, fun B hB => (mem_singleton.mp hB) ▸ h⟩
  have hacc_le : (univ.filter fun χ : Fin v → Fin c => Set.InjOn χ (A : Set (Fin v))).card ≤
      (Finset.univ.filter fun χ : Fin v → Fin c => evalFam (colorGraph U χ) ℱ).card :=
    card_filter_le_card_filter fun χ _ h =>
      ⟨A, hA, (isClique_colorGraph_iff (hℱ A hA).1 χ).mpr h⟩
  linarith

/-! ### Clique-subset truncation bound -/

private theorem choose_sub_mul_le (u k : ℕ) :
    ∀ c ≤ k, c ≤ u → (u - c) ^ c * Nat.choose (u - c) (k - c) ≤ k ^ c * Nat.choose u k
  | 0, _, _ => by simp
  | c + 1, hck, hcu => by
    have ih := choose_sub_mul_le u k c (by omega) (by omega)
    have hstep : (u - c) * Nat.choose (u - (c + 1)) (k - (c + 1)) =
        (k - c) * Nat.choose (u - c) (k - c) := by
      have hu1 : u - c = (u - (c + 1)) + 1 := by omega
      have hk1 : k - c = (k - (c + 1)) + 1 := by omega
      rw [hu1, hk1, Nat.mul_comm (k - (c + 1) + 1)]
      exact Nat.add_one_mul_choose_eq (u - (c + 1)) (k - (c + 1))
    have hle1 : (u - (c + 1)) ^ (c + 1) * Nat.choose (u - (c + 1)) (k - (c + 1)) ≤
        (u - c) ^ c * ((u - c) * Nat.choose (u - (c + 1)) (k - (c + 1))) := by
      rw [pow_succ']
      have hsub : u - (c + 1) ≤ u - c := by omega
      have hpow : (u - (c + 1)) ^ c ≤ (u - c) ^ c := Nat.pow_le_pow_left hsub c
      calc (u - (c + 1)) * (u - (c + 1)) ^ c * Nat.choose (u - (c + 1)) (k - (c + 1))
          = (u - (c + 1)) ^ c * ((u - (c + 1)) * Nat.choose (u - (c + 1)) (k - (c + 1))) := by ring
        _ ≤ (u - c) ^ c * ((u - c) * Nat.choose (u - (c + 1)) (k - (c + 1))) :=
            Nat.mul_le_mul hpow (Nat.mul_le_mul_right _ hsub)
    rw [hstep] at hle1
    calc (u - (c + 1)) ^ (c + 1) * Nat.choose (u - (c + 1)) (k - (c + 1))
        ≤ (u - c) ^ c * ((k - c) * Nat.choose (u - c) (k - c)) := hle1
      _ = (k - c) * ((u - c) ^ c * Nat.choose (u - c) (k - c)) := by ring
      _ ≤ k * (k ^ c * Nat.choose u k) := Nat.mul_le_mul (Nat.sub_le k c) ih
      _ = k ^ (c + 1) * Nat.choose u k := by rw [pow_succ']; ring

/-- **Single-set truncation bound.** Dropping a subset `C ⊆ U` of size at least `ℓ + 1` affects
at most `((2 * k) / U.card) ^ (ℓ + 1) * Nat.choose U.card k` subsets `S ∈ U.powersetCard k`. -/
theorem card_powersetCard_superset_le {v k ℓ : ℕ} (U C : Finset (Fin v))
    (hCU : C ⊆ U) (hCge : ℓ + 1 ≤ C.card) (hu : 2 * k ≤ U.card) :
    U.card ^ (ℓ + 1) * ((U.powersetCard k).filter (fun S => C ⊆ S)).card ≤
      (2 * k) ^ (ℓ + 1) * Nat.choose U.card k := by
  by_cases hCk : k < C.card
  · have hemp : (U.powersetCard k).filter (fun S => C ⊆ S) = ∅ := by
      rw [filter_eq_empty_iff]
      intro S hS hCS
      exact Nat.not_le_of_gt hCk ((mem_powersetCard.mp hS).2 ▸ card_le_card hCS)
    rw [hemp, card_empty, Nat.mul_zero]
    exact Nat.zero_le _
  · have hClek : C.card ≤ k := Nat.le_of_not_lt hCk
    have hCleu : C.card ≤ U.card := card_le_card hCU
    rw [card_filter_powersetCard_subset C U k hCU hClek]
    have hbase := choose_sub_mul_le U.card k C.card hClek hCleu
    have hu2 : U.card ≤ 2 * (U.card - C.card) := by
      have hsub := Nat.sub_add_cancel hCleu
      linarith
    have hfull : U.card ^ C.card * Nat.choose (U.card - C.card) (k - C.card) ≤
        (2 * k) ^ C.card * Nat.choose U.card k := by
      calc U.card ^ C.card * Nat.choose (U.card - C.card) (k - C.card)
          ≤ (2 * (U.card - C.card)) ^ C.card * Nat.choose (U.card - C.card) (k - C.card) :=
            Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hu2 C.card)
        _ = 2 ^ C.card * ((U.card - C.card) ^ C.card *
              Nat.choose (U.card - C.card) (k - C.card)) := by
            rw [mul_pow]
            ring
        _ ≤ 2 ^ C.card * (k ^ C.card * Nat.choose U.card k) := Nat.mul_le_mul_left _ hbase
        _ = (2 * k) ^ C.card * Nat.choose U.card k := by
            rw [mul_pow]
            ring
    have hupos : 0 < U.card ^ (C.card - (ℓ + 1)) := Nat.pow_pos (by linarith)
    apply Nat.le_of_mul_le_mul_right _ hupos
    calc U.card ^ (ℓ + 1) * Nat.choose (U.card - C.card) (k - C.card) *
            U.card ^ (C.card - (ℓ + 1))
        = (U.card ^ (ℓ + 1) * U.card ^ (C.card - (ℓ + 1))) *
            Nat.choose (U.card - C.card) (k - C.card) := by ring
      _ = U.card ^ C.card * Nat.choose (U.card - C.card) (k - C.card) := by
            rw [← pow_add, Nat.add_sub_of_le hCge]
      _ ≤ (2 * k) ^ C.card * Nat.choose U.card k := hfull
      _ = ((2 * k) ^ (ℓ + 1) * (2 * k) ^ (C.card - (ℓ + 1))) * Nat.choose U.card k := by
            rw [← pow_add, Nat.add_sub_of_le hCge]
      _ = (2 * k) ^ (ℓ + 1) * Nat.choose U.card k * (2 * k) ^ (C.card - (ℓ + 1)) := by ring
      _ ≤ (2 * k) ^ (ℓ + 1) * Nat.choose U.card k * U.card ^ (C.card - (ℓ + 1)) :=
            Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hu _)

end Cslib.Logic.ESO.Horn.NegationBounded
