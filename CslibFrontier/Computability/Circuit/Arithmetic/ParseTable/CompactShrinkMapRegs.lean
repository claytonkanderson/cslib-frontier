/-
Copyright (c) 2026 Vincent Liew. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vincent Liew
-/
module
-- upstream: candidate

public import CslibFrontier.Computability.Circuit.Arithmetic.ParseTable.CompactShrinkHiddenRegs
import CslibFrontier.Foundations.Combinatorics.Packing.BalancedOffsets

/-!
# Compact registers for the output wires and local maps of a shrinking step

A compact shrinking leaf computes the widths in the local recipe of a shrinking step with a
register program of `Recipe.CompactReg` instructions (see `CompactShrinkHiddenRegs` for the hidden
word). This file adds the emitters for two more parts of that recipe at an output position `v`.

* The received word of `v` holds its `out + out` oriented output half-wires. A half-wire of a
  motif `m` is a balanced piece of the packed width of a supply wire of `m`, and that width is the
  grid copy count of `m` times the base power plus the selected payload word. The emitter computes
  the width of every half-wire, through the AB total, AB demand, copy count and supply width of its
  motif, and the offset of every half-wire in the received word.
* Each local map of `v` reads the AB demand, the grid copy count and the two grid directions of its
  motif, and the offset of its AB piece in the balanced split of its AB bundle.

Each emitter has a `_prefix` and a `_length` lemma (it only appends, and appends a fixed number of
registers), a `_bounded` lemma (its instructions satisfy `CompactReg.Bounded`) and a `_sound`
lemma (its registers hold the intended values when those values fit under the register cap).

## Main definitions

* `BinaryLane.ShrinkVertexStep.emitShrinkOutRegs`: the width and offset of every output half-wire
  at `v`.
* `BinaryLane.ShrinkVertexStep.emitShrinkMapDirRegs`: for a family of motifs, the AB demand, the
  grid copy count, the two grid directions and the offset of the AB piece of each.

## Main results

* `BinaryLane.ShrinkVertexStep.emitShrinkOutRegs_sound`: the registers hold the received widths
  `BinaryLane.levelRecWidth` of the output network at `v` and their offsets.
* `BinaryLane.ShrinkVertexStep.emitShrinkMapDirRegs_sound`: the registers hold the AB demands,
  the grid copy counts, the grid directions and the AB piece offsets.
-/

public section

open Cslib.ForMathlib.Fin (balancedBlockSize)

namespace Cslib.Circuits.Frontier.ShrinkPacking.BinaryLane.ShrinkVertexStep

open Recipe Geometry SixPartyLayout

variable {n j r out : ℕ} {A : Level n (2 ^ j) (shrinkBits j r)}
  {B : Level (n * 2 ^ tagBits (2 ^ j)) out r} (step : ShrinkVertexStep A B)

/-- A supply edge with a retained slot forces `3 * quarter (2 ^ j) ≤ out`: every motif slot comes
with the full physical degree of its position. -/
private theorem three_mul_quarter_le_out {first : Bool} {e : Supply}
    (h : 0 < keptCount (2 ^ j) out first e) : 3 * quarter (2 ^ j) ≤ out := by
  have hs : keptCount (2 ^ j) out first e ≤ ∑ e, keptCount (2 ^ j) out first e :=
    Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ e)
  exact ((Nat.le_mul_of_pos_left _ (Nat.two_pow_pos j)).trans
    (Nat.le_mul_of_pos_right _ (h.trans_le hs))).trans (slotDegree_le first out)

/-! ### Output half-wires -/

/-- The instruction for the total width of the AB bundle of the motif of output half-wire `s` at
`v`, or the constant `0` when `s` is a padding slot. -/
private def shrinkOutAbTotReg (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ) (s : Fin (out + out)) : CompactReg :=
  match step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | .inl ⟨_, m, _⟩ =>
    .sum (List.ofFn fun k : Fin (quarter (2 ^ j)) => inReg (step.motifAbArc m k))
  | .inr _ => .const 0

