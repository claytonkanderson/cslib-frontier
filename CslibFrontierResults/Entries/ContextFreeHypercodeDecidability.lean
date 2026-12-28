/-
Copyright (c) 2026 Christian Reitwiessner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Christian Reitwiessner
-/

module
-- upstream: local-only (result registry collection)
import CslibFrontierResults.Registry
import CslibFrontier.Computability.Languages.Code.ContextFreeHypercode

/-!
# Collected results: deciding hypercodes and uniform codes for context-free languages
-/

register_result "context-free-hypercode-uniform-decidability" where
  title := "Decidability of hypercodes and uniform codes for context-free languages"
  topic := "formal languages"
  sources := [
    { paper := JurgensenKonstantinidis1997,
      theorem := "Table 9.1 (row L_h, L_u: decidable always, always finite)",
      locator := "Vol. 1, Ch. 8, §9, p. 576; Theorem 6.2(e) on p. 553" }
  ]
  theorems := [
    Cslib.Language.isHypercode_language_iff,
    Cslib.Language.isUniformCode_language_iff
  ]
  review := .recorded
  scope := "For a Mathlib ContextFreeGrammar g over a finite alphabet with decidable equality on \
    terminals and nonterminals, the computable instances \
    Cslib.Language.decidableIsHypercodeLanguage and \
    Cslib.Language.decidableIsUniformCodeLanguage decide whether g.language is a hypercode \
    (IsHypercode) or a uniform code (IsUniformCode); the ListGrammar versions cover grammars \
    given by lists of rules, in particular the linear grammars of the table's other rows. \
    Together with the regular case (instDecidableIsHypercodeAccepts, \
    decidableExistsForallLengthEqAccepts) this covers the table's 'always' for the language \
    classes it lists (regular, linear, context-free). The procedure is not taken from the \
    source, which gives none: such a language is finite (Theorem 6.2(e), IsHypercode.finite; \
    IsUniformCode.finite), so isHypercode_language_iff and isUniformCode_language_iff reduce \
    the question to finiteness and to the finite set shortLanguage g (pumpingBound g) of words \
    shorter than an explicit pumping length. Finiteness is decided as in the entry \
    context-free-finiteness-decidability. The source assumes an alphabet with |X| > 1 (p. 522); \
    the results here hold for every finite alphabet."
