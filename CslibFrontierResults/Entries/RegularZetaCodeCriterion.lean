/-
Copyright (c) 2026 Christian Reitwiessner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Christian Reitwiessner
-/

module
-- upstream: local-only (result registry collection)
import CslibFrontierResults.Registry
import CslibFrontier.Computability.Languages.Code.RegularZetaDecision

/-!
# Collected results: a decidable sufficient condition for regular ζ-codes
-/

register_result "regular-zeta-code-criterion" where
  title := "A decidable sufficient condition for regular languages to be ζ-codes"
  topic := "formal languages"
  original := true
  sources := [
    { paper := JurgensenKonstantinidis1997,
      theorem := "Theorem 3.2 (case η = ζ, partial)",
      locator := "Vol. 1, Ch. 8, §3, pp. 525–528" }
  ]
  theorems := [
    Cslib.Language.isZetaCode_accepts_of_not_hasDisjointCycle,
    Cslib.Language.exists_isZetaCode_hasDisjointCycle
  ]
  corollaries := [
    Cslib.Language.hasDisjointCycle_of_offset
  ]
  review := .recorded
  scope := "Original sufficient condition, not the full decision procedure; the source gives only \
    a proof sketch for Theorem 3.2 (p. 528) and attributes the ζ case to another paper, which was \
    not consulted. For any Mathlib DFA M over an inhabited alphabet with finitely many states and \
    decidable acceptance: if M.accepts is an ω-code and a (−ω)-code and the product automaton \
    pairDFA M of regular-code-decidability has no disjoint cycle (HasDisjointCycle: a state at a \
    factor end of the first marking track, with the second track not dead, and a loop back to it \
    that marks both tracks but no letter on both), then M.accepts is a ζ-code (IsZetaCode, from \
    omega-codes). All three conditions are decidable for a finite alphabet \
    (regular-omega-code-decidability and instDecidableHasDisjointCycle). The proof uses that two \
    ζ-factorizations over an ω-code and (−ω)-code with a common cut are equivalent, so two \
    non-equivalent ones have disjoint cuts, and pigeonhole gives the cycle \
    (hasDisjointCycle_of_offset). The ω and (−ω) conditions alone do not suffice: {01, 10} \
    (Example 3.1(2), p. 525; exists_isBiprefix_not_isZetaCode in omega-codes). The condition is \
    not necessary: {00} is a ζ-code whose automaton has a disjoint cycle, from the factorizations \
    of ⋯000⋯ cut at even and at odd positions, which are shifts of each other. Not formalized: \
    the exact decision procedure, which would need a test that some disjoint cycle gives \
    factorizations that are not shifts of each other, and the construction of bi-infinite \
    factorizations from a cycle."