/-- The instruction for the AB demand of the motif of output half-wire `s` at `v`, from its AB
total in register `abTot s`, or the constant `0` when `s` is a padding slot. -/
private def shrinkOutDemAbReg (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (abTot : Fin (out + out) → ℕ) (s : Fin (out + out)) : CompactReg :=
  match step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | .inl ⟨_, m, _⟩ =>
    .balanced (abTot s) (3 * quarter (2 ^ j))
      ((relativeBundleOrder step.geometry).motifOrder.symm m).2.val
  | .inr _ => .const 0

/-- The instruction for the grid copy count of the motif of output half-wire `s` at `v`, from its
AB demand in register `demAb s` and the width of its CD wire, or the constant `0` when `s` is a
padding slot. -/
private def shrinkOutCopReg (res power : ℕ) (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ) (demAb : Fin (out + out) → ℕ)
    (s : Fin (out + out)) : CompactReg :=
  match step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | .inl ⟨_, m, _⟩ => .gridCopies [demAb s, inReg (step.motifArc m)] (power * res)
  | .inr _ => .const 0

/-- The instruction for the packed width of the supply wire of output half-wire `s` at `v`: the
copy count in register `cop s` times `power`, plus the selected payload word. It is the constant
`0` when `s` is a padding slot. -/
private def shrinkOutSupReg (power : ℕ) (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (payReg : step.geometry.Motif → Supply → ℕ) (cop : Fin (out + out) → ℕ)
    (s : Fin (out + out)) : CompactReg :=
  match step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | .inl ⟨e, m, _⟩ => .linear (cop s) power (payReg m e)
  | .inr _ => .const 0

/-- The instruction for the width of output half-wire `s` at `v`: its balanced piece of the supply
width in register `sup s`, or the constant `0` when `s` is a padding slot. -/
private def shrinkOutHalfReg (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (sup : Fin (out + out) → ℕ) (s : Fin (out + out)) : CompactReg :=
  match step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | .inl ⟨e, _, idx⟩ => .balanced (sup s) (keptCount (2 ^ j) out step.layout e) idx.val
  | .inr _ => .const 0

/-- The registers emitted for the `out + out` output half-wires at a position, and the extended
program. -/
structure ShrinkOutRegs (out : ℕ) where
  /-- The width of each output half-wire. -/
  outHalfW : Fin (out + out) → ℕ
  /-- The offset of each output half-wire in the received word. -/
  recvOff : Fin (out + out) → ℕ
  /-- The program after the output registers. -/
  prog : List CompactReg

/-- The number of registers `emitShrinkOutRegs` appends: six batches of `out + out`. -/
@[expose] def shrinkOutRegCount (out : ℕ) : ℕ :=
  6 * (out + out)

section OutRegs

variable (res power : ℕ) (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
  (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ)
  (payReg : step.geometry.Motif → Supply → ℕ) (prog : List CompactReg)

/-- Emit the width and the offset of every output half-wire at `v`. The AB totals, AB demands,
copy counts and supply widths of their motifs come first and are not returned. -/
def emitShrinkOutRegs : ShrinkOutRegs out := buildRegs prog do
  let totals ← batchRegs (step.shrinkOutAbTotReg v inReg)
  let demands ← batchRegs (step.shrinkOutDemAbReg v totals)
  let copies ← batchRegs (step.shrinkOutCopReg res power v inReg demands)
  let supply ← batchRegs (step.shrinkOutSupReg power v payReg copies)
  let widths ← batchRegs (step.shrinkOutHalfReg v supply)
  let offsets ← batchRegs fun s : Fin (out + out) =>
    .sum (List.ofFn fun i : Fin s.val => widths (Fin.castLE s.isLt.le i))
  return ShrinkOutRegs.mk widths offsets

/-- `emitShrinkOutRegs` only appends to the program. -/
theorem emitShrinkOutRegs_prefix :
    prog <+: (step.emitShrinkOutRegs res power v inReg payReg prog).prog := by
  simp only [emitShrinkOutRegs, buildRegs_batch, buildRegs_pure, emitFinRegs, List.append_assoc]
  exact List.prefix_append ..

/-- `emitShrinkOutRegs` appends `shrinkOutRegCount out` registers. -/
theorem emitShrinkOutRegs_length :
    (step.emitShrinkOutRegs res power v inReg payReg prog).prog.length =
      prog.length + shrinkOutRegCount out := by
  simp only [emitShrinkOutRegs, buildRegs_batch, buildRegs_pure, emitFinRegs_length,
    shrinkOutRegCount]
  ring

/-- The instructions of `emitShrinkOutRegs` are bounded, and so are its width and offset
registers. -/
theorem emitShrinkOutRegs_bounded {M L B_bits : ℕ}
    (hp : ∀ g ∈ prog, g.Bounded M L B_bits)
    (hab : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → ∀ k, inReg (step.motifAbArc m k) ≤ M)
    (hcd : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → inReg (step.motifArc m) ≤ M)
    (hpay : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → payReg m e ≤ M)
    (hL : out + out - 1 ≤ L)
    (hM : max (prog.length + shrinkOutRegCount out) (max (power * res) power) ≤ M) :
    let outR := step.emitShrinkOutRegs res power v inReg payReg prog
    (∀ g ∈ outR.prog, g.Bounded M L B_bits) ∧
    (∀ s, outR.outHalfW s ≤ M) ∧ (∀ s, outR.recvOff s ≤ M) := by
  simp only [max_le_iff] at hM
  obtain ⟨hlen, hpr, hpow⟩ := hM
  have hout : out ≤ M := by unfold shrinkOutRegCount at hlen; omega
  have htwo := two_le_quarter j
  have hcap := (step.emitShrinkOutRegs_length res power v inReg payReg prog).trans_le
    (hlen.trans (Nat.le_succ _))
  refine (show RegCheck M L B_bits _ _ from ?_) hcap
  simp only [emitShrinkOutRegs, buildRegs_batch, buildRegs_pure]
  refine .batch fun off => .batch fun width => .batch fun sup => .batch fun cop =>
    .batch fun dem => .batch fun tot => fun _ =>
    ⟨hp, ?_, ?_, ?_, ?_, ?_, fun s => .sum_ofFn (by have := s.isLt; omega) fun _ => width _,
      width, off⟩
  all_goals
    intro s
    simp only [shrinkOutAbTotReg, shrinkOutDemAbReg, shrinkOutCopReg,
      shrinkOutSupReg, shrinkOutHalfReg]
    rcases hs : step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
      ⟨e, m, idx⟩ | _
    case inr => exact Nat.zero_le _
    have hq := three_mul_quarter_le_out idx.pos
  · exact .sum_ofFn (by omega) (hab s e m idx hs)
  · exact ⟨tot s, by omega,
      ((relativeBundleOrder step.geometry).motifOrder.symm m).2.isLt.le.trans (by omega)⟩
  · exact ⟨by simp only [List.length_cons, List.length_nil]; omega,
      by simpa [hcd s e m idx hs] using dem s, hpr⟩
  · exact ⟨cop s, hpow, hpay s e m idx hs⟩
  · have hkc := (keptCount_le_out (d := 2 ^ j) out step.layout e).trans hout
    exact ⟨sup s, hkc, idx.isLt.le.trans hkc⟩

end OutRegs

/-- At an output half-wire of a motif `m`, the first three batches of `emitShrinkOutRegs` hold the
AB total, the AB demand and the grid copy count of `m`. -/
private theorem shrinkOut_cop_holds {K : Type*} (res power : ℕ) (N : A.Network K)
    (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ)
    {bound Wmax : ℕ} {halo : List Bool} {prog : List CompactReg} {s : Fin (out + out)} {e m idx}
    (hs : step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩)
    (hinAb : ∀ k, RegHolds bound halo prog (inReg (step.motifAbArc m k))
        (N.width (step.motifAbArc m k)) ∧ N.width (step.motifAbArc m k) ≤ Wmax)
    (hinCd : RegHolds bound halo prog (inReg (step.motifArc m)) (N.width (step.motifArc m)) ∧
      N.width (step.motifArc m) ≤ Wmax)
    (hbd : max (quarter (2 ^ j) * Wmax) (Wmax + 1) ≤ bound) :
    let r1 := emitFinRegs (step.shrinkOutAbTotReg v inReg) prog
    let r2 := emitFinRegs (step.shrinkOutDemAbReg v r1.1) r1.2
    let r3 := emitFinRegs (step.shrinkOutCopReg res power v inReg r2.1) r2.2
    RegHolds bound halo r3.2 (r3.1 s)
      (gridCopies ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width m)
        res power) := by
  intro r1 r2 r3
  have hsize := step.motifBounds res power N m (fun k => (hinAb k).2) hinCd.2
  rw [max_le_iff] at hbd
  have h1 : RegHolds bound halo r1.2 (r1.1 s) (∑ k, N.width (step.motifAbArc m k)) :=
    ⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s (fun _ hrs => by
      rw [shrinkOutAbTotReg, hs]
      exact CompactReg.evalRaw_sum_ofFn fun k => (hrs _ (hinAb k).1.1).trans (hinAb k).1.2)
      (hsize.total.trans hbd.1)⟩
  have h2 : RegHolds bound halo r2.2 (r2.1 s)
      ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width m .ab) :=
    ⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s (fun _ hrs => by
      rw [shrinkOutDemAbReg, hs]
      simp only [CompactReg.evalRaw, (hrs _ h1.1).trans h1.2]
      rfl) (hsize.ab.trans ((Nat.le_succ _).trans hbd.2))⟩
  exact ⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s (fun _ hrs => by
    rw [shrinkOutCopReg, hs]
    simp only [CompactReg.evalRaw_gridCopies_pair, (hrs _ h2.1).trans h2.2,
      getD_of_prefix_agreement hrs ((emitFinRegs_prefix ..).trans (emitFinRegs_prefix ..))
        hinCd.1.1 (hinCd.1.2.trans (step.demandAt_cd_eq N m).symm)]
    rfl) (hsize.copies.trans hbd.2)⟩

/-- Each output half-wire register of `emitShrinkOutRegs` holds the received width of its
half-wire, which is at most `(Wmax + 1) * S.power + WordMax`. -/
private theorem shrinkOut_width_holds {K : Type*} [CommSemiring K] (S : ShrinkGrid K)
    (N : A.Network K)
    (term : step.geometry.PackedTerm (step.inputNetwork N) step.layout out
      (cyclicTag (BitString.zmodEquivFin (tagBits (2 ^ j)))))
    (horder : term.order = relativeBundleOrder step.geometry)
    (grid : S.SelectedGridTerm (step.inputNetwork N) term)
    (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ) (payReg : step.geometry.Motif → Supply → ℕ)
    {bound Wmax WordMax : ℕ} {halo : List Bool} {prog : List CompactReg} (s : Fin (out + out))
    (hinAb : ∀ e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → ∀ k, RegHolds bound halo prog (inReg (step.motifAbArc m k))
        (N.width (step.motifAbArc m k)) ∧ N.width (step.motifAbArc m k) ≤ Wmax)
    (hinCd : ∀ e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → RegHolds bound halo prog (inReg (step.motifArc m))
        (N.width (step.motifArc m)) ∧ N.width (step.motifArc m) ≤ Wmax)
    (hpay : ∀ e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → RegHolds bound halo prog (payReg m e) ((grid.choice m).val e).val ∧
        ((grid.choice m).val e).val ≤ WordMax)
    (hbd : (out + out) * ((Wmax + 1) * S.power + WordMax) ≤ bound) :
    let r1 := emitFinRegs (step.shrinkOutAbTotReg v inReg) prog
    let r2 := emitFinRegs (step.shrinkOutDemAbReg v r1.1) r1.2
    let r3 := emitFinRegs (step.shrinkOutCopReg S.resolution S.power v inReg r2.1) r2.2
    let r4 := emitFinRegs (step.shrinkOutSupReg S.power v payReg r3.1) r3.2
    let r5 := emitFinRegs (step.shrinkOutHalfReg v r4.1) r4.2
    RegHolds bound halo r5.2 (r5.1 s)
      (levelRecWidth B v (step.outputNumbering.network term.network).width s) ∧
    levelRecWidth B v (step.outputNumbering.network term.network).width s ≤
      (Wmax + 1) * S.power + WordMax := by
  intro r1 r2 r3 r4 r5
  have hU := (Nat.le_mul_of_pos_left _ (Nat.zero_lt_of_lt s.isLt)).trans hbd
  change RegHolds bound halo r5.2 (r5.1 s) (step.geometry.paddedWidth term.width
      (step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)))) ∧
    step.geometry.paddedWidth term.width
      (step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s))) ≤ _
  cases hs : step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) with
  | inr _ =>
    exact ⟨⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s
      (fun _ _ => by rw [shrinkOutHalfReg, hs]; rfl) (Nat.zero_le _)⟩, Nat.zero_le _⟩
  | inl sl =>
    obtain ⟨e, m, idx⟩ := sl
    have hP := hpay e m idx hs
    have hsup := step.term_width_le S N term horder grid (step.motifBounds S.resolution S.power N m
      (fun k => (hinAb e m idx hs k).2) (hinCd e m idx hs).2).copies hP.2
    have hcop : RegHolds bound halo r3.2 (r3.1 s)
        ((runCompactRegs bound halo r3.2).getD (r3.1 s) 0) :=
      ⟨emitFinRegs_lt .., rfl⟩
    -- The copy register only matters when `S.power > 0`; it is multiplied by `0` otherwise.
    have hval : (runCompactRegs bound halo r3.2).getD (r3.1 s) 0 * S.power +
        ((grid.choice m).val e).val = term.width m e := by
      rw [step.term_width_eq_grid S N term horder grid]
      rcases Nat.eq_zero_or_pos S.power with h0 | hpos
      · simp [h0]
      have hW : Wmax + 1 ≤ (Wmax + 1) * S.power + WordMax :=
        (Nat.le_mul_of_pos_right _ hpos).trans (Nat.le_add_right ..)
      have hq : quarter (2 ^ j) ≤ out + out := by have := three_mul_quarter_le_out idx.pos; omega
      rw [(step.shrinkOut_cop_holds S.resolution S.power N v inReg hs (hinAb e m idx hs)
        (hinCd e m idx hs) (max_le ((Nat.mul_le_mul hq (Nat.le_of_succ_le hW)).trans hbd)
          (hW.trans hU))).2]
    have h4 : RegHolds bound halo r4.2 (r4.1 s) (term.width m e) :=
      ⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s (fun _ hrs => by
        rw [shrinkOutSupReg, hs, ← hval]
        simp only [CompactReg.evalRaw, (hrs _ hcop.1).trans hcop.2,
          getD_of_prefix_agreement hrs (((emitFinRegs_prefix ..).trans
            (emitFinRegs_prefix ..)).trans (emitFinRegs_prefix ..)) hP.1.1 hP.1.2])
        (hsup.trans hU)⟩
    have hpiece := (Nat.le_add_left ..).trans ((Packing.pieceOffset_add_le _ idx).trans hsup)
    exact ⟨⟨emitFinRegs_lt .., getD_runCompactRegs_emitFinRegs_at _ s (fun _ hrs => by
      rw [shrinkOutHalfReg, hs]
      simp only [CompactReg.evalRaw, (hrs _ h4.1).trans h4.2]
      rfl) (hpiece.trans hU)⟩, hpiece⟩

