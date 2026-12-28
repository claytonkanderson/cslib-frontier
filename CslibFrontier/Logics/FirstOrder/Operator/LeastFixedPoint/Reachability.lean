/-
Copyright (c) 2026 Samuel Schlesinger. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Samuel Schlesinger
-/

module
-- upstream: candidate

public import CslibFrontier.Logics.FirstOrder.Operator.LeastFixedPoint
public import CslibFrontier.Logics.FirstOrder.Operator.TransitiveClosure
public import CslibFrontier.Logics.FirstOrder.Operator.Quantifiers

/-!
# Backward reachability by a checked least fixed point

From first-order edge and terminal formulas on tuples of arity k, construct a positive
fixed point of arity k. The result holds for arbitrary structures, including infinite ones.
-/

public section
open FirstOrder Language Relation

namespace Cslib.Logic.FO.LFP

variable {L : Language} {α : Type*} {Γ : List ℕ} {k : ℕ}
  (E : L.Formula (α ⊕ Fin (2 * k))) (T : L.Formula (α ⊕ Fin k))

private def liftEdge : α ⊕ Fin (2 * k) → (α ⊕ Fin k) ⊕ Fin k :=
  Sum.elim (fun a => .inl (.inl a)) (TC.pair (fun i => .inl (.inr i)) Sum.inr)

private noncomputable def reachBody : RawFormula L (k :: Γ) (α ⊕ Fin k) :=
  Operator.Formula.disj (.ofFO T)
    (.exs k (.conj (.ofFO (E.relabel liftEdge)) (.rel .here (fun i => .var (.inr i)))))

private theorem posReach : Positive (reachBody (Γ := Γ) E T) := by
  simp [Positive, reachBody, Operator.Formula.disj, Operator.Formula.checkPolarity]

/-- Reach a tuple satisfying T, with the starting tuple given by the arguments. -/
noncomputable def reach (a : Fin k → L.Term α) : Formula L Γ α :=
  Formula.lfp ⟨reachBody E T, by
    simp [reachBody, Operator.Formula.disj, Operator.Formula.wellFormed]⟩ (posReach E T) a

variable {M : Type*} [L.Structure M] (ρ : Operator.RelEnv Γ M) (v : α → M)

private theorem liftEdge_apply (x y : Fin k → M) :
    Sum.elim (Sum.elim v x) y ∘ liftEdge = Sum.elim v (TC.pair x y) := by
  funext i
  cases i with
  | inl => rfl
  | inr i =>
    let a : Fin (2 * k) → M :=
      Sum.elim (Sum.elim v x) y ∘ TC.pair (fun i => .inl (.inr i)) Sum.inr
    have h₁ : TC.left a = x := by
      funext j
      change Sum.elim (Sum.elim v x) y (TC.left (TC.pair _ _) j) = x j
      rw [TC.left_pair]
      rfl
    have h₂ : TC.right a = y := by
      funext j
      change Sum.elim (Sum.elim v x) y (TC.right (TC.pair _ _) j) = y j
      rw [TC.right_pair]
      rfl
    exact congrFun (show a = TC.pair x y by rw [← h₁, ← h₂, TC.pair_left_right]) i

private theorem reachStep (R : Set (Fin k → M)) (x : Fin k → M) :
    x ∈ step (reachBody E T) ρ v R ↔
      T.Realize (Sum.elim v x) ∨ ∃ y ∈ R, E.Realize (Sum.elim v (TC.pair x y)) := by
  change (reachBody E T).Realize interpretation (ScopedEnv.cons R ρ) (Sum.elim v x) ↔ _
  simp only [reachBody, Operator.Formula.realize_disj, Operator.Formula.realize_ofFO,
    Operator.Formula.realize_exs, Operator.Formula.realize_conj, Language.Formula.realize_relabel,
    liftEdge_apply, Operator.Formula.realize_rel, Term.realize_var, Sum.elim_inr,
    ScopedEnv.cons_here, and_comm]

/-- The checked LFP accepts exactly the tuples admitting a finite path to a terminal tuple. -/
theorem realize_reach (a : Fin k → L.Term α) :
    (reach E T a).Realize ρ v ↔ ∃ y, T.Realize (Sum.elim v y) ∧
      ReflTransGen (fun x y => E.Realize (Sum.elim v (TC.pair x y)))
        (fun i => (a i).realize v) y := by
  unfold reach
  rw [Formula.realize_lfp]
  let W := (stepHom (reachBody E T) (posReach E T) ρ v).lfp
  let P := {x | ∃ y, T.Realize (Sum.elim v y) ∧
    ReflTransGen (fun x y => E.Realize (Sum.elim v (TC.pair x y))) x y}
  constructor
  · apply lfp_le (reachBody E T) (posReach E T) ρ v (R := P)
    intro x hx
    rcases (reachStep E T ρ v P x).mp hx with h | ⟨y, ⟨z, hz, hy⟩, e⟩
    · exact ⟨x, h, .refl⟩
    · exact ⟨z, hz, hy.head e⟩
  · rintro ⟨y, ht, hp⟩
    have process : step (reachBody E T) ρ v W ⊆ W :=
      (step_lfp (reachBody E T) (posReach E T) ρ v).le
    suffices ∀ x, ReflTransGen (fun x y => E.Realize (Sum.elim v (TC.pair x y))) x y →
        x ∈ W from this _ hp
    intro x h
    induction h using ReflTransGen.head_induction_on with
    | refl => exact process ((reachStep E T ρ v W _).mpr (.inl ht))
    | head e _ ih => exact process ((reachStep E T ρ v W _).mpr (.inr ⟨_, ih, e⟩))

end Cslib.Logic.FO.LFP
