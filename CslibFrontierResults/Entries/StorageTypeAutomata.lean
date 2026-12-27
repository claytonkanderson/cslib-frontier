/-
Copyright (c) 2026 Christian Reitwiessner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Christian Reitwiessner
-/

module
-- upstream: local-only (result registry collection)
import CslibFrontierResults.Registry
import CslibFrontier.Computability.Languages.Code.StorageTypes

/-!
# Collected results: automata with an abstract storage type
-/

register_result "storage-type-automaton-decidability" where
  title := "Abstract storage types: decidable emptiness gives decidable emptiness of \
    L(A) ∩ L₁ × ⋯ × Lₙ for multi-tape automata and decidable dependence of regular languages"
  topic := "formal languages"
  sources := [
    { paper := JurgensenKonstantinidis1997,
      theorem := "Definition 9.1; Theorems 9.3 and 9.4 (any abstract storage type); Table 9.2 \
        (finite state)",
      locator := "Vol. 1, Ch. 8, §9, pp. 578–580" }
  ]
  theorems := [
    Cslib.Language.StorageType.tuples_inter_pi_eq_empty_iff,
    Cslib.Language.StorageType.Automaton.accepts_inter
  ]
  corollaries := [
    Cslib.Language.StorageType.accepts_eq_empty_iff_guessDFA
  ]
  review := .recorded
  scope := "An abstract storage type (Cslib.Language.StorageType, p. 578) has configurations with \
    an initial one, Boolean tests and partial instructions. An automaton with storage type S has a \
    start state, accepting states and a finite multiset of transitions, each reading at most one \
    letter, optionally requiring one test to have a given value and optionally applying one \
    instruction (the chapter describes the moves only informally); it accepts by final state. A \
    𝔗-[n, X]-automaton is an automaton over the letters Fin n × X, and Automaton.tuples is its \
    relation (components may be empty; the source uses nonempty words). Definition 9.1: \
    EmptinessDecider and MembershipDecider, decision procedures for all automata with finitely \
    many states over finite alphabets. Theorem 9.3: decidableTuplesInterPiEqEmpty turns an \
    EmptinessDecider into a decision procedure for tuples A ∩ L(M₁) × ⋯ × L(Mₙ) = ∅ with finite \
    DFAs M_i, by tuples_inter_pi_eq_empty_iff and the product with the DFAs in the finite control \
    (accepts_inter). Theorem 9.4: decidableNotMemOfTuples decides D-independence of the language \
    of a finite DFA for an (n + 1)-dependence system D and an automaton whose relation satisfies \
    the two conditions on ω_D (via notMem_iff_inter_pi_eq_empty). Table 9.2, finite state: \
    finiteState, with emptinessDeciderOfFintype for every storage type with finitely many \
    configurations (reachability, accepts_eq_empty_iff_guessDFA). The chapter cites [62] (not \
    consulted) and gives no proofs; the proofs are original. The membership problem is defined \
    but its equivalence with emptiness (p. 578, cited to [62]) is not proved. Not covered: the \
    storage types pushdown, stack, iterated pushdowns and reversal-bounded counters, the stack \
    rows of Table 9.2, and Example 9.1."