/-- If, at every output half-wire at `v` of a motif `m` and supply `e`, `inReg` holds the widths of
the AB and CD arcs of `m`, each at most `Wmax`, and `payReg m e` holds the selected payload word of
`m` at `e`, at most `WordMax`, and if `out + out` times the supply-width bound
`(Wmax + 1) * S.power + WordMax` is at most `bound`, the output registers hold the received width of
every half-wire and its offset in the received word. -/
theorem emitShrinkOutRegs_sound {K : Type*} [CommSemiring K] (S : ShrinkGrid K) (N : A.Network K)
    (term : step.geometry.PackedTerm (step.inputNetwork N) step.layout out
      (cyclicTag (BitString.zmodEquivFin (tagBits (2 ^ j)))))
    (horder : term.order = relativeBundleOrder step.geometry)
    (grid : S.SelectedGridTerm (step.inputNetwork N) term)
    (v : Fin (n * 2 ^ tagBits (2 ^ j)) × BitString r)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ) (payReg : step.geometry.Motif → Supply → ℕ)
    {bound Wmax WordMax : ℕ} {halo : List Bool} {prog : List CompactReg}
    (hinAb : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → ∀ k, RegHolds bound halo prog (inReg (step.motifAbArc m k))
        (N.width (step.motifAbArc m k)) ∧ N.width (step.motifAbArc m k) ≤ Wmax)
    (hinCd : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → RegHolds bound halo prog (inReg (step.motifArc m))
        (N.width (step.motifArc m)) ∧ N.width (step.motifArc m) ≤ Wmax)
    (hpay : ∀ s e m idx, step.outputNumbering.edges.symm (B.halfArc v (finSumFinEquiv.symm s)) =
      .inl ⟨e, m, idx⟩ → RegHolds bound halo prog (payReg m e) ((grid.choice m).val e).val ∧
        ((grid.choice m).val e).val ≤ WordMax)
    (hbd : (out + out) * ((Wmax + 1) * S.power + WordMax) ≤ bound) :
    let outR := step.emitShrinkOutRegs S.resolution S.power v inReg payReg prog
    (∀ s, RegHolds bound halo outR.prog (outR.outHalfW s)
      (levelRecWidth B v (step.outputNumbering.network term.network).width s)) ∧
    ∀ s, RegHolds bound halo outR.prog (outR.recvOff s)
      (Packing.offset (levelRecWidth B v (step.outputNumbering.network term.network).width) id
        s) := by
  simp (config := { zeta := false }) only [emitShrinkOutRegs, buildRegs_batch, buildRegs_pure]
  extract_lets r1 r2 r3 r4 r5 r6
  have hwidth (s : Fin (out + out)) :
      RegHolds bound halo r5.2 (r5.1 s)
        (levelRecWidth B v (step.outputNumbering.network term.network).width s) ∧
      levelRecWidth B v (step.outputNumbering.network term.network).width s ≤
        (Wmax + 1) * S.power + WordMax :=
    step.shrinkOut_width_holds S N term horder grid v inReg payReg s (hinAb s) (hinCd s) (hpay s)
      hbd
  have hsum : ∑ s, levelRecWidth B v (step.outputNumbering.network term.network).width s ≤ bound :=
    ((Finset.sum_le_sum fun s _ => (hwidth s).2).trans_eq (by simp)).trans hbd
  exact ⟨fun s => (hwidth s).1.mono (emitFinRegs_prefix ..), fun s => ⟨emitFinRegs_lt ..,
    getD_runCompactRegs_offsets r5.1 _ (fun s => (hwidth s).1) hsum s⟩⟩

