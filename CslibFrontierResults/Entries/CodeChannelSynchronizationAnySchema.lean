/-
Copyright (c) 2026 Christian Reitwiessner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Christian Reitwiessner
-/

module
-- upstream: local-only (result registry collection)
import CslibFrontierResults.Registry
import CslibFrontier.Computability.Languages.Code.ChannelSynchronizationAnySchema

/-!
# Collected results: synchronization on channels over all word schemata
-/

register_result "channel-all-schemata-synchronization" where
  title := "Uniformly synchronous codes and synchronizing pairs on channels over all word \
    schemata (Definitions 4.2, 4.3), and Theorem 4.3 for η = ≤−ω"
  topic := "formal languages"
  sources := [
    { paper := JurgensenKonstantinidis1997,
      theorem := "Definitions 4.2, 4.3 (η = ω, −ω, ζ, ≤−ω, ≤ζ) and Theorem 4.3 (η = ≤−ω)",
      locator := "Section 2, pp. 516–518 (concatenation); Section 3, p. 523 (Definition 3.2, \
        𝒫₁, 𝒫₃) and p. 525 (η-messages); Section 4, pp. 535–537" }
  ]
  theorems := [
    Cslib.Language.FullChannel.exists_isUniformlySynchronousLeNegOmega_iff,
    Cslib.Language.FullChannel.IsUniformlySynchronousOn.hasSynchronizingPairsOn,
    Cslib.Language.FullChannel.HasSynchronizingPairsOn.isUniformlySynchronousOn
  ]
  corollaries := [
    Cslib.Language.FullChannel.IsUniformlySynchronousLeNegOmega.hasSynchronizingPairsLeNegOmega,
    Cslib.Language.FullChannel.HasSynchronizingPairsLeNegOmega.isUniformlySynchronousLeNegOmega,
    Cslib.Language.FullChannel.isContextPair_leNegOmega,
    Cslib.Language.FullChannel.IsAdmissibleFor₃.mem_outputs,
    Cslib.Language.AnySchema.append₃_eq_glue,
    Cslib.Language.AnySchema.glue_append_left,
    Cslib.Language.AnySchema.glue_append_right
  ]
  review := .recorded
  scope := "On the channel model of channel-all-schemata-proposition-4-1 (FullChannel on word \
    schemata of all index sets), Definitions 4.2 (uniformly (γ, η)-synchronous codes with delay \
    n) and 4.3 ((γ, η)-synchronizing pairs) for the index sets η ∈ {ω, −ω, ζ, ≤−ω, ≤ζ} that \
    channel-synchronization-decodability (η = *) and channel-synchronization-le-omega (η = ≤ω) \
    do not cover; both definitions list all seven index sets (pp. 535–536). The received word \
    u w' v and the input z₁ w z₂ must be defined, so by the table of p. 516 the left contexts are \
    in X^{≤−ω} ∩ X^{≤η} and the right ones in X^{≤ω} ∩ X^{≤η}; z₁ w and w z₂ range over \
    S(K^{≤η}) and u w' v, z₁ w z₂ over S(K^η) (for ω: S(K^{≤ω}) and S(K^ω)). The concatenation \
    u a v is AnySchema.glue, which agrees with AnySchema.append₃; middle parts w', x, y are \
    finite words, as they are under 𝒫₀; Definition 3.2 for (u)(w')(v) asks for all five blocks \
    at the times at which the whole word is received, with the times of the whole words as \
    printed (FullChannel.IsAdmissibleFor₃), and admissibility of (x)(y) for (w₁)(w₂) is the \
    finite one for the part of γ on 𝓘(X^{≤ω}). The standing assumptions (P-channel, \
    (γ, η)-correcting) are not part of the definitions. Theorem 4.3 is stated for \
    η ∈ {*, ≤ω, ≤−ω, ≤ζ} (p. 536); here it is proved for η = ≤−ω: if [] ∉ K (K ⊆ X⁺ in the \
    source) and different finite or left-infinite messages have disjoint output sets up to ∼ (as \
    for (γ, ≤−ω)-correcting codes), then K is uniformly (γ, ≤−ω)-synchronous iff for some n every \
    pair (x, y) with (x)(y) γ-admissible for (w₁)(w₂), w₁, w₂ ∈ S(Kⁿ), is \
    (γ, ≤−ω)-synchronizing, for any channel with 𝒫₁ (of its part on 𝓘(X^{≤ω})) and 𝒫₃; (a) with \
    delay n gives (b) with n, and (b) with n gives (a) with delay 2n. The proof follows the \
    source's, as in channel-synchronization-le-omega, through a generic version for contexts \
    containing the finite words, closed under concatenation with finite words and with one side \
    finite (FullChannel.IsContextPair). Not covered: Theorem 4.3 for η = ≤ζ. The source's proof \
    regroups u (x y) v as (u x)(y v) and (u)(x)(y v); for u left-infinite and v right-infinite \
    the concatenation of p. 518 puts the origin at the start of the right-infinite factor, so \
    these give the same bi-infinite word only up to a shift (by |y| on the output side and by \
    |w₂| on the input side), and the times at which Definition 3.2 compares the blocks change by \
    different amounts; the argument therefore does not transfer as printed, even for stationary \
    channels, and the equivalence for ≤ζ is left open (its two sides, IsUniformlySynchronousLeZeta \
    and HasSynchronizingPairsLeZeta, are stated). This is a gap in the transfer of the proof to \
    bi-infinite words, not a counterexample. Theorem 4.4 and Definition 4.4 are stated only for \
    η ∈ {*, ≤ω} (pp. 538–539) and are channel-synchronization-decodability and \
    channel-synchronization-le-omega."