/-! ### Directions and AB piece offsets of the local maps -/

/-- The registers emitted for a family of `mc` motifs (the motifs of the local maps at a position),
and the extended program. -/
structure ShrinkMapDirRegs (mc : ℕ) where
  /-- The AB demand of each motif. -/
  demAb : Fin mc → ℕ
  /-- The grid copy count of each motif. -/
  cop : Fin mc → ℕ
  /-- The grid direction of the AB demand of each motif. -/
  dirAb : Fin mc → ℕ
  /-- The grid direction of the CD demand of each motif. -/
  dirCd : Fin mc → ℕ
  /-- The offset of the AB piece of each motif in the balanced split of its AB bundle. -/
  abOff : Fin mc → ℕ
  /-- The program after the registers. -/
  prog : List CompactReg

/-- The number of registers `emitShrinkMapDirRegs` appends: the motif batch, the two directions,
the balanced blocks of the AB totals and the AB piece offsets. -/
@[expose] def shrinkMapDirRegCount (mc j : ℕ) : ℕ :=
  3 * mc + mc + mc + mc * (3 * quarter (2 ^ j)) + mc

section MapDirRegs

variable (res power : ℕ) {mc : ℕ} (motif : Fin mc → step.geometry.Motif)
  (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ) (prog : List CompactReg)

/-- Emit, for each of `mc` motifs, the AB demand, the grid copy count, the two grid directions
and the offset of its AB piece. The AB totals, from `emitMotifBatch`, and the balanced blocks
they split into are not returned. -/
def emitShrinkMapDirRegs : ShrinkMapDirRegs mc :=
  let b := step.emitMotifBatch res power motif inReg prog
  buildRegs b.prog do
    let dirAb ← batchRegs fun k : Fin mc => .gridDir (b.demAb k) (b.cop k) power
    let dirCd ← batchRegs fun k : Fin mc =>
      .gridDir (inReg (step.motifArc (motif k))) (b.cop k) power
    let sizes ← batchRegs fun kt : Fin (mc * (3 * quarter (2 ^ j))) =>
      let p := finProdFinEquiv.symm kt
      .balanced (b.abTot p.1) (3 * quarter (2 ^ j)) p.2.val
    let offsets ← batchRegs fun k : Fin mc =>
      let piece := ((relativeBundleOrder step.geometry).motifOrder.symm (motif k)).2
      .sum (List.ofFn fun t : Fin piece.val =>
        sizes (finProdFinEquiv (k, Fin.castLE piece.isLt.le t)))
    return ShrinkMapDirRegs.mk b.demAb b.cop dirAb dirCd offsets

/-- `emitShrinkMapDirRegs` only appends to the program. -/
theorem emitShrinkMapDirRegs_prefix :
    prog <+: (step.emitShrinkMapDirRegs res power motif inReg prog).prog :=
  ((((step.emitMotifBatch_prefix ..).trans (emitFinRegs_prefix ..)).trans
    (emitFinRegs_prefix ..)).trans (emitFinRegs_prefix ..)).trans (emitFinRegs_prefix ..)

/-- `emitShrinkMapDirRegs` appends `shrinkMapDirRegCount mc j` registers. -/
theorem emitShrinkMapDirRegs_length :
    (step.emitShrinkMapDirRegs res power motif inReg prog).prog.length =
      prog.length + shrinkMapDirRegCount mc j := by
  simp only [emitShrinkMapDirRegs, buildRegs_batch, buildRegs_pure, shrinkMapDirRegCount,
    emitFinRegs_length, step.emitMotifBatch_length]
  ring

/-- The instructions of `emitShrinkMapDirRegs` are bounded, and so are all its registers. -/
theorem emitShrinkMapDirRegs_bounded {M L B_bits : ℕ}
    (hp : ∀ g ∈ prog, g.Bounded M L B_bits)
    (hab : ∀ k i, inReg (step.motifAbArc (motif k) i) ≤ M)
    (hcd : ∀ k, inReg (step.motifArc (motif k)) ≤ M)
    (hL : 3 * quarter (2 ^ j) - 1 ≤ L)
    (hM : max (prog.length + shrinkMapDirRegCount mc j) (max (power * res) power) ≤ M) :
    let d := step.emitShrinkMapDirRegs res power motif inReg prog
    (∀ g ∈ d.prog, g.Bounded M L B_bits) ∧
    (∀ k, d.demAb k ≤ M) ∧ (∀ k, d.cop k ≤ M) ∧
    (∀ k, d.dirAb k ≤ M) ∧ (∀ k, d.dirCd k ≤ M) ∧ (∀ k, d.abOff k ≤ M) := by
  rcases Nat.eq_zero_or_pos mc with rfl | hmc
  · -- With no motif nothing is appended.
    have hd := (step.emitShrinkMapDirRegs_prefix res power motif inReg prog).eq_of_length
      (by rw [step.emitShrinkMapDirRegs_length]; simp [shrinkMapDirRegCount])
    exact ⟨fun g hg => hp g (hd ▸ hg), finZeroElim, finZeroElim, finZeroElim, finZeroElim,
      finZeroElim⟩
  simp only [max_le_iff] at hM
  obtain ⟨hlen, hpr, hpow⟩ := hM
  have hcap := (step.emitShrinkMapDirRegs_length res power motif inReg prog).trans_le
    (hlen.trans (Nat.le_succ _))
  unfold shrinkMapDirRegCount at hlen
  have hq : 3 * quarter (2 ^ j) ≤ M := by
    have := Nat.le_mul_of_pos_left (3 * quarter (2 ^ j)) hmc
    omega
  obtain ⟨hpB, htot, hdem, hcop⟩ := step.emitMotifBatch_bounded res power motif inReg prog hp hab
    hcd (by omega) (max_le (by omega) (max_le hq hpr))
  refine (show RegCheck M L B_bits _ _ from ?_) hcap
  simp only [emitShrinkMapDirRegs, buildRegs_batch, buildRegs_pure]
  refine .batch fun offsets => .batch fun sizes => .batch fun cd => .batch fun ab =>
    fun _ => ⟨hpB, fun k => ⟨hdem k, hcop k, hpow⟩, fun k => ⟨hcd k, hcop k, hpow⟩,
      fun kt => ⟨htot _, hq, (finProdFinEquiv.symm kt).2.isLt.le.trans hq⟩,
      fun k => .sum_ofFn ?_ fun _ => sizes _, hdem, hcop, ab, cd, offsets⟩
  have := ((relativeBundleOrder step.geometry).motifOrder.symm (motif k)).2.isLt
  omega

end MapDirRegs

/-- If `inReg` holds the widths of the AB and CD arcs of the motifs, each at most `Wmax`, and
`max (quarter (2 ^ j) * Wmax) (Wmax + 1) ≤ bound`, the registers hold the AB demand, the grid copy
count and the two grid directions of each motif, and the offset of its AB piece in the balanced
split of its AB bundle. -/
theorem emitShrinkMapDirRegs_sound {K : Type*} (res power : ℕ) (N : A.Network K)
    {mc : ℕ} (motif : Fin mc → step.geometry.Motif)
    (inReg : Arc n (2 ^ j) (shrinkBits j r) → ℕ)
    {bound Wmax : ℕ} {halo : List Bool} {prog : List CompactReg}
    (hinAb : ∀ k i, RegHolds bound halo prog (inReg (step.motifAbArc (motif k) i))
        (N.width (step.motifAbArc (motif k) i)) ∧
      N.width (step.motifAbArc (motif k) i) ≤ Wmax)
    (hinCd : ∀ k, RegHolds bound halo prog (inReg (step.motifArc (motif k)))
        (N.width (step.motifArc (motif k))) ∧
      N.width (step.motifArc (motif k)) ≤ Wmax)
    (hbd : max (quarter (2 ^ j) * Wmax) (Wmax + 1) ≤ bound) :
    let d := step.emitShrinkMapDirRegs res power motif inReg prog
    (∀ k, RegHolds bound halo d.prog (d.demAb k)
      ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width (motif k) .ab)) ∧
    (∀ k, RegHolds bound halo d.prog (d.cop k)
      (gridCopies ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width
        (motif k)) res power)) ∧
    (∀ k, RegHolds bound halo d.prog (d.dirAb k)
      (gridDirection ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width
        (motif k)) res power .ab)) ∧
    (∀ k, RegHolds bound halo d.prog (d.dirCd k)
      (gridDirection ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width
        (motif k)) res power .cd)) ∧
    ∀ k, RegHolds bound halo d.prog (d.abOff k)
      (Packing.offset (balancedBlockSize (∑ i, N.width (step.motifAbArc (motif k) i))
        (3 * quarter (2 ^ j))) id
        ((relativeBundleOrder step.geometry).motifOrder.symm (motif k)).2) := by
  have hbS := step.emitMotifBatch_sound res power N motif inReg hinAb hinCd hbd
  have hsize (k) := step.motifBounds res power N (motif k) (fun i => (hinAb k i).2) (hinCd k).2
  rw [max_le_iff] at hbd
  simp (config := { zeta := false }) only [emitShrinkMapDirRegs, buildRegs_batch, buildRegs_pure]
  extract_lets b r1 r2 sizes offsets
  have hr1 := RegHolds.emitFinRegs_gridDir hbS.2.1 hbS.2.2 (p := power) (fun k =>
    Nat.succ_le_succ ((Nat.div_le_self _ _).trans (hsize k).ab) |>.trans hbd.2)
  have hcd (k) : RegHolds bound halo r1.2 (inReg (step.motifArc (motif k)))
      ((relativeBundleOrder step.geometry).demandAt (step.inputNetwork N).width (motif k) .cd) := by
    rw [step.demandAt_cd_eq N]
    exact (hinCd k).1.mono ((step.emitMotifBatch_prefix ..).trans (emitFinRegs_prefix ..))
  have hr2 := RegHolds.emitFinRegs_gridDir hcd (fun k => (hbS.2.2 k).mono (emitFinRegs_prefix ..))
    (p := power) (fun k => Nat.succ_le_succ ((Nat.div_le_self _ _).trans
      ((step.demandAt_cd_eq N (motif k)).trans_le (hinCd k).2)) |>.trans hbd.2)
  have hb2 : b.prog <+: r2.2 := (emitFinRegs_prefix ..).trans (emitFinRegs_prefix ..)
  have h2ab : r2.2 <+: offsets.2 := (emitFinRegs_prefix ..).trans (emitFinRegs_prefix ..)
  refine ⟨fun k => (hbS.2.1 k).mono (hb2.trans h2ab), fun k => (hbS.2.2 k).mono (hb2.trans h2ab),
    fun k => (hr1 k).mono ((emitFinRegs_prefix ..).trans h2ab), fun k => (hr2 k).mono h2ab, ?_⟩
  have hs (kt : Fin (mc * (3 * quarter (2 ^ j)))) :=
    RegHolds.emitFinRegs_balanced (fun kt => (hbS.1 (finProdFinEquiv.symm kt).1).mono hb2)
      (p := fun _ => 3 * quarter (2 ^ j)) (idx := fun kt => (finProdFinEquiv.symm kt).2.val) kt
  refine RegHolds.of_emitFinRegs _ _ (fun k _ hrs => ?_)
    (fun k => (Nat.le_add_right ..).trans ((Packing.pieceOffset_add_le _ _).trans
      (hbS.1 k).le_bound))
  dsimp only
  rw [Packing.offset_id_eq_sum]
  refine CompactReg.evalRaw_sum_ofFn fun t => ?_
  have h := hs (finProdFinEquiv (k, Fin.castLE
    ((relativeBundleOrder step.geometry).motifOrder.symm (motif k)).2.isLt.le t))
  rw [hrs _ h.1, h.2, Equiv.symm_apply_apply]
  rfl

end Cslib.Circuits.Frontier.ShrinkPacking.BinaryLane.ShrinkVertexStep

end
