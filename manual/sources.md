Warning: truncated output (original token count: 535647)
... 1094009 bytes omitted ...

# Primary sources and provenance

<!--
Each entry is its anchor line, its `## key` heading, a blank line and its text.
Write each sentence of the text on a line of its own, so that changes to different sentences touch different lines.
`python3 scripts/sources_format.py --write` puts the file in this format, and `python3 scripts/check_operator_manual.py`, which CI runs, reports lines that are not in it.
The opt-in merge driver `scripts/resolve_sources_conflict.py` merges entries and lines; see CONTRIBUTING.md.
-->

Repository citations are pinned to the reviewed source or dependency revision.
Direct declaration links in the chapter text identify the supporting statement.
The [library bibliography](https://github.com/cslib-community/cslib-frontier/blob/13e6a31951bf1c89a1a6258c44f9444aecbbefd8/references.bib) is linked at the survey revision; inclusion there is not a claim that this review checked every cited paper.
Mathematical attributions reported only from source annotations are identified as such in the chapters.

The private-transcript sources are described in [the extraction methods](history/methods.md); selected excerpts are included in the manual, while their bulk exports remain untracked.
Public GitHub issues, PRs and CI runs are linked from [development history](history/development.md).
Refetching mutable records is not an archive of their historical contents.
Inaccessible sources and unavailable archives are identified below or in the relevant chapter.

<a id="aaronson20"></a>
## aaronson20

Scott Aaronson.
*The Busy Beaver Frontier*.
ACM SIGACT News 51(3), 32–54, 2020. https://doi.org/10.1145/3427361.3427369 ; author's version https://www.scottaaronson.com/papers/bb.pdf . Read in the author's version on 2026-11-08: Proposition 1 (oracle access to any upper bound on the shift function solves the halting problem, hence no such bound is computable; the library proves the unrelativized corollary) and Proposition 2 (the shift function eventually exceeds every computable function).
Both are stated for Turing machines; Section 2 notes that they hold in any universal model of computation.
Section 1 defines `BB_L` for a programming language `L` with bit-string programs (and a variant through Kolmogorov complexity), the closest analogue of the library's code-size version.
Journal pagination was taken from the bibliographic record.

<a id="aaronson2002collision"></a>
## aaronson2002collision

Scott Aaronson.
"Quantum Lower Bound for the Collision Problem."
*Proceedings of the 34th Annual ACM Symposium on Theory of Computing (STOC 2002)*, 635–642, ACM, 2002 (bibliography key `Aaronson2002Collision`). https://doi.org/10.1145/509907.509999 ; preprint arXiv:quant-ph/0111102v1, https://arxiv.org/pdf/quant-ph/0111102.pdf (15 pp., SHA-256 `64c84bbc2b2b1cb8b1f3400265eafc0b92f72ecb32c04f77f8e5dfc748dd266c`).
Checked firsthand against arXiv:quant-ph/0111102v1 on 2026-12-10 UTC (re-checked 2026-12-11): §3 Lemma 1 (p. 4, degree-`2 T` multilinear polynomial in oracle indicators), §4 Lemma 2 (p. 5, bivariate orbit-symmetrized polynomial `q(g, N)`), and §5 Theorem 3 (pp. 7–9, `Q₂(Col_n) = Ω(n^{1/5})`); published STOC pagination was not inspected locally.
Cited by [CollisionLowerBound.lean](../CslibFrontier/Computability/QueryComplexity/Quantum/CollisionLowerBound.lean) for the polynomial method (`Lemma 1`) on `Collision`.

<a id="aaronsonkuperberg2007"></a>
## aaronsonkuperberg2007

Scott Aaronson and Greg Kuperberg.
"Quantum Versus Classical Proofs and Advice."
*Theory of Computing* 3(7), 129–157, 2007. https://doi.org/10.4086/toc.2007.v003a007 ; arXiv:quant-ph/0604056 (bibliography key `AaronsonKuperberg2007`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem numbers are attributed here.
Cited in [QMA/RealifiedTrace.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/RealifiedTrace.lean), [QMA/A0PPContainment.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/A0PPContainment.lean), [QMA/Collapse.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/Collapse.lean), [QMA/Separation.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/Separation.lean), and [QMA/AaronsonKuperberg.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/AaronsonKuperberg.lean) for the quantum-oracle `QMA` vs `QCMA` separation and collapse barrier.

<a id="aaronsonshi2004"></a>
## aaronsonshi2004

Scott Aaronson and Yaoyun Shi.
"Quantum Lower Bounds for the Collision and the Element Distinctness Problems."
*Journal of the ACM* 51(4), 595–605, 2004 (bibliography key `AaronsonShi2004`). https://doi.org/10.1145/1008731.1008735 . The merged published JACM PDF is paywalled and was not inspected locally in this pass, so no JACM theorem or page locators are attributed here (the pre-merge solo preprints arXiv:quant-ph/0111102v1 and Yaoyun Shi's arXiv:quant-ph/0112086v1, SHA-256 `fbeb54e968b2d752c81cdeb8090b5df4b8dc92542f2fe113be0d082b2a6c9701`, Theorem 1.1 p. 2, were inspected separately).
Cited by [CollisionLowerBound.lean](../CslibFrontier/Computability/QueryComplexity/Quantum/CollisionLowerBound.lean) alongside [Kutin](#kutin2005) (which removes the large-range restriction and matches the module's range-`n` `Fin n → Fin n` model).

<a id="aaronsonwigderson2009"></a>
## aaronsonwigderson2009

Scott Aaronson and Avi Wigderson.
"Algebrization: A New Barrier in Complexity Theory."
*ACM Transactions on Computation Theory* 1(1), 2:1–2:54, 2009. https://doi.org/10.1145/1490270.1490272 (bibliography key `AaronsonWigderson2009`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal section or theorem numbers are attributed here.
Cited in [MerlinArthur.lean](../CslibFrontier/Computability/Communication/MerlinArthur.lean) for the `O(√n log n)` one-sided-error Merlin–Arthur communication protocols for Disjointness and Inner Product.

<a id="abboudcensorhillelkhourypaz21"></a>
## abboudcensorhillelkhourypaz21

Amir Abboud, Keren Censor-Hillel, Seri Khoury and Ami Paz.
"Smaller Cuts, Higher Lower Bounds."
*ACM Transactions on Algorithms* 17(4), article 30, 30:1–30:40, 2021. https://doi.org/10.1145/3469834 ; preprint arXiv:1901.01630.
Checked against the publisher's PDF on 2026-11-13: Definition 4 (families of streaming lower bound graphs, p. 30:32) and Theorem 14 (p. 30:33: an `R`-pass streaming algorithm with `M` bits of memory for such a family gives `RM = Ω(CC(f))`, deterministic and randomized).
The protocol in the proof of Theorem 14 sends at most `(2R − 1)M` bits (`M` from Alice in each pass and from Bob in every pass but the last); the proof incorrectly writes this total as `R(2M − 1)`, which does not affect the asymptotic statement.
The library counts the same protocol exactly, `(2p − 1)b` bits of memory states, plus one bit so that the output is determined by the transcript (in the source, only Bob learns the answer). arXiv:1901.01630v2 numbers these Definition 3 and Theorem 15.

<a id="abrahamdolevgonenhalpern2006"></a>
## abrahamdolevgonenhalpern2006

Ittai Abraham, Danny Dolev, Rica Gonen and Joseph Y. Halpern.
"Distributed Computing Meets Game Theory: Robust Mechanisms for Rational Secret Sharing and Multiparty Computation."
*Proceedings of the Twenty-Fifth Annual ACM Symposium on Principles of Distributed Computing (PODC 2006)*, 53–62, 2006. https://doi.org/10.1145/1146381.1146393 . An outside-fleet primary-source check on 2026-12-17 inspected Definition 1 (p. 3) in the author-hosted PDF (https://www.cs.cornell.edu/home/halpern/papers/podc06.pdf#page=3); the rest of the paper was not inspected locally and no other theorem locators are attributed here.
Cited in [SecretSharing.lean](../CslibFrontier/GameTheory/RationalCrypto/SecretSharing.lean) and [Payoff.lean](../CslibFrontier/GameTheory/Strategic/Payoff.lean) alongside [dodisrabin2007](#dodisrabin2007) for `k`-resilient equilibria (`(t - 1)`-resilience in rational secret sharing via randomized geometric termination), and cited only for motivation/comparison in [Basic.lean](../CslibFrontier/GameTheory/Bayesian/Basic.lean) and [Mediated.lean](../CslibFrontier/GameTheory/Bayesian/Mediated.lean) (which formalize the weaker strict-all-gain quantifier `¬ ∀ i ∈ C, honest i < dev i`; the 2026-12-17 outside-fleet primary-source check confirmed Definition 1 here uses the stronger per-member quantifier `∀ i ∈ C, dev i ≤ honest i`, which remains distinct and open for the mediated CE separation under [#7789](https://github.com/cslib-community/cslib-frontier/issues/7789)).

<a id="abukhzam2007"></a>
## abukhzam2007

Faisal N. Abu-Khzam, Michael R. Fellows, Michael A. Langston and W. Henry Suters.
"Crown Structures for Vertex Cover Kernelization."
*Theory of Computing Systems* 41(3), 411–430, 2007. https://doi.org/10.1007/s00224-007-1328-0 . Bibliographic data and the abstract (crown structures; a crown-based kernelization compared with the LP-based one) were checked against secondary search summaries on 2026-11-08 UTC.
The full text was not inspected, and the crown definition used in [Crown](../CslibFrontier/Foundations/Combinatorics/SimpleGraph/Crown.lean) is not attributed to a numbered statement there.
Chor, Fellows and Juedes, "Linear Kernels in Linear Time, or How to Save k Colors in O(n²) Steps", WG 2004, LNCS 3353, 257–269, https://doi.org/10.1007/978-3-540-30559-0_22, is cited in the module docstring on the same basis.

<a id="acek17"></a>
## acek17

Daniel Apon, Chongwon Cho, Karim Eldefrawy and Jonathan Katz.
"Efficient, Reusable Fuzzy Extractors from LWE."
*Cyber Security Cryptography and Machine Learning (CSCML 2017)*, LNCS 10332, 1–18, Springer, 2017. https://doi.org/10.1007/978-3-319-60080-2_1 ; IACR Cryptology ePrint Archive Report 2017/755, https://eprint.iacr.org/2017/755 . Checked against the ePrint 2017/755 PDF on 2026-11-14: Definitions 2 and 3 (weak and strong reusability, Section 2.2, p. 6; the public-parameters model is described in Section 2.1, p. 4), the common-matrix FMR construction, Theorem 1 and the 1-query strong-reusability attack (Section 3.3, pp. 9–10), and the encryption-based strongly reusable fuzzy extractor from LWE without random oracles (Section 5, pp. 11–12).
Checked again on 2026-11-15 (SHA-256 `18ebc576b367e3896c77293ca11909a12477b84c770d1490ae3df8db5b8b9d02`): Definition 4 (decisional LWE `LWE_{n,m,q,χ}` for an integer `q ≥ 2`, Section 2.3, p. 7) and the Section 5 security sketch (assumptions (1) and (2), the `LWE_{n,(t+2)m,q,χ}` claim for adversaries making at most `t` oracle calls, and the simulation, p. 12).

<a id="acemogluozdaglar2007jsac"></a>
## acemogluozdaglar2007jsac

Daron Acemoglu and Asuman Ozdaglar.
"Competition in Parallel-Serial Networks."
*IEEE Journal on Selected Areas in Communications* 25(6), 1180–1192, 2007 (bibliography key `AcemogluOzdaglar2007JSAC`). https://doi.org/10.1109/JSAC.2007.070812 . Checked firsthand on 2026-11-24 UTC against the typeset IEEE JSAC PDF (13 pages, printed pp. 1180–1192, SHA-256 `40f977832ef5523fd110fa19f7a26066b29d2e7943deacdda3d6cbc61ee8addd`): Section II (pp. 1181–1182: Assumption 1 smooth convex latencies with `l_j(0) = 0`, Eq. (1) priced Wardrop equilibrium on parallel-serial topologies, Proposition 1 Beckmann potential existence, and Definition 2 social optimum), Section III (p. 1183: Definition 3 pure-strategy oligopoly equilibrium), Section IV-A (pp. 1183–1184: Eq. (8) social surplus efficiency metric and Example 2 showing pure-strategy OE coordination failure can yield arbitrarily low efficiency), Section IV-B (pp. 1184–1185: Definition 5 Harsanyi strict OE, Lemma 1 interior positivity of strict OE prices and flows when some path has positive revenue, and Proposition 6(a) serial markup lower bound `p_j^{OE} ≥ x_i^{OE} ∑_{k ∈ N_i} l_k'(x_i^{OE})`), Section IV-C–D (p. 1185: Example 3 showing partial-demand strict OE can have efficiency `4 n / (n + 1)^2 → 0`, Definition 6 full-demand strict / strong OE, and Example 4 two-path tightness family approaching `1 / 2`), and Section IV-E (p. 1189: Theorem 2 tight `1 / 2` efficiency lower bound for full-demand strict OE).
Cited by [ParallelSerial.lean](../CslibFrontier/GameTheory/Congestion/Pricing/ParallelSerial.lean).

<a id="acemogluozdaglar2007mor"></a>
## acemogluozdaglar2007mor

Daron Acemoglu and Asuman Ozdaglar.
"Competition and Efficiency in Congested Markets."
*Mathematics of Operations Research* 32(1), 1–31, 2007 (bibliography key `AcemogluOzdaglar2007MOR`). https://doi.org/10.1287/moor.1060.0231 . Checked firsthand on 2026-11-24 UTC against the typeset INFORMS journal PDF (31 pages, printed pp. 1–31, SHA-256 `f3bf52dea8bd05f55cb39571c9dc71163ccbf52a7ccd2dbb4cfc644537ccd425`): Section 2 (pp. 4–7: Eq. (2) priced Wardrop equilibrium, Assumption 2.1 smooth convex latencies on `[0, ∞)` with `l_i(0) = 0`, Proposition 2.2 Beckmann potential existence, Definition 2.2 social optimum, and Eq. (7) KKT social-optimality conditions), Section 3 (pp. 7–8: Definition 3.1 monopoly equilibrium, Proposition 3.2 equivalence between monopoly equilibrium flows and social optima with `p_i = R - l_i(x_i)` on active links and zero consumer surplus), Section 4 (pp. 8–12: Definition 4.1 multi-link-provider pure-strategy oligopoly equilibrium, Assumption 4.1 singleton ownership of active zero-latency links, Lemma 4.2 interior positivity of provider profits and link revenues/flows, Example 4.2 three-link two-provider counterexample when Assumption 4.1 is omitted, Proposition 4.4 and Corollary 4.1 provider markup inequalities `x_i l_i'(x_i) ≤ p_i` and `p_i ≤ x_i l_i'(x_i) + x_i / ∑_{q: owner(q) ≠ s} (l_q'(x_q))⁻¹`), and Section 5 (pp. 13–20: Lemmas 5.1–5.2 marginal-cost equalization for same-owner links, Example 5.2 exact `5 / 6` witness on `I ≥ 2` links, and Theorem 5.2 tight `5 / 6` oligopoly efficiency bound).
Note that in the real-valued uncapacitated `[0, ∞)` specialization formalized here (`b_{C_i} = ∞`), every link flow is interior above `x_i`, so capacity-boundary multipliers vanish.
Cited by [PricedWardrop.lean](../CslibFrontier/GameTheory/Congestion/Pricing/PricedWardrop.lean) and [Oligopoly.lean](../CslibFrontier/GameTheory/Congestion/Pricing/Oligopoly.lean).

<a id="achlioptas03"></a>
## achlioptas03

Dimitris Achlioptas.
“Database-Friendly Random Projections: Johnson–Lindenstrauss with Binary Coins.”
*Journal of Computer and System Sciences* 66(4), 671–687, 2003. https://doi.org/10.1016/S0022-0000(03)00025-4 . Author-hosted copy of the typeset journal version: https://cgi.di.uoa.gr/~optas/papers/jl.pdf . Checked against that copy on 2026-11-07 UTC: Theorem 1.1 on p. 673 (squared distances within `1 ± ε` with probability at least `1 - n^(-β)` for `k ≥ k₀ = (4 + 2β) log n / (ε²/2 - ε³/3)`, stated for all `ε, β > 0`; the `±1` distribution is (1)).
Also checked: Lemma 4.1 on p. 679 (Gaussian entries), Lemma 5.1 on p. 679 (the per-vector tails), and Lemma 5.2 on p. 680, eqs. (6)–(7) (the bounds on `𝔼 exp (h Q²)` and `𝔼 Q⁴`).

<a id="acor22"></a>
## acor22

Divesh Aggarwal, Eldon Chung, Maciej Obremski, João Ribeiro.
"On Secret Sharing, Randomness, and Random-less Reductions for Secret Sharing."
*Theory of Cryptography (TCC 2022), Part I*, LNCS 13747, 327–354, Springer, 2022. https://doi.org/10.1007/978-3-031-22318-1_12 ; ePrint https://eprint.iacr.org/2021/802 . Bibliographic metadata taken from `references.bib`.
The direct ePrint copy was not inspected (gated behind an automated challenge), so ACOR22 attributions are unverified directly; the formalized threshold design results (`ThresholdDesign`, `(t', n') → (2, 2)` composition, `(2, 3, 2, 2)` and `(r, r, 2, 2)` impossibility for `r ≥ 3`) were checked against [aggarwal26](#aggarwal26), Section 5.

<a id="adida2008"></a>
## adida2008

Ben Adida.
"Helios: Web-based Open-Audit Voting."
*Proceedings of the 17th USENIX Security Symposium (USENIX Security 2008)*, 335–348, USENIX Association, 2008 (bibliography key `Adida2008`). https://www.usenix.org/conference/17th-usenix-security-symposium/helios-web-based-open-audit-voting . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal section or theorem locators are attributed here.
Cited in [VerifiableVoting.lean](../CslibFrontier/Crypto/Protocols/Voting/VerifiableVoting.lean) for Helios-style homomorphic ElGamal tallying, ballot-validity verification, and receipt-freeness boundaries.

<a id="adya1999"></a>
## adya1999

Atul Adya.
*Weak Consistency: A Generalized Theory and Optimistic Implementations for Distributed Transactions*.
PhD thesis, Massachusetts Institute of Technology, 1999 (MIT/LCS/TR-786; bibliography key `Adya1999`).
Bibliographic metadata only (`references.bib`); the primary text was not inspected locally and no internal section or theorem locators are attributed here.
Cited at paper level by [Transactions/History.lean](../CslibFrontier/Computability/Distributed/Transactions/History.lean), [Transactions/AdyaDSG.lean](../CslibFrontier/Computability/Distributed/Transactions/AdyaDSG.lean), and [Transactions/Anomalies.lean](../CslibFrontier/Computability/Distributed/Transactions/Anomalies.lean).

<a id="adyaliskovoneil2000"></a>
## adyaliskovoneil2000

Atul Adya, Barbara Liskov and Patrick O'Neil.
"Generalized Isolation Level Definitions."
*Proceedings of the 16th International Conference on Data Engineering (ICDE 2000)*, 67–78, IEEE Computer Society, 2000 (bibliography key `AdyaLiskovONeil2000`). https://doi.org/10.1109/ICDE.2000.839388 . Bibliographic metadata only (`references.bib`); the primary text was not inspected locally and no internal section or theorem locators are attributed here.
Cited at paper level by [Transactions/History.lean](../CslibFrontier/Computability/Distributed/Transactions/History.lean) and [Transactions/AdyaDSG.lean](../CslibFrontier/Computability/Distributed/Transactions/AdyaDSG.lean).

<a id="afekattiyadolevgafnimerrittshavit1993"></a>
## afekattiyadolevgafnimerrittshavit1993

Yehuda Afek, Hagit Attiya, Danny Dolev, Eli Gafni, Michael Merritt and Nir Shavit.
"Atomic Snapshots of Shared Memory."
*Journal of the ACM* 40(4), 873–890, 1993. https://doi.org/10.1145/153724.153741 ; author-hosted copy https://people.csail.mit.edu/shanir/publications/AADGMS.pdf . Inspected the 21-page author-hosted PDF (SHA-256 `bdeef5d024d12b97bc148efcb999234e04785b9e57de90e1df04ded6c1078459`; journal pagination taken from the bibliographic record) on 2026-11-22 UTC: Section 2.1 (pp. 4–5, Figure 1 on p. 4 and Definition 1 on p. 5 for the canonical single-writer atomic snapshot specification) and Section 3 with Section 3.1 (pp. 7–10, Figure 3 on p. 8 for the unbounded sequence-numbered single-writer `scan`/`update` algorithm with embedded scan and twice-moved view borrowing, Lemmas 3.1 and 3.2 on p. 9, and Lemmas 3.3 and 3.4 and Theorem 1 on p. 10).
Cited by [SetAgreement/AtomicSnapshot.lean](../CslibFrontier/Computability/Distributed/SetAgreement/AtomicSnapshot.lean), which models each single-register read of `collect` as an individual atomic transition along `ScanOrder P`, fuses `scan_i`'s final local decision (`finishScan`) with `.doneScan` and `update_i`'s atomic register write (`readyToWrite`) with `.doneUpdate` (whereas Figure 1 separates internal `Scan_i`/`Update_i(d)` from external `ScanReturn_i`/`UpdateReturn_i`), and proves Herlihy–Wing linearizability (`unbounded_snapshotLinearizable_of_reachable`) and `O(n²)` wait-free step and shared-register operation bounds as an unbounded-register step toward [#7504](https://github.com/cslib-community/cslib-frontier/issues/7504); Section 4 (bounded single-writer registers, pp. 10–13) and Section 5 (bounded multi-writer registers, pp. 13–16) remain open in [#7504](https://github.com/cslib-community/cslib-frontier/issues/7504).

<a id="afk2022"></a>
## afk2022

Thomas Attema, Serge Fehr, and Michael Klooß.
"Fiat–Shamir Transformation of Multi-Round Interactive Proofs."
*Theory of Cryptography (TCC 2022, Part I)*, LNCS 13747, 113-142, Springer, 2022 (bibliography key `AFK2022`; https://doi.org/10.1007/978-3-031-22318-1_5 ); open-access extended version "Fiat-Shamir Transformation of Multi-Round Interactive Proofs (Extended Version)" in *Journal of Cryptology* 36, article 36, 2023 (45 pages; printed page equals PDF page; https://doi.org/10.1007/s00145-023-09478-y ; CWI repository PDF https://ir.cwi.nl/pub/33324/33324.pdf ).
Checked firsthand on 2026-12-24 UTC against the 45-page open-access *Journal of Cryptology* 36:36 PDF `33324.pdf` (SHA-256 `928ed4f60c600ed7e42292263f4bc51d6aa93ea5fe145505ef7fd4176c2e5c5e`): Section 2.1 (pp. 7-8: Definition 1 on p. 7 and Definition 3 on p. 8 for `(2μ + 1)`-move public-coin interactive proofs), Section 2.2 (pp. 8-10: Definition 6 on p. 8, Figure 1 and Definition 7 on p. 9, and knowledge-error Equations (1)-(2) on pp. 9-10 for `(k_1, ..., k_μ)`-special soundness), Section 2.3 (pp. 10-11: Definitions 8-9 for `Q`-query non-interactive random-oracle proofs), Section 2.7 (pp. 15-16: Lemma 1 on p. 15 for the negative hypergeometric distribution), Section 3 (pp. 16-21: Figure 2 on p. 17, Lemma 2 abstract without-replacement sampling game on pp. 17-19, and Lemma 3 `P <= Q + 1` bound on pp. 20-21), Section 4 (pp. 21-23: `(Q + 1)`-query verifier-check wrapper `A` on p. 21, Figure 3 on p. 22, Lemma 4 single-round ROM extractor bounds on pp. 22-23, and Theorem 1 on p. 23), Section 5 (pp. 23-29: Lemma 5 on pp. 24-28), Section 6.1 (pp. 29-34: Figure 4 recursive sub-extractors `E_1, ..., E_μ` on p. 30, Proposition 1 on pp. 31-32, Proposition 2 expected-query bound `K_m + Q * (K_m - 1)` giving `K = prod k_i` at `Q = 0` on pp. 32-34, and Theorem 2 on p. 34), and Section 6.2 (pp. 34-35: Theorem 3 for varying per-round challenge sets).
Verified locators are recorded in [Defs.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/Defs.lean), [Extractor.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/Extractor.lean), [ExpectedRuns.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/ExpectedRuns.lean), [Probability.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/Probability.lean), [RomExtractDefs.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/RomExtractDefs.lean), [RomExtract.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/RomExtract.lean), [RomLazyWrapper.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/RomLazyWrapper.lean), [CoordFork.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/CoordFork.lean) and [BindFork.lean](../CslibFrontier/Crypto/Protocols/TreeSpecialSound/BindFork.lean) (original explicit-constant constructions motivated by Sections 2.7 and 3), and [FiatShamir/MultiRound/Core.lean](../CslibFrontier/Crypto/Protocols/FiatShamir/MultiRound/Core.lean).
TCC 2022 citation locators in [Labrador/FinalBase.lean](../CslibFrontier/Crypto/Protocols/Labrador/FinalBase.lean) remain pending follow-up.

<a id="aggarwal26"></a>
## aggarwal26

Divesh Aggarwal.
*Secret Sharing Despite Non-Extractable Randomness*. arXiv:2610.20173v2, 2026. https://arxiv.org/abs/2610.20173v2 . LaTeX source (`secret_sharing.tex`, version v2) checked on 2026-11-10 UTC: Definition 2.1 (threshold finite-key correctness and `δ`-statistical privacy relative to a source class `sources`; generalized in the library to general `AccessStructure` and arbitrary `Key`) and Section 5 ("Relation to the reductions of ACOR22", covering threshold distribution designs, the `(t', n') → (2, 2)` composition, and non-existence of `(2, 3, 2, 2)` and `(r, r, 2, 2)` designs with `r ≥ 3`, generalized in the library to `DistributionDesign`, `ThresholdDesignOn`, and `no_thresholdDesign_two_two` for `2 ≤ t ≤ n`, `3 ≤ n`).

<a id="aggarwalklawemoranshorwilber1987"></a>
## aggarwalklawemoranshorwilber1987

Alok Aggarwal, Maria M. Klawe, Shlomo Moran, Peter Shor and Robert Wilber.
"Geometric Applications of a Matrix-Searching Algorithm."
*Algorithmica* 2, 195–208, 1987. https://doi.org/10.1007/BF01840359 . Key `AggarwalKlaweMoranShorWilber1987`.
Cited by [Matrix/SMAWK.lean](../CslibFrontier/Algorithms/Lean/Matrix/SMAWK.lean) for the SMAWK row-minima algorithm on totally monotone matrices and its linear comparison-query bound (`O(m + n)` comparisons in `FreeM (LEQuery (ℕ × ℕ))`; no Word-RAM running-time claim).
The published article text was not inspected directly, so primary-source locators remain unverified.

<a id="aggarwallinguyenstephensdavidowitz2019"></a>
## aggarwallinguyenstephensdavidowitz2019

Divesh Aggarwal, Jianwei Li, Phong Q. Nguyen and Noah Stephens-Davidowitz.
"Slide Reduction, Revisited—Filling the Gaps in SVP Approximation."
Preprint arXiv:1908.03724v1 [cs.DS], 2019, https://arxiv.org/abs/1908.03724v1 (bibliography key `AggarwalLiNguyenStephensDavidowitz2019`).
Locally inspected against the arXiv:1908.03724v1 PDF (18 pages, SHA-256 `c637a28814e31d7ee3f8ec7d088dde7dd9ff54e3991b4dbbf14cb80c78bbe3dd`): section 1 (pages 1–2, Hermite's constant), sections 2.1–2.3 (pages 7–8, dual lattices, reversed dual basis `B^{-s}`, projected blocks, local `(H)SVP`/`D(H)SVP`/`twin` reduction, Fact 2.1 Equations (3)–(4), and determinant potential termination), Lemma 2.2 (page 9), section 3 Definition 3.1 and Theorem 3.2 (pages 11–12), section 4 Definition 4.1, Mordell's inequality (Mordell 1944), and Theorem 4.2 Equations (5)–(6) (page 14), section 4.1 Algorithm 3 and Theorem 4.3 (page 15, norm-comparison swap criterion), and Appendix A Theorem A.1 Equations (7)–(9) (page 18).
[HermiteConstant.lean](../CslibFrontier/Foundations/Analysis/Lattice/HermiteConstant.lean), [SlideReductionBlocks.lean](../CslibFrontier/Algorithms/LatticeReduction/SlideReductionBlocks.lean), [SlideReductionLift.lean](../CslibFrontier/Algorithms/LatticeReduction/SlideReductionLift.lean), and [SlideReduction.lean](../CslibFrontier/Algorithms/LatticeReduction/SlideReduction.lean) formalize Hermite's constant (`hermiteConstant`), Fact 2.1, Lemma 2.2, Gama–Nguyen Theorem 1 / Appendix A Equations (7)–(9) (`IsSlideReduced.isHSVPReduced`, `IsSlideReduced.isSVPReduced`), Theorems 3.2 and 4.2 (`IsSmallSlideReduced.minimum_projBlock_le`, `IsGenSlideReduced.isHSVPReduced`, conditional `IsGenSlideReduced.isSVPReduced_of_lt`), the noncomputable real-space `BlockSVPOracle` slide-reduction algorithm (`slideReduce`), polynomial dual-swap and integral-Gram round bounds (`slideSwapCount_le`, `slideReduce_isSlideReduced_of_integral`, outer round count only), arbitrary-lattice termination (`slideReduce_exists_isSlideReduced`), exact rank-`k` oracle existence (`exactBlockSVPOracle`), and Mordell's inequality (`mordell_inequality`).
The `1/3`-LLL dual-block bit-size clause in DSVP (§2.3, page 8 — omitted from `IsDualSVPReduced`, `IsSlideReduced`, and `slideReduce_isSlideReduced_of_integral`), DBKZ Algorithm 1/Theorem 2.3 (pages 9–10), sublinear round count Theorem 3.3 (page 12), explicit bit-size/Word-RAM runtime bounds, and the full Algorithm 3 DBKZ-head schedule for non-divisible ranks (Theorem 4.3, page 15) remain out of scope.

<a id="aggarwalvitter1988"></a>
## aggarwalvitter1988

Alok Aggarwal and Jeffrey Scott Vitter.
"The Input/Output Complexity of Sorting and Related Problems."
*Communications of the ACM* 31(9), 1116-1127, September 1988. https://doi.org/10.1145/48529.48535 (bibliography key `AggarwalVitter1988`).
Checked firsthand against the open-access preliminary report INRIA Rapports de Recherche No. 725 (September 1987, https://inria.hal.science/inria-00075827v1/document , SHA-256 `8bc5ba54e5bc7f82e8ea4fd634f88d3fc9adbee78ae7eae8b6a20e4efb4d3058`), Section 1 (p. 3: parameters `N, M, B, P` with `1 <= B <= M < N` and `1 <= P <= floor(M / B)` for contiguous `B`-record disk transfers) and Section 2 (p. 4: internal memory `x[1..M]` and secondary storage `x[M+1..]`).
The published *Communications of the ACM* PDF (pp. 1116-1127) is paywalled and was not inspected directly in this pass.
[ExternalMemory/Defs.lean](../CslibFrontier/Computability/ExternalMemory/Defs.lean), [ExternalMemory/WordRAM.lean](../CslibFrontier/Computability/ExternalMemory/WordRAM.lean), [ExternalMemory/Scan.lean](../CslibFrontier/Computability/ExternalMemory/Scan.lean), [ExternalMemory/Oracle.lean](../CslibFrontier/Computability/ExternalMemory/Oracle.lean), [ExternalMemory/BTree.lean](../CslibFrontier/Computability/ExternalMemory/BTree.lean), and [ExternalMemory/BPlusTree.lean](../CslibFrontier/Computability/ExternalMemory/BPlusTree.lean) specialize the two-level hierarchy to single-block (`P = 1`) fixed-block (`addr / B`) demand-paging miss counts without dirty eviction write-back charges, unaligned `B`-record transfers, or explicit-DAM internal-memory record repacking; external sorting upper and lower bounds remain open.

<a id="aharonov2003"></a>
## aharonov2003

Dorit Aharonov.
"A Simple Proof that Toffoli and Hadamard are Quantum Universal."
Preprint arXiv:quant-ph/0301040, 2003 (bibliography key `Aharonov2003`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem numbers are attributed here.
Cited in [QMA/RealifiedTrace.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/RealifiedTrace.lean), [QMA/A0PPContainment.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/A0PPContainment.lean), and [QMA/Collapse.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/Collapse.lean) for realified quantum circuit simulation.

<a id="aharonovaradlandauvazirani2009"></a>
## aharonovaradlandauvazirani2009

Dorit Aharonov, Itai Arad, Zeph Landau and Umesh Vazirani.
"The Detectability Lemma and Quantum Gap Amplification."
*Proceedings of the 41st Annual ACM Symposium on Theory of Computing (STOC 2009)*, 417–426, 2009 (bibliography key `AharonovAradLandauVazirani2009`). https://doi.org/10.1145/1536414.1536472 ; preprint arXiv:0811.3412.
Bibliographic metadata and main results were checked against arXiv/publisher records on 2026-12-07 UTC; the full published PDF was not inspected locally in this pass.
Cited by [DetectabilityLemma.lean](../CslibFrontier/Foundations/Quantum/DetectabilityLemma.lean) for the detectability lemma operator and gap-amplification framework.

<a id="ahlswedecsiszar07"></a>
## ahlswedecsiszar07

Rudolf Ahlswede and Imre Csiszár.
"On Oblivious Transfer Capacity."
ISIT 2007, Nice, France, pp. 2061–2064, https://doi.org/10.1109/ISIT.2007.4557524, https://www.math.uni-bielefeld.de/ahlswede/homepage/public/242.pdf.
Checked on 2026-11-11 against the open-access technical report `242.pdf`: §3 Theorem 1 (PDF p. 6) and §4 Eq. (14) (PDF p. 8).
Used for the asymptotic single-choice-bit string-OT bound (which the Lean formalization adapts to finite exact batch-bit OT with independent choices).

<a id="ahlswedecsiszar93"></a>
## ahlswedecsiszar93

Rudolf Ahlswede and Imre Csiszár.
"Common Randomness in Information Theory and Cryptography.
Part I: Secret Sharing."
*IEEE Transactions on Information Theory* 39(4), 1121–1132, 1993. https://doi.org/10.1109/18.243431 . Bibliographic metadata checked via secondary search summaries on 2026-11-11.

<a id="ahocorasick75"></a>
## ahocorasick75

Alfred V. Aho, Margaret J. Corasick.
"Efficient String Matching: An Aid to Bibliographic Search."
*Communications of the ACM* 18(6), 333–340, 1975. https://doi.org/10.1145/360825.360855 . Scanned copy in D. J. Bernstein's bibliography archive, https://cr.yp.to/bib/1975/aho.pdf , checked 2026-11-08 for Algorithms 1 and 3, Lemmas 1–3, Theorems 1, 2 and 4, and Figures 1 and 2.

<a id="ahu2019"></a>
## ahu2019

Andris Ambainis, Mike Hamburg, and Dominique Unruh.
"Quantum Security Proofs Using Semi-classical Oracles."
*Advances in Cryptology — CRYPTO 2019, Part II*, LNCS 11693, 269–295, Springer, 2019 (bibliography key `AHU2019`). https://doi.org/10.1007/978-3-030-26951-7_10 ; IACR Cryptology ePrint Archive, Paper 2018/904, https://eprint.iacr.org/2018/904 . Bibliographic metadata only (`references.bib`); the raw PDF of ePrint 2018/904 / LNCS 11693 was not inspected locally and no internal theorem numbers or page locators are attributed here.
Cited in [QuantumOracle.lean](../CslibFrontier/Crypto/Quantum/QROM/QuantumOracle.lean), [O2HCore.lean](../CslibFrontier/Crypto/Quantum/QROM/O2HCore.lean), and [O2H.lean](../CslibFrontier/Crypto/Quantum/QROM/O2H.lean) for the standard and semi-classical One-Way to Hiding (O2H) lemmas in the sequential unitary oracle model.

<a id="aik11"></a>
## aik11

Benny Applebaum, Yuval Ishai, Eyal Kushilevitz.
"How to Garble Arithmetic Circuits."
*52nd Annual IEEE Symposium on Foundations of Computer Science (FOCS 2011)*, 120–129, 2011. https://doi.org/10.1109/FOCS.2011.40 . Checked on 2026-11-10 against the author-hosted copy of the FOCS version, https://bennyapplebaum.sites.tau.ac.il/_files/ugd/f706bf_ccb157901f504e32a79d89a666f56de3.pdf , which has no printed page numbers: Definition 4.2 (affinization gadget), Definition 4.5 (perfect privacy of a gadget) and Section 5, Fact 5.1.
Cited for the framework of affine key encodings over a ring (with per-wire keys) and for the notion of an affinization gadget; the four-value multiplication gadget formalized here is an explicit instance derived in the Lean source, not the general compiler of the paper.

<a id="aisenbergbonetbuss2020"></a>
## aisenbergbonetbuss2020

James Aisenberg, Maria Luisa Bonet and Sam Buss.
"2-D Tucker is PPA complete."
*Journal of Computer and System Sciences* 108, 92–103, 2020 (bibliography key `AisenbergBonetBuss2020`). https://doi.org/10.1016/j.jcss.2019.09.002 . Bibliographic metadata checked via secondary search records on 2026-12-07 UTC; the full journal text was not inspected locally in this pass, so no internal theorem or section locators are attributed here.
Cited in [OctahedralTucker.lean](../CslibFrontier/Computability/Complexity/Classes/TFNP/Subclasses/OctahedralTucker.lean) alongside [FreundTodd1981], [Matousek2004] and [Papadimitriou1994PPAD] for placing Tucker search problems in `PPA`.

<a id="ajtai1999"></a>
## ajtai1999

Miklós Ajtai.
"A Non-linear Time Lower Bound for Boolean Branching Programs."
*Proceedings of the 40th Annual Symposium on Foundations of Computer Science (FOCS '99)*, 60–70, IEEE Computer Society, 1999 (bibliography key `Ajtai1999`; journal version in *Theory of Computing* 1, Article 8, 149–176, 2005). https://doi.org/10.1109/SFFCS.1999.814578 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem or section locators are claimed.
Cited in [TimeSpace.lean](../CslibFrontier/Computability/BranchingProgram/TimeSpace.lean) for unconditional time–space lower bounds for general deterministic branching programs.

<a id="ajtaichvatalnewbornszemeredi1982"></a>
## ajtaichvatalnewbornszemeredi1982

Miklós Ajtai, Vašek Chvátal, Monroe M. Newborn and Endre Szemerédi.
"Crossing-free subgraphs."
*Annals of Discrete Mathematics* 12, 9–12, 1982.
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [SzemerediTrotter.lean](../CslibFrontier/Foundations/Combinatorics/Incidence/SzemerediTrotter.lean) for the crossing number inequality.

<a id="akerlof70"></a>
## akerlof70

George A. Akerlof.
"The Market for 'Lemons': Quality Uncertainty and the Market Mechanism."
*The Quarterly Journal of Economics* 84(3), 488–500, 1970. https://doi.org/10.2307/1879431 . Bibliographic metadata comes from the Chapter 25 bibliography of [andersonmoorenagarajaozment07](#andersonmoorenagarajaozment07) (printed p. 648); the journal PDF was not directly inspected.
Cited by [Security/AdverseSelection.lean](../CslibFrontier/GameTheory/Security/AdverseSelection.lean) for the adverse-selection lemons-market unraveling model, whose 50-good / 50-lemon exposition was checked firsthand in [andersonmoorenagarajaozment07](#andersonmoorenagarajaozment07), §25.3.2, p. 638.

<a id="akhavanmahdavipatelseoyeo2026epochpir"></a>
## akhavanmahdavipatelseoyeo2026epochpir

Rasoul Akhavan Mahdavi, Sarvar Patel, Joon Young Seo, and Kevin Yeo.
"EpochPIR: Low Amortized Communication PIR at Near-Optimal Throughput."
Cryptology ePrint Archive, Paper 2026/3025, 2026 (bibliography key `AkhavanMahdaviPatelSeoYeo2026EpochPIR`), https://eprint.iacr.org/2026/3025.
Bibliographic metadata only; the primary PDF was not locally inspected for internal theorem, lemma, or section locators.
Cited as a background reference by [EpochPIR.lean](../CslibFrontier/Crypto/Protocols/PIR/Computational/EpochPIR.lean), [EpochPIR/Hints.lean](../CslibFrontier/Crypto/Protocols/PIR/Computational/EpochPIR/Hints.lean), [EpochPIR/Core.lean](../CslibFrontier/Crypto/Protocols/PIR/Computational/EpochPIR/Core.lean), and [EpochPIR/Security.lean](../CslibFrontier/Crypto/Protocols/PIR/Computational/EpochPIR/Security.lean) without primary-source theorem registration.

<a id="akhtarivaaler2022"></a>
## akhtarivaaler2022

Shabnam Akhtari and Jeffrey D. Vaaler.
"Lower Bounds for Regulators of Number Fields in Terms of Their Discriminants."
Preprint `arXiv:2112.15268v2`, 2022 (bibliography key `AkhtariVaaler2022`), https://arxiv.org/abs/2112.15268v2.
Checked firsthand on 2026-12-20 UTC against the rendered 20-page arXiv preprint (`arXiv:2112.15268v2`; Sections 1–7, Acknowledgements, and References on pp. 19–20, with no appendix).
Section 1 defines `ρ(k)` in eq. `(1.2)` (p. 1), quotes Silverman's inequality in eqs. `(1.3)–(1.4)` (p. 1; CM-field remark on p. 2), and states Theorem 1.1 in eq. `(1.6)` (p. 2) and the totally real quadratic bound `(1/2) log(D_k / 4) ≤ Reg(k)` (p. 2).
The CM unit-rank characterization `ρ(k) = r(k) ↔ IsCMField k` appears in Section 1 (p. 2), Section 3 (p. 5), and Section 6 (pp. 13–14).
Section 4 Proposition 4.1 eq. `(4.12)` (p. 8) bounds the discriminant by the Arakelov height; Section 5 gives Lemma 5.1 eq. `(5.1)` (p. 10), Lemma 5.2 eq. `(5.7)` (p. 11), Lemma 5.3 eqs. `(5.12)–(5.13)` (p. 12), and eq. `(5.17)` (p. 13).
Section 6 gives the unit height-product bound eq. `(6.1)` (p. 13; ordered in `(6.8)`, p. 15), the tower discriminant bound eq. `(6.5)` (p. 14), and quotes Voutier's height lower bound in eqs. `(6.12)` and `(6.14)` (pp. 15–16) with a non-strict inequality.
Formalized in [RegulatorLowerBound.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound.lean) (`akhtariVaaler_regulator_lower_bound`, `silverman_regulator_lower_bound`, `quadratic_totallyReal_regulator_ge`, `rank_lt_of_not_isCMField`, `maxSubfieldUnitRank_lt_rank`, `maxSubfieldUnitRank_eq_of_isCMField`, `maxSubfieldUnitRank`), [ArakelovDiscriminant.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/ArakelovDiscriminant.lean) (`log_abs_discr_tower_le`, `absLogHeight₁_ge_discr_div`, `exists_units_prod_finrank_mul_absLogHeight₁_le`, `prod_successiveMinimum_unitLattice_le`), [DobrowolskiVoutier.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/DobrowolskiVoutier.lean) (`absLogHeight₁_ge_voutier`), [DobrowolskiVoutierFinite.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/DobrowolskiVoutierFinite.lean) (`voutierExpr`), and [CantorStraus.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/CantorStraus.lean).

<a id="akiangaubertvannucci2023"></a>
## akiangaubertvannucci2023

Marianne Akian, Stéphane Gaubert and Sara Vannucci.
*Ambitropical Geometry, Hyperconvexity and Zero-Sum Games*. arXiv:2108.07748v2, 6 July 2023. https://arxiv.org/abs/2108.07748v2 . The abstract and introduction describe nonexpansive retractions in the uniform norm and their tropical geometry.
Cited as related geometric background for the direct midpoint repair construction in `CslibFrontier/Foundations/Order/BoundedPotential/Repair.lean`; no theorem of this paper is claimed as formalized by that module.

<a id="alaei2014"></a>
## alaei2014

Saeed Alaei.
"Bayesian Combinatorial Auctions: Expanding Single Buyer Mechanisms to Many Buyers."
*SIAM Journal on Computing* 43(2), 930–972, 2014 (bibliography key `Alaei2014`). https://doi.org/10.1137/120878422 . Bibliographic metadata was checked via secondary search records on 2026-11-29 UTC; the full journal text was not inspected locally, so no internal theorem, lemma, or section locators are attributed here.
Cited in [MultiProphet.lean](../CslibFrontier/Probability/OptimalStopping/MultiProphet.lean) for the `γ`-conservative magician and the `1 - 1 / √(k + 3)` multiple-choice `k`-prophet inequality.

<a id="alambardarmeybodipoureidi2024"></a>
## alambardarmeybodipoureidi2024

Mohsen Alambardar Meybodi and Abolfazl Poureidi.
"On `[1, 2]`-Domination in Interval and Circle Graphs."
*Discrete Mathematics & Theoretical Computer Science* 26:3 #6, 1–24, 2024 (bibliography key `AlambardarMeybodiPoureidi2024`). https://doi.org/10.46298/dmtcs.13194 ; published PDF https://dmtcs.episciences.org/articles/14343/download ; preprint arXiv:2403.04694v4.
Checked firsthand on 2026-12-01 UTC against the published DMTCS PDF (24 pages, SHA-256 `b6ed78eda37533a7026e3c1d18af5e5edbee0bcebd13ed7f4e42caa2e604ca33`): §1.1 (pp. 2–3: `[1, j]`-dominating set and circle-graph definitions), §3 (pp. 18–22: Theorem 2 on p. 18, the 34-vertex clause gadget with literal chords `t_j^l`, `f_j^l`, pairs `a_j^l`, `p_j^l`, selection chords `(u_{12}, w_{12})`, `(u_{13}, w_{13})`, `(u_{23}, w_{23})`, guards `g_1`, `g_2`, and claws `c_1`, `c_2` on pp. 18–20 and Figs. 10–12, the claw-anchored consistency chords `tf`, `ft`, `tt`, `ff` on pp. 20–21 and Fig. 13, Lemma 12 on pp. 21–22, and Lemma 13 on p. 22).
Cited by [Gadget.lean](../CslibFrontier/Computability/Complexity/Problems/CircleOneTwoDomination/Gadget.lean) and [Proofs.lean](../CslibFrontier/Computability/Complexity/Problems/CircleOneTwoDomination/Proofs.lean) for the combinatorial circle-graph gadget construction (§3, pp. 18–21, Figs. 10–13) and the two combinatorial reduction correctness directions on `CNF.IsExactThreeDistinct` (after §3, Lemmas 12–13, pp. 21–22: exact bound `7m + 2t` forward and `≤ 7m + 2t` reverse).
Cited by [NPComplete.lean](../CslibFrontier/Computability/Complexity/Problems/CircleOneTwoDomination/NPComplete.lean) for Theorem 2 (`CircleOneTwoDomination_npComplete`), formalizing the encoded decision problem `CircleOneTwoDomination` under `encCircleOneTwoDomination` (`encGraph` and binary `encNat`), `NP` membership via canonical `[0, 2|V|)` chord placements (`CircleOneTwoDomination.mem_NP`), and `ComputableInPolyTime` certificates for the total guarded `EUThreeSAT` reduction (`CircleOneTwoDomination.toInstance`).

<a id="albers1998"></a>
## albers1998

Susanne Albers.
"Improved Randomized On-Line Algorithms for the List Update Problem."
*SIAM Journal on Computing* 27(3), 682–693, 1998. https://doi.org/10.1137/S0097539794277858 (bibliography key `Albers1998`).
Bibliographic metadata checked on 2026-11-29; the paywalled journal PDF was not inspected firsthand, so no internal theorem or section locators are asserted.
Cited by [ListUpdate/Timestamp.lean](../CslibFrontier/DataStructure/ListUpdate/Timestamp.lean) for the deterministic `Timestamp(0)` algorithm and its `2`-competitiveness.

<a id="alberseiltsevendarmansourroditty06"></a>
## alberseiltsevendarmansourroditty06

Susanne Albers, Stefan Eilts, Eyal Even-Dar, Yishay Mansour and Liam Roditty.
"On Nash Equilibria for a Network Creation Game."
*Proceedings of the Seventeenth Annual ACM-SIAM Symposium on Discrete Algorithms (SODA 2006)*, 89–98, SIAM, 2006. https://doi.org/10.1145/1109557.1109568 (bibliography key `AlbersEiltsEvenDarMansourRoditty2006`).
Bibliographic provenance from [tardoswexler07](#tardoswexler07), §19.2.3, §19.5.1 and p. 511 bibliography (replacing the chapter's initial `A. Albers` with `Susanne Albers` as in `references.bib`); the paper's full text was not inspected firsthand, so internal theorem and page locators are recorded as `unverified` in [Entries/LocalConnection.lean](../CslibFrontierResults/Entries/LocalConnection.lean).
The `4α / √n + 9` equilibrium-diameter bound and `O(1 + α / √n)` price-of-anarchy bound in [NetworkFormation/LocalConnection.lean](../CslibFrontier/GameTheory/NetworkFormation/LocalConnection.lean) are attributed to it following [tardoswexler07](#tardoswexler07), Theorem 19.6 (pp. 493–494).

<a id="albersvonstengelwerchner1995"></a>
## albersvonstengelwerchner1995

Susanne Albers, Bernhard von Stengel and Ralph Werchner.
"A Combined BIT and TIMESTAMP Algorithm for the List Update Problem."
*Information Processing Letters* 56(3), 135–139, 1995. https://doi.org/10.1016/0020-0190(95)00142-Y (bibliography key `AlbersVonStengelWerchner1995`).
Bibliographic metadata checked on 2026-11-29; the paywalled journal PDF was not inspected firsthand, so no internal theorem or section locators are asserted.
Cited by [ListUpdate/Comb.lean](../CslibFrontier/DataStructure/ListUpdate/Comb.lean) for the `COMB` (`4/5 * BIT + 1/5 * Timestamp(0)`) strategy and its `8/5`-competitiveness against oblivious adversaries.

<a id="alekhnovichjohannsenpitassiurquhart2007"></a>
## alekhnovichjohannsenpitassiurquhart2007

Michael Alekhnovich, Jan Johannsen, Toniann Pitassi and Alasdair Urquhart.
"An Exponential Separation between Regular and General Resolution."
*Theory of Computing* 3(5), 81–102, 2007 (bibliography key `AlekhnovichJohannsenPitassiUrquhart2007`). https://doi.org/10.4086/toc.2007.v003a005 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal page locators are asserted here.
Cited by [Regular.lean](../CslibFrontier/Logics/Propositional/Resolution/Regular.lean) for the stone-formula paradigm separating regular and general Resolution (`regular_ssubset_general`, formalized via the binary-stone variant `binaryStoneCNF` on `xorPreds`).

<a id="alekhnovichrazborov2008"></a>
## alekhnovichrazborov2008

Michael Alekhnovich and Alexander A. Razborov.
"Resolution Is Not Automatizable Unless W[P] Is Tractable."
*SIAM Journal on Computing* 38(4), 1347–1363, 2008 (bibliography key `AlekhnovichRazborov2008`; preliminary version FOCS 2001, 210–219). https://doi.org/10.1137/06066850X . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem locators are asserted here.
Cited by [RegularUB.lean](../CslibFrontier/Logics/Propositional/Resolution/TseitinAutomatability/RegularUB.lean) for context on Resolution automatability and treewidth-parameterized upper bounds on Tseitin formulas.

<a id="alexandrov1938"></a>
## alexandrov1938

A. D. Alexandrov.
"To the Theory of Mixed Volumes of Convex Bodies IV: Mixed Discriminants and Mixed Volumes" (in Russian).
*Matematicheskii Sbornik* 3(2) [old series 45(2)], 227–251, 1938 (bibliography key `Alexandrov1938`).
The 1938 Russian original was not inspected directly; the mixed discriminant Alexandrov–Fenchel inequality `D(Q, A, A) · D(Q, B, B) ≤ D(Q, A, B)²` and its hyperbolic/H-stable bivariate reduction are verified in [gurvits2006](#gurvits2006) (Section 4, p. 10) and [gurvits2008](#gurvits2008) (Section 6, Comment 2, p. 22).
Cited in [GurvitsMixedDiscriminant.lean](../CslibFrontier/Foundations/Combinatorics/GurvitsMixedDiscriminant.lean) for `Cslib.ForMathlib.Matrix.mixedDiscriminant_alexandrov_fenchel`.

<a id="allenderbuhrmankouckyvanmelkebeekronneburger2006"></a>
## allenderbuhrmankouckyvanmelkebeekronneburger2006

Eric Allender, Harry Buhrman, Michal Koucký, Dieter van Melkebeek and Detlef Ronneburger.
"Power from Random Strings."
*SIAM Journal on Computing* 35(6), 1467–1493, 2006 (bibliography key `AllenderBuhrmanKouckyVanMelkebeekRonneburger2006`). https://doi.org/10.1137/050628994 ; author PostScript https://pages.cs.wisc.edu/~dieter/Papers/r-kt-sicomp.ps (SHA-256 `8842d6fa3ff89cb7d15feffa4322ab2061a1247aea1f61f24a787da661ba464a`).
Checked firsthand on 2026-12-11 UTC: concerns Kolmogorov-complexity random-string sets (`R_C`, `R_Kt`, `R_KS`, `R_KT`) and contains no Chinese Remainder Theorem sign-recovery material (removed from `crt-doubling-sign-recovery` in [WordRAMQuantumTimeSpace.lean](../CslibFrontierResults/Entries/WordRAMQuantumTimeSpace.lean) as a misattribution).

<a id="allenderogihara1996"></a>
## allenderogihara1996

Eric Allender and Mitsunori Ogihara.
"Relationships among PL, #L, and the Determinant."
*RAIRO - Theoretical Informatics and Applications* 30(1), 1–21, 1996 (bibliography key `AllenderOgihara1996`).
DOI: [10.1051/ita/1996300100011](https://doi.org/10.1051/ita/1996300100011).
Inspected official NUMDAM PDF https://www.numdam.org/item/ITA_1996__30_1_1_0.pdf (SHA-256 `087687af0e0856d8a65ebc26bc65c02d785a6c9f5cc749cd0fb07b1035d5e3b4`) on 2026-12-07 UTC for §1 Theorem 1 (printed p. 2, PDF p. 3: `GapL` equals logspace many-one reducibility to integer determinant) and §5 Theorem 14 and accompanying remark (printed p. 12, PDF p. 13: singular integer matrices are `C=L`-complete under logspace many-one reductions and `NL ⊆ C=L` via `NL = coNL`).
Cited by [GapL.lean](../CslibFrontier/Computability/Complexity/Classes/LogSpace/GapL.lean) and [PL.lean](../CslibFrontier/Computability/Complexity/Classes/CatalyticSpace/PL.lean) for `GapL`, `C=L`, and the `#L`/`GapL` characterizations of polynomial-time-bounded probabilistic logspace (`PL(poly)`, the all-branches-halting `MultiTapePTM` model of #474; `PL = PL(poly)` against Gill's unbounded-time model is not formalized here), and by [BerkowitzDeterminant.lean](../CslibFrontier/Computability/Circuit/Boolean/UniformNC/BerkowitzDeterminant.lean) (registered as `integer-determinant-singularity-nl-hard`) for the `NL`-hardness half (`STCONᶜ ≤_L intMatDetZero` and `A ∈ NL → A ≤_L intMatDetZero`).

<a id="almanchattopadhyaywilliams2025"></a>
## almanchattopadhyaywilliams2025

Josh Alman, Arkadev Chattopadhyay and Ryan Williams.
"Sparsity Lower Bounds for Probabilistic Polynomials."
*16th Innovations in Theoretical Computer Science Conference (ITCS 2025)*, LIPIcs Vol. 325, Article No. 3, pp. 3:1–3:25, Schloss Dagstuhl, 2025 (bibliography key `AlmanChattopadhyayWilliams2025`). https://doi.org/10.4230/LIPIcs.ITCS.2025.3 . Checked firsthand on 2026-12-07 UTC against the open-access DROPS LIPIcs PDF (25 pages, printed pp. 3:1–3:25, SHA-256 `ddcd2d98fe8ff1293bf6ac6afecfe31f3aa2de6ccb3dabac37a9f22eb35a8a87`): Theorem 3 (p. 3:4; basis-independent `AND_m` sparsity–degree–error lower bound proved via Lemma 47 and p. 3:25), Theorem 4 (p. 3:4; `DISJ_n` sparsity–error lower bound over `{0, b}`), Theorem 5 (p. 3:4; `COMP_n` sparsity–error lower bound over `{0, b}`), Theorem 7 (p. 3:5; `{-1, 1}` vs `{0, 1}` basis sensitivity of `COMP_n`), and Theorem 16 (p. 3:9; `{0, 1}`-basis `AND_m` lower bound).
The paper states Theorem 7 for commutative rings not of characteristic `2`; [SparsityLowerBounds.lean](../CslibFrontier/Computability/Circuit/Boolean/ProbabilisticPoly/SparsityLowerBounds.lean) formalizes the `{-1, 1}` upper bound under `IsUnit (2 : R)` and proves the sharp integer boundary `compBool_two_int_pmOne_error_ge_quarter` showing that over `ℤ` (where `2` is not a unit) every `{-1, 1}` probabilistic polynomial for `COMP_2` has worst-case error at least `1/4`.

<a id="almanli2026"></a>
## almanli2026

Josh Alman and Baitian Li.
[Asymptotic Rank Speedup Theorems, Revisited](https://doi.org/10.4230/LIPIcs.CCC.2026.36).
CCC 2026, LIPIcs 383, pp. 36:1–36:42 (bibliography key `AlmanLi2026`).
Checked the [published text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol383-ccc2026/html/LIPIcs.CCC.2026.36/LIPIcs.CCC.2026.36.html).
[Perimeter](../CslibFrontier/Computability/Circuit/Arithmetic/MatrixMultiplication/Perimeter.lean) proves the maximum clause of Proposition 9 with the coordinates of Definition 8 given by binary wire exponents.
[DirectSum](../CslibFrontier/Computability/Circuit/Arithmetic/MatrixMultiplication/DirectSum.lean) uses the averaging argument of Appendix A, Theorem 43, with the three cyclic permutations.
The Lean statement allows a polynomial degeneration over the same field to a tensor from which a power of the block sum is obtained by restriction.
Taking power one and the identity restriction gives the direct-sum inequality.
For positive dimensions with at least one volume greater than one (Theorem 2), the volume sum increases strictly, so the bound at the solution of the paper’s equation follows by taking that solution as the trial exponent.
The paper uses rational local maps (§3.1).
To convert them to polynomial maps, clear poles at zero by multiplying each map by a power of the parameter and truncate each resulting Taylor expansion through the sum of these powers.
This preserves the leading output coefficient at that order.
Conversely, divide one polynomial map by the parameter to that order.
This convention comparison is mathematical commentary.
Lean works directly with the coefficient condition.

<a id="almanwilliams2017"></a>
## almanwilliams2017

Josh Alman and Ryan Williams.
"Probabilistic Rank and Matrix Rigidity."
[arXiv:1611.05558v2](https://arxiv.org/pdf/1611.05558v2), 7 January 2017 (bibliography key `AlmanWilliams2017`, PDF SHA-256 `8ca83b72bdc02cf3b637def97745bd2af57a6d8c4b598ca622e27e03b5ec31d0`).
Section 3, Lemma 3.2 (printed p. 6, PDF p. 7) gives integer multilinear interpolation on consecutive Hamming layers, formalized as `Cslib.exists_multilinear_of_consecutive_weights`.
The finite Sylvester–Hadamard rank and off-band edit bounds are steps toward [#3209](https://github.com/cslib-community/cslib-frontier/issues/3209).
The asymptotic estimates in Lemmas 3.1 and 3.3 and the non-rigidity bound in Theorem 1.1 remain open in this development.
[Independent agent source check of §§1–3](https://github.com/cslib-community/cslib-frontier/pull/7803#pullrequestreview-6016309173).

<a id="almeidaetal2024"></a>
## almeidaetal2024

José Bacelar Almeida, Santiago Arranz Olmos, Manuel Barbosa, Gilles Barthe, François Dupressoir, Benjamin Grégoire, Vincent Laporte, Jean-Christophe Léchenet, Cameron Low, Tiago Oliveira, Hugo Pacheco, Miguel Quaresma, Peter Schwabe and Pierre-Yves Strub.
*Formally Verifying Kyber: Episode V: Machine-Checked IND-CCA Security and Correctness of ML-KEM in EasyCrypt*.
Author version dated 29 May 2024, https://cryptojedi.org/papers/hakyberv-20240529.pdf (bibliography key `AlmeidaEtAl2024`).
Checked against that version on 2026-11-14 (SHA-256 `a5ed0be5587f26b6849657bd571d364dffd2342972e6520056d79bf5e76fcddc`): Section 4.2, Figure 3 and the following paragraph (pp. 10–12) give the message-independent core-noise failure event and its inclusion of K-PKE decryption failure; Appendix A, Correctness and Figure 14 (p. 26) quantify correctness over every, possibly unbounded, adversary and give it the secret key.
`CslibFrontier.Crypto.Computational.SIS.MLKEM.Correctness` formalizes the exact deterministic inclusion and probability bridge for the library's current uniform-matrix and centered-binomial samplers.
It does not formalize the source's heuristic replacement of the vector-compression error by an independent uniform term, finite numerical failure estimates, the seeded FIPS matrix sampler, MLWE reductions, IND-CCA security, the quantum random-oracle model or resource bounds.

<a id="almeidashokerbaquero2018"></a>
## almeidashokerbaquero2018

Paulo Sérgio Almeida, Ali Shoker, and Carlos Baquero.
"Delta state replicated data types."
*Journal of Parallel and Distributed Computing* 111, 162–173, 2018 (bibliography key `AlmeidaShokerBaquero2018`). https://doi.org/10.1016/j.jpdc.2017.08.003 ; open preprint arXiv:1603.01529v1, https://arxiv.org/pdf/1603.01529v1.pdf (SHA-256 `66bb3f347363ce3a8d3b29dfe3c788fdb3903284184639c4b9868dc2faa1998e`).
Checked firsthand against arXiv:1603.01529v1 on 2026-12-19 UTC: §4 (Definitions 1–3, §4.1 delta-state decomposition `m(X) = X ⊔ m_delta(X)`, §4.2 Figure 2 `GCounter` delta-mutator), §5 (Proposition 1 convergence and Algorithm 1 basic anti-entropy), §6 (Definitions 4–6 delta-intervals and causal delta-merging condition, Proposition 2 CRDT/δ-CRDT correspondence, Corollary 1 causal consistency, and Algorithm 2), and §7.4 (Figure 12 dot-store causal lattice and Figure 14 `MVRegister`).
Journal pagination comes from Crossref DOI metadata; internal section and definition locators follow arXiv:1603.01529v1.
Cited in [CRDT/DeltaCRDT.lean](../CslibFrontier/Computability/Distributed/CRDT/DeltaCRDT.lean) and [CRDT/Registers.lean](../CslibFrontier/Computability/Distributed/CRDT/Registers.lean).

<a id="alon2000"></a>
## alon2000

Noga Alon.
"Additive Latin transversals."
*Israel Journal of Mathematics* 117, 125–130, 2000 (bibliography key `Alon2000`). https://doi.org/10.1007/BF02773567 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [DiasDaSilvaHamidouneAndRestrictedSumsets.lean](../CslibFrontier/Foundations/Combinatorics/Additive/DiasDaSilvaHamidouneAndRestrictedSumsets.lean).

<a id="alonbabaiitai1986"></a>
## alonbabaiitai1986

Noga Alon, László Babai and Alon Itai.
"A Fast and Simple Randomized Parallel Algorithm for the Maximal Independent Set Problem."
*Journal of Algorithms* 7(4), 567–583, 1986. https://doi.org/10.1016/0196-6774(86)90019-2 ; author-hosted copy of the typeset article: https://www.cs.tau.ac.il/~nogaa/PDFS/Publications2/A%20fast%20and%20simple%20randomized%20parallel%20algorithm%20for%20the%20maximal%20independent%20set%20problem.pdf . Checked on 2026-11-22 UTC against that PDF (17 pages, printed pp. 567–583, SHA-256 `165d32a264e8f2e66bfaf85fec05358b21c90896a34824f49d885cd05680fc51`): §2–§3 (pp. 568–570, Procedure `IN` and single-phase Procedure `IN(H)` on p. 570, which marks each active vertex `v` of degree `d_H(v) > 0` independently with probability `1 / d_H(v)`, isolated vertices into `S`, and for each edge `u v` with both endpoints marked randomly erases `u`'s mark with probability `d_H(u) / (d_H(u) + d_H(v))` and `v`'s otherwise before deleting `S` and `N(S)`) and §4 (pp. 570–572, defining `v` as bad when at least `2 / 3` of its neighbors have degree strictly exceeding `d_H(v)` and good otherwise, proving `Pr[good v deleted] >= (1 - e^(-1/3)) / e` in Lemmas 4.1–4.2 and Corollary 4.3 on pp. 570–571, `>= |E(H)| / 2` good edges via the directed `d^+(u) >= 2 d^-(u)` counting argument in Lemma 4.4 on p. 572, and `E[deleted edges] >= (1 / (2 e))(1 - e^(-1/3)) |E(H)|` in Corollary 4.5 on p. 572).
Cited for the parallel phase-based MIS paradigm and the Lemma 4.4 good-edge orientation argument; [LocalGraph/LubyMIS.lean](../CslibFrontier/Computability/Distributed/LocalGraph/LubyMIS.lean) (`localCoinPhase`, `localCoinLubyMIS`, `seventyTwo_mul_expect_liveEdges_coinPhase_le`) formalizes instead Algorithm 7.6 of [Wattenhofer](#wattenhofer16), §7.2, pp. 73–76 (presenting [Luby](#luby1986)'s `1 / (2 d_H(v))` marking with deterministic `(d_H, uid)` tie-breaking, `1 / 36` good-vertex deletion, and `71 / 72` edge survival, steps toward [#7505](https://github.com/cslib-community/cslib-frontier/issues/7505) and [#3270](https://github.com/cslib-community/cslib-frontier/issues/3270); Procedure `IN(H)`'s `1 / d_H(v)` + randomized edge-mark erasure is not formalized).

<a id="alonbabaisuzuki1991"></a>
## alonbabaisuzuki1991

Noga Alon, László Babai and Hiroshi Suzuki.
“Multilinear Polynomials and Frankl–Ray-Chaudhuri–Wilson Type Intersection Theorems.”
*Journal of Combinatorial Theory, Series A* 58(2), 165–180, 1991. https://doi.org/10.1016/0097-3165(91)90058-O . Bibliographic metadata from search summaries on 2026-11-08; the full text was not inspected in this pass.
The manual attributes only the multilinear polynomial method for uniform and nonuniform restricted-intersection bounds to this paper; theorem numbers are not cited.

<a id="alonfeldmanprocacciatennenholtz10"></a>
## alonfeldmanprocacciatennenholtz10

Noga Alon, Michal Feldman, Ariel D. Procaccia and Moshe Tennenholtz.
"Strategyproof Approximation of the Minimax on Networks."
*Mathematics of Operations Research* 35(3), 513–526, 2010. https://doi.org/10.1287/moor.1100.0457 (journal metadata verified via web search on 2026-11-11; journal PDF not inspected).
Preprint inspected on 2026-11-11: "Strategyproof Approximation Mechanisms for Location on Networks," arXiv:0907.2049v1 (12 July 2009), https://arxiv.org/pdf/0907.2049v1 . Checked Section 2 (pp. 4–5: strategyproofness, group strategyproofness in the weak sense, social cost, approximation ratio) and Section 3.2 (pp. 6–7: Mechanism 1 random dictatorship, Theorem 3.1 proving strategyproofness and `2 - 2/n` approximation on graphs, first remark extending to arbitrary metric spaces, third remark on the 3-leaf star counterexample to weak group strategyproofness, and fourth remark on weak group strategyproofness on the line).

<a id="alongibbonsmatiasszegedy99"></a>
## alongibbonsmatiasszegedy99

Noga Alon, Phillip B. Gibbons, Yossi Matias, Mario Szegedy.
“Tracking Join and Self-Join Sizes in Limited Storage.”
*Proceedings of the 18th ACM SIGMOD-SIGACT-SIGART Symposium on Principles of Database Systems (PODS)*, 10–20, 1999. https://doi.org/10.1145/303976.303978 . Author-hosted PostScript of the conference version: https://www.math.tau.ac.il/~matias/papers/pods99.ps . Checked against that copy on 2026-11-08: Section 4.3 (the tug-of-war join signature `S(F) = ∑ ε_i f_i` with four-wise independent `±1` signs and estimator `S(F)·S(G)`), Lemma 4.4 (mean `|F ⋈ G|`, variance at most `2·SJ(F)·SJ(G)`, through the exact variance in equation (3) of its proof), Theorem 4.5 (the `k`-fold mean with `k = c·B₂²/B₁²` and Chebyshev), the deletion rule following it, and the statement of Theorem 4.3 (signature lower bound, finite endpoint not formalized).
Theorem 4.3 was checked again on 2026-12-16 in the same file (rendered p. 7, SHA-256 `62974a85640e136ac08ce7dbda9d706099509077cefe9ddb1708a672da8341d6`), with its proof: for relations of size `n` and an a priori lower bound `B` on the join size, `n ≤ B ≤ n²/2`, signatures whose pairing function estimates the join size within 1% relative error with 99% probability have at least `(n − √B)²/B` bits.
[JoinSizeLowerBound.lean](../CslibFrontier/Computability/Streaming/JoinSizeLowerBound.lean) proves an asymptotic `Ω(min(|α|, n²/B))` lower-bound step (`min |α| (n² / (4 * max B n)) ≤ 50 * b + 132`, written with `M` for `n`) by one-way INDEX; Theorem 4.3's finite bound `b ≥ (n − √B)²/B` throughout `n ≤ B ≤ n²/2` remains open in `roadmap/models.md`.
The journal version, *Journal of Computer and System Sciences* 64(3), 719–747, 2002, https://doi.org/10.1006/jcss.2001.1813 , was taken from bibliographic metadata and not inspected.

<a id="alonmatiasszegedy99"></a>
## alonmatiasszegedy99

Noga Alon, Yossi Matias, Mario Szegedy.
“The Space Complexity of Approximating the Frequency Moments.”
*Journal of Computer and System Sciences* 58(1), 137–147, 1999; preliminary version in STOC 1996. https://doi.org/10.1006/jcss.1997.1545 . Author-hosted copy of the journal version: https://www.tau.ac.il/~nogaa/PDFS/amsz4.pdf . An independent agent review checked the theorem locators and statements (Theorem 2.2 for the `F₂` sketch, Proposition 3.1 for the `F∞` lower bound) against that copy on 2026-11-07 UTC.
The JCSS page numbers were taken from secondary search summaries and were not checked against the typeset journal PDF.

<a id="alonmilman1985"></a>
## alonmilman1985

Noga Alon and Vitali D. Milman.
"λ₁, Isoperimetric Inequalities for Graphs, and Superconcentrators."
*Journal of Combinatorial Theory, Series B* 38(1), 73–88, 1985. https://doi.org/10.1016/0095-8956(85)90092-9 . Bibliographic metadata checked on 2026-11-24; the article PDF was not directly inspected, so no internal theorem number from this paper is claimed.
Cited as the origin of the discrete combinatorial-Laplacian Cheeger inequality, whose statement and proof (`(h'_G)² / (2 max_v d_v) ≤ λ'_1 ≤ 2 h'_G`) were verified firsthand against [chung1997](#chung1997), §2.5, pp. 34–35.

<a id="alonnathansonruzsa1995"></a>
## alonnathansonruzsa1995

Noga Alon, Melvyn B. Nathanson, and Imre Z. Ruzsa.
"Adding Distinct Congruence Classes Modulo a Prime."
*The American Mathematical Monthly* 102(3), 250–255, 1995 (bibliography key `AlonNathansonRuzsa1995`). https://doi.org/10.2307/2975012 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [DiasDaSilvaHamidouneAndRestrictedSumsets.lean](../CslibFrontier/Foundations/Combinatorics/Additive/DiasDaSilvaHamidouneAndRestrictedSumsets.lean).

<a id="alonnathansonruzsa1996"></a>
## alonnathansonruzsa1996

Noga Alon, Melvyn B. Nathanson, and Imre Z. Ruzsa.
"The Polynomial Method and Restricted Sums of Congruence Classes."
*Journal of Number Theory* 56(2), 404–417, 1996 (bibliography key `AlonNathansonRuzsa1996`). https://doi.org/10.1006/jnth.1996.0029 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [DiasDaSilvaHamidouneAndRestrictedSumsets.lean](../CslibFrontier/Foundations/Combinatorics/Additive/DiasDaSilvaHamidouneAndRestrictedSumsets.lean).

<a id="alonronyaiszabo1999"></a>
## alonronyaiszabo1999

Noga Alon, Lajos Rónyai, and Tibor Szabó.
"Norm-Graphs: Variations and Applications."
*Journal of Combinatorial Theory, Series B* 76(2), 280–290, 1999 (bibliography key `AlonRonyaiSzabo1999`). https://doi.org/10.1006/jctb.1999.1906 ; author-hosted PDF https://web.math.princeton.edu/~nalon/PDFS/norm7.pdf (10 pp., SHA-256 `d338bc51bcf0caba20a4aeff7a38787dfc29bb9b0b085eab71c91b8efa3820ba`).
Checked firsthand against the author PDF `norm7.pdf` on 2026-12-10 UTC: §4 ("The general projective norm-graphs", pp. 6–7) states Lemma 4 (p. 6, quoting Kollár–Rónyai–Szabó's `s!`-root bound for systems of product-of-linear equations), defines the projective norm-graph `H(q, t)` on `𝔽_{q^{t-1}} × 𝔽_qˣ`, and proves Theorem 5 (p. 7, `H(q, t)` contains no `K_{t, (t-1)!+1}`) and Corollary 6 (p. 7); published JCT-B pagination was not inspected locally.
Cited by [NormGraph.lean](../CslibFrontier/Computability/Circuit/Rectifier/NormGraph.lean) (`projectiveNormMatrix`, `not_exists_allTrue_submatrix_projectiveNormMatrix`, `isRectangleFreeMatrix_projectiveNormMatrix`).

<a id="alonspencer2016"></a>
## alonspencer2016

Noga Alon and Joel H. Spencer.
*The Probabilistic Method*, 4th edition.
Wiley, 2016.
ISBN 978-1-119-06195-3.
Bibliographic data from the library bibliography.
The section locators used for the second moment method and random graphs (Chapter 4: §4.3 for the bound `Pr[X = 0] ≤ Var X / (E X) ^ 2`, §4.4 for random graphs and threshold functions) were taken from secondary tables of contents and from an agent review, which placed the bound at Theorem 4.3.1.
The book was not inspected in this pass, and the library cites section numbers only.
The 0-1 law for `G(n, p)` with constant `0 < p < 1` is cited at §10.4 ("Zero–One Laws", Chapter 10 "Random Graphs") from secondary tables of contents, consulted on 2026-11-10; one secondary summary placed it at §10.7 instead, so this locator is unverified and no theorem number is cited.
Chapter 5 locators (checked during review of #13915 against the 4th edition, printed pp. 70–71): Lemma 5.1.1 (p. 70, general asymmetric Local Lemma for mutually independent events outside a dependency digraph with weights in `[0, 1)`) and Corollary 5.1.2 (p. 71, symmetric Local Lemma with threshold `e p (d + 1) ≤ 1` under mutual independence).
Cited in [LocalLemma.lean](../CslibFrontier/Probability/LocalLemma.lean), which generalizes mutual independence to the lopsided dependency condition of [ErdosSpencer1991](#erdosspencer1991) and admits weights `x i ∈ [0, 1]` in the asymmetric product bound.

<a id="alonyusterzwick1995"></a>
## alonyusterzwick1995

Noga Alon, Raphael Yuster, Uri Zwick.
"Color-Coding."
*Journal of the ACM* 42(4), 844–856, 1995. https://doi.org/10.1145/210332.210337 . Bibliographic data from the DOI record.
The locator Lemma 3.1 (colorful paths by dynamic programming over color sets) was taken from secondary descriptions; the full text was not inspected in this pass.
The randomized color-coding bound and algorithm cited in [ColorCoding/Randomized.lean](../CslibFrontier/Computability/Complexity/Parameterized/ColorCoding/Randomized.lean) and [parameterized complexity](machines-and-classes/parameterized-complexity.md) are likewise cited locator-free from secondary descriptions without inspecting the full text.
The derandomization by perfect hash families cited locator-free in [ColorCoding/Derandomized.lean](../CslibFrontier/Computability/Complexity/Parameterized/ColorCoding/Derandomized.lean) serves strictly as classical background for an independent multi-tape formulation without claiming tighter literature derandomization bounds or registering a source endpoint (the full text was not inspected).

<a id="alrabiahgoodmanmosheiffribeiro2025"></a>
## alrabiahgoodmanmosheiffribeiro2025

Omar Alrabiah, Jesse Goodman, Jonathan Mosheiff and João Ribeiro.
*Low-Degree Polynomials Are Good Extractors*.
APPROX/RANDOM 2025. https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2025.38 . Locators follow ECCC TR24-093, revision 1, https://eccc.weizmann.ac.il/report/2024/093/revision/1/download/ . Checked directly on 2026-11-22: Theorem 2 (printed p. 8) gives random degree-`d` sumset extractors for `k ≥ C d (n / ε²)^(1/⌊d/2⌋)`; for `d = 4` and `ε = n^(-β)`, `β < 1/2`, its threshold is sublinear.
Cited in `PolynomialWitness.lean` for prior existence; that module proves coordinate-rectangle estimates and frontier applications, not the full sumset theorem or a uniform construction.

<a id="alwenchenpietrzakreyzintessaro2017"></a>
## alwenchenpietrzakreyzintessaro2017

Joël Alwen, Binyi Chen, Krzysztof Pietrzak, Leonid Reyzin, and Stefano Tessaro.
"Scrypt Is Maximally Memory-Hard."
*Advances in Cryptology – EUROCRYPT 2017*, LNCS, Springer, 2017; IACR Cryptology ePrint Archive Report 2016/989, https://eprint.iacr.org/2016/989 (bibliography key `AlwenChenPietrzakReyzinTessaro2017`).
Bibliographic metadata only; the ePrint PDF was not inspected locally in this pass, so no internal theorem numbers or page locators are attributed here.
Cited for background provenance in [PebblingCMC.lean](../CslibFrontier/Crypto/Protocols/Scrypt/PebblingCMC.lean), [ParallelRO/Model.lean](../CslibFrontier/Crypto/Protocols/Scrypt/ParallelRO/Model.lean), [ParallelRO/Compression.lean](../CslibFrontier/Crypto/Protocols/Scrypt/ParallelRO/Compression.lean), [ParallelRO.lean](../CslibFrontier/Crypto/Protocols/Scrypt/ParallelRO.lean), and [Scrypt.lean](../CslibFrontier/Crypto/Protocols/Scrypt/Scrypt.lean) for the tight `Ω(N² w)` cumulative memory-hardness of `scrypt` `ROMix` in the parallel random oracle model.

<a id="alwencorettidodis2019"></a>
## alwencorettidodis2019

Joël Alwen, Sandro Coretti and Yevgeniy Dodis.
"The Double Ratchet: Security Notions, Proofs, and Modularization for the Signal Protocol."
*Advances in Cryptology – EUROCRYPT 2019*, Lecture Notes in Computer Science, Springer, 2019 (bibliography key `AlwenCorettiDodis2019`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited for continuous key agreement (`CKA`) and Double Ratchet forward secrecy and post-compromise healing in `CslibFrontier/Crypto/Protocols/Messaging/DoubleRatchet.lean`.

<a id="alwencorettidodistse2020"></a>
## alwencorettidodistse2020

Joël Alwen, Sandro Coretti, Yevgeniy Dodis and Yiannis Tselekounis.
"Security Analysis and Improvements for the IETF MLS Standard for Group Messaging."
*Advances in Cryptology – CRYPTO 2020*, Lecture Notes in Computer Science, Springer, 2020 (bibliography key `AlwenCorettiDodisTse2020`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited for continuous group key agreement (`CGKA`), TreeKEM ratchet-tree invariants, and MLS epoch key-schedule security in `CslibFrontier/Crypto/Protocols/Messaging/TreeKEM.lean` and `CslibFrontier/Crypto/Protocols/Messaging/MLS.lean`.

<a id="amanomaruoka2005"></a>
## amanomaruoka2005

Kazuyuki Amano and Akira Maruoka.
"A Superpolynomial Lower Bound for a Circuit Computing the CLIQUE Function with At Most (1/6) log log n Negation Gates."
*SIAM Journal on Computing* 35(1), 201–216, 2005 (preliminary version in MFCS 1998, LNCS 1450, pp. 399–408; bibliography key `AmanoMaruoka2005`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [SparseNegationFusion.lean](../CslibFrontier/Computability/Circuit/Fusion/SparseNegationFusion.lean).

<a id="amanovvandenbergzuiddam2026"></a>
## amanovvandenbergzuiddam2026

Alimzhan Amanov, Maxim van den Berg and Jeroen Zuiddam.
*Multiplying matrices via polynomials: exposition and barriers*.
Theorem 1.1 states the square matrix-multiplication upper bound over every field.
Bibliography key `AmanovVanDenBergZuiddam2026`.
[arXiv:2610.30054v1, §1, p. 2](https://arxiv.org/pdf/2610.30054v1#page=2).

<a id="ambainis02"></a>
## ambainis02

Andris Ambainis.
"Quantum lower bounds by quantum arguments."
*Journal of Computer and System Sciences* 64(4), 750–767, 2002 (preliminary version in STOC 2000). https://doi.org/10.1006/jcss.2002.1826 ; open preprint arXiv:quant-ph/0002066v1 (24 February 2000), https://arxiv.org/abs/quant-ph/0002066 . Checked in arXiv:quant-ph/0002066v1 (`density4.tex`) on 2026-11-11: Section 2 (query model and extension to larger input/output alphabets), Section 3 Lemma 1 (multi-outcome distinguishing state-overlap bound `2√(ε(1-ε))`, proved in `Overlap.lean` and `ReadoutOverlap.lean`), Section 6.1 Theorem 6 (relational adversary bound `(1 - 2√(ε(1-ε))) √(m m') = O(T √l_max)` for non-Boolean input alphabets and pairwise conflict product `l_{x,i} l_{y,i} ≤ l_max`, proved in `ValueAdversary.lean` with constant `2` for arbitrary unitary value oracles), and Section 6.2 Theorem 7 (`Ω(√N)` query lower bound for inverting a permutation via single-transposition pairs across a balanced bipartition, proved in `PermutationInversion.lean`).
Journal pagination comes from `references.bib` and was not directly inspected.

<a id="ambainis06"></a>
## ambainis06

Andris Ambainis.
"Polynomial degree vs. quantum query complexity."
*Journal of Computer and System Sciences* 72(2), 220–238, 2006; preliminary version FOCS 2003; arXiv:quant-ph/0305028v4 (23 November 2004). https://arxiv.org/abs/quant-ph/0305028 . Read in arXiv:quant-ph/0305028v4 on 2026-11-11: Section 3.3 Definitions 1–3 (relation weights, `w'(x, y, i)`, and adversary bound), Section 4.1 Lemma 1 (the weighted adversary lower bound), Lemma 4 (`w'` formulation), and Section 4.3 Lemma 3 (`4`-bit base function with weight `w = 1` at Hamming distance `1` and `2/3` at Hamming distance `2`, `w' ∈ {1, 1/3, 4/3}`, and maximum load `wt/v = 2.5`).
Journal pagination was checked through DBLP/search metadata and was not inspected directly.

<a id="ambainisbalodisbelovsleesanthasmotrovs2017"></a>
## ambainisbalodisbelovsleesanthasmotrovs2017

Andris Ambainis, Kaspars Balodis, Aleksandrs Belovs, Troy Lee, Miklos Santha, and Juris Smotrovs.
"Separations in Query Complexity Based on Pointer Functions."
*Journal of the ACM* 64(5), 32:1–32:24, 2017 (bibliography key `AmbainisBalodisBelovsLeeSanthaSmotrovs2017`). https://doi.org/10.1145/3106234 ; preprint arXiv:1506.04719v3 https://arxiv.org/pdf/1506.04719.pdf . Checked firsthand on 2026-12-10 UTC against `arXiv:1506.04719v3` (SHA-256 `1b7803487ac696b1f8d81ee7bc26d55ed7a3c4ff4b78928faa269b71358fe66c`): Section 1.2 (pp. 3–5, footnote 3 on p. 3) for the Göös–Pitassi–Watson pointer-function separation between deterministic query complexity and unambiguous 1-certificate complexity.
Journal pagination comes from `references.bib` and only the preprint PDF was inspected directly.
Cited in [PointerFunction.lean](../CslibFrontier/Computability/QueryComplexity/PointerFunction.lean).

<a id="ambainiskempesattath2012"></a>
## ambainiskempesattath2012

Andris Ambainis, Julia Kempe and Or Sattath.
"A Quantum Lovász Local Lemma."
*Journal of the ACM* 59(5), 24:1–24:24, 2012 (bibliography key `AmbainisKempeSattath2012`; preliminary version in STOC 2010). https://doi.org/10.1145/2371656.2371659 ; preprint arXiv:0911.1696v1, https://arxiv.org/pdf/0911.1696 . Inspected in arXiv:0911.1696v1 PDF (19 pp., SHA-256 `55e861108821670cf11becebe896314cbe77c76c5dca88b0fadc2f42df37c08d`) on 2026-12-07 UTC: Section 1 Definition 3 & Theorem 4 (p. 3, symmetric QLLL `p · e · (d + 1) ≤ 1`), Section 2 Lemma 8 (p. 6, properties of relative dimension `R`), Definition 9 & Lemma 11 (pp. 6–7, disjoint-support mutual `R`-independence), and Section 3 Definition 12, Theorem 14 (p. 8, asymmetric QLLL `R(X_i) ≥ 1 - y_i ∏ (1 - y_j)`), Lemma 15 (p. 9, inductive conditional relative-dimension bound), and Eq. (3) (p. 10).
Journal pagination was not inspected locally.
Cited by [QuantumLLL.lean](../CslibFrontier/Foundations/Quantum/QuantumLLL.lean).

<a id="ambainismoscatappdewolf00"></a>
## ambainismoscatappdewolf00

Andris Ambainis, Michele Mosca, Alain Tapp and Ronald de Wolf.
*Private Quantum Channels*. 41st Annual Symposium on Foundations of Computer Science (FOCS 2000), 547–553. https://doi.org/10.1109/SFCS.2000.892142 ; author-hosted copy https://homepages.cwi.nl/~rdewolf/publ/qc/AMTW00.pdf (7 unnumbered PDF pages, corresponding 1-to-1 to FOCS 2000 pp. 547–553; SHA-256 `d9b9626de1c7f3d9396d9696ce15b5a47b9b1ee95c17ce613591d9ceb00412c9`).
Read in the author-hosted copy on 2026-11-08, re-checked on 2026-11-24, and page-break verified visually on 2026-12-23: Definition 3.1 (PDF p. 3, inferred FOCS p. 549, private quantum channel: the key-averaged image of every plaintext state in `S` with ancilla `ρ_a` is one fixed state `ρ_0`), Theorem 4.1 (PDF p. 3, inferred FOCS p. 549, the uniformly random `n`-qubit Pauli product is a private quantum channel for all of `H_{2^n}` with output `I / 2^n`; its proof remarks that this holds for a qubit "no matter if it is entangled with other qubits"), Lemma 4.4 (PDF p. 4, inferred FOCS p. 550, proved in Appendix A, PDF pp. 6–7 / inferred FOCS pp. 552–553: hiding all unentangled `n`-qubit states forces off-diagonal basis units `|x⟩⟨y|` with `x ≠ y` to map to `0`), Theorem 5.1 (statement PDF p. 4, proof PDF pp. 4–5 / inferred FOCS pp. 550–551, `2n ≤ H(p)` without ancilla), Theorem 5.2 (PDF p. 5, inferred FOCS p. 551, Bell-basis reduction from unentangled `n`-qubit states to `4^n` orthogonal basis states), Theorem 5.3 (statement PDF p. 5, proof PDF pp. 5–6 / inferred FOCS pp. 551–552, `log |S| ≤ H(p)` for orthogonal basis states with arbitrary ancilla `ρ_a`), and Corollaries 5.4 and 5.5 (PDF p. 6, inferred FOCS p. 552, `2n ≤ H(p)` and `4^n ≤ N` for unentangled and general `n`-qubit pure states with arbitrary ancilla, formalized in [KeyLowerBound.lean](../CslibFrontier/Crypto/Protocols/Quantum/KeyLowerBound.lean)).
Definition 3.1 quantifies over pure plaintext states; [OneTimePad.lean](../CslibFrontier/Crypto/Protocols/Quantum/OneTimePad.lean) states secrecy for every density matrix, which follows by linearity, while [KeyLowerBound.lean](../CslibFrontier/Crypto/Protocols/Quantum/KeyLowerBound.lean) proves the lower bounds on pure states (and unentangled pure states) directly as in Definition 3.1.
The arXiv preprint quant-ph/0003101v1 (SHA-256 `af0b3211689e8f4a9d828fad63fcd6b7bbd388b7f21c34bc7e2a9fdfc5f14cbd`), *Private Quantum Channels and the Cost of Randomizing Quantum Information*, lists only Mosca, Tapp and de Wolf; locators follow the FOCS version.

<a id="ambainisnayaktashmavazirani2002"></a>
## ambainisnayaktashmavazirani2002

Andris Ambainis, Ashwin Nayak, Amnon Ta-Shma and Umesh Vazirani.
"Dense Quantum Coding and Quantum Finite Automata."
*Journal of the ACM* 49(4), 496–511, 2002 (bibliography key `AmbainisNayakTaShmaVazirani2002`; preliminary version in STOC 1999; preprint *Dense Quantum Coding and a Lower Bound for 1-way Quantum Automata*, arXiv:quant-ph/9804043v2, https://arxiv.org/pdf/quant-ph/9804043 ). https://doi.org/10.1145/581771.581773 . Inspected in arXiv:quant-ph/9804043v2 PDF (12 pp., SHA-256 `a76189210bce8578e89a27b7ab015d7023f78602e842cbf566a433a004c1fe7f`) on 2026-12-07 UTC: Section 1 Definition 1.1 & remarks on `2 ↦ 1` (`0.85`) and Chuang's `3 ↦ 1` (`≈ 0.79`) single-qubit encodings (pp. 1–2), Section 3 Lemma 3.1 (pp. 4–5, explicit `2 ↦ 1` single-qubit encoding with success probability `cos²(π/8)`), Lemma 3.2 (p. 5, classical `2 ↦ 1` worst-case bound), and Section 5.2 Claim 5.1 (pp. 9–10, QFA-to-QRAC lower-bound reduction).
JACM journal pagination was not inspected locally.
Cited by [QRACApplications.lean](../CslibFrontier/Foundations/Quantum/DensityMatrix/QRACApplications.lean).

<a id="amelootnevenvandenbussche2011"></a>
## amelootnevenvandenbussche2011

Tom J. Ameloot, Frank Neven, and Jan Van den Bussche.
"Relational Transducers for Declarative Networking."
*Proceedings of the 30th ACM SIGMOD-SIGACT-SIGART Symposium on Principles of Database Systems (PODS 2011)*, 283–292, 2011 (extended journal version in *Journal of the ACM* 60(2), Article 15, 2013, https://doi.org/10.1145/2450142.2450151). https://doi.org/10.1145/1989284.1989321 ; open preprint arXiv:1012.2858v1 (13 December 2010), https://arxiv.org/pdf/1012.2858 . Checked in arXiv:1012.2858v1 (12 PDF pp., SHA-256 `f6b994171ee9524c703c44ba70d6de9d65b64cf4f3787a1964f28c94925fd564`) on 2026-11-22 UTC: Section 2.1 (p. 3: cumulative inflationary `out` relations of relational transducers), Section 3 (pp. 3–4: transducer networks `(N, P)`, asynchronous configuration runs, `out(rho)` union over transitions, eventual delivery, and `N` implementing `Q`), Section 4 (pp. 4–6: delivery-preserving runs, horizontal partitions `H`, coordination-free executions `CF(N, H)`, and Example 2 on p. 5 showing single-node networks `|V| = 1` are trivially coordination-free for every query), Section 5 (pp. 6–8: oblivious transducers ignoring `All` and `Id`, Example 9 on p. 7 for disjunctive nonemptiness of `A` or `B`, Example 10 on p. 7 showing emptiness requires `Id` and `All`, and Proposition 11 on pp. 7–8), and Section 6 (p. 8: Theorem 12 proving `Q` is definable by a coordination-free transducer network on all networks iff `Q` is monotone via a two-node `{u, v}` isolated-prefix horizontal-partition argument, and Corollary 13).
Proceedings and journal pagination come from DOI metadata; internal page locators follow arXiv:1012.2858v1.
[CRDT/Monotonicity.lean](../CslibFrontier/Computability/Distributed/CRDT/Monotonicity.lean) formalizes a **semilattice irrevocable-emission and preorder-observation step** toward [#7502](https://github.com/cslib-community/cslib-frontier/issues/7502) (`semilatticeCoordinationFreeConsistent_iff_monotone`, `semilatticeObservableConsistent_iff_monotone`, `semilatticeCoordinationFreeConsistent_of_subsingleton`, and positive/negative CRDT query instantiations), adapting the two-replica split-brain argument of Theorem 12 to `SemilatticeSup S` states while leaving full relational transducer networks, network-awareness (`All`, `Id`), and `FO`+`while` / Dedalus characterizations (Sections 7–8, Theorems 6, 16, and 18) open in [#7502](https://github.com/cslib-community/cslib-frontier/issues/7502).

<a id="andersonmoorenagarajaozment07"></a>
## andersonmoorenagarajaozment07

Ross Anderson, Tyler Moore, Shishir Nagaraja and Andy Ozment.
"Incentives and Information Security."
Chapter 25 of Noam Nisan, Tim Roughgarden, Éva Tardos and Vijay V. Vazirani (eds.), *Algorithmic Game Theory*, Cambridge University Press, 2007, 633–650. https://doi.org/10.1017/CBO9780511800481.027 ; author-hosted CUP page proofs (23 May 2007, 18 PDF pp., proof pp. 631–647 plus blank p. 18): https://www.cl.cam.ac.uk/archive/rja14/Papers/book-chapter-agt-1.pdf . In the published 2007 Cambridge University Press book, §25.2 ("Misaligned Incentives") and §25.2.1 ("Applications of Game Theory", printed p. 635; proof p. 633 / PDF p. 3 in the 23 May 2007 author-hosted page proofs, where proof p. 634 begins §25.2.2 "Network Effects and Deployment") provide a three-paragraph qualitative prose survey motivating the three Hirshleifer/Varian effort-aggregation models ([varian04](#varian04): total effort, weakest link, and best shot, together with opposite group-size comparative statics) and the Kunreuther–Heal interdependent security model ([kunreutherheal03](#kunreutherheal03), [healkunreuther07](#healkunreuther07): binary protection investment under peer contagion and tipping/cascading adoption).
Cited as chapter survey motivation by [Security/SystemReliability.lean](../CslibFrontier/GameTheory/Security/SystemReliability.lean) and [Security/Interdependent.lean](../CslibFrontier/GameTheory/Security/Interdependent.lean) (part of [#7789](https://github.com/cslib-community/cslib-frontier/issues/7789)), whose formal definitions and theorems follow [varian04](#varian04), [kunreutherheal03](#kunreutherheal03), and [healkunreuther07](#healkunreuther07).
Checked firsthand on 2026-11-29 against the 2007 Cambridge University Press book PDF (SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed pp. 640–643 = PDF pp. 661–664) for §25.4.1–§25.4.2 Equations (25.1)–(25.11) (Red–Blue node utility, systemwide ratios, discretionary dominance, expected censorship utility, linear survival, optimal defense budgets `t_d` and `t_s`, positivity threshold, and aggregate censorship-cost dominance), formalized in [Security/CensorshipResistance.lean](../CslibFrontier/GameTheory/Security/CensorshipResistance.lean), noting the printed p. 642 typo in Eq. (25.10) (`2 U_i(r_c, b_c) < U_i(r_c, b_c)` for `2 U_i(r_c, b_c) < U_i(r_s, b_s)`), the convex sign reversal in Eq. (25.9) when `U_i(r_s, b_s) < U_i(r_c, b_c)`, and the boundary equality cases after Eq. (25.11) on p. 643.
Checked firsthand on 2026-11-29 against the 2007 Cambridge University Press book PDF (SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed pp. 636–638 = PDF pp. 657–659) for §25.2.2 (p. 636: network-effects bootstrapping barriers and SSH/IPsec/fax intraorganizational deployment, formalized in [Security/ProtocolAdoption.lean](../CslibFrontier/GameTheory/Security/ProtocolAdoption.lean)), §25.3.1 (pp. 636–637: three-regime hidden-action attack deterrence and deductible contracts), and §25.3.2 (p. 638: Akerlof 50-good / 50-lemon adverse-selection unraveling), formalized in [Security/AdverseSelection.lean](../CslibFrontier/GameTheory/Security/AdverseSelection.lean).
§25.5 (complex networks and topology) remains open in [#7789](https://github.com/cslib-community/cslib-frontier/issues/7789).

<a id="andoniindyk08"></a>
## andoniindyk08

Alexandr Andoni, Piotr Indyk.
“Near-Optimal Hashing Algorithms for Approximate Nearest Neighbor in High Dimensions.”
*Communications of the ACM* 51(1), 117–122, 2008. https://doi.org/10.1145/1327452.1327494 . Inspected in the author-hosted copy (https://people.csail.mit.edu/indyk/p117-andoni.pdf).
Section 2.4, "Strategy 1", p. 119, states: "It is shown in [25, 19] that the first strategy, with L′ = 3L, yields a solution to the randomized c-approximate R-near neighbor problem".
Here [25] is Indyk–Motwani, STOC 1998 ([indykmotwani98](#indykmotwani98)), and [19] is Gionis–Indyk–Motwani, "Similarity search in high dimensions via hashing", VLDB 1999.
The same page takes `L = Θ(n^ρ)` with `ρ = ln(1/P₁)/ln(1/P₂)`.
Cited as an exposition of the rule that stops the LSH query after `3L` candidates; the rule itself is credited to [25, 19].

<a id="andre2011"></a>
## andre2011

Yves André.
"On nef and semistable hermitian lattices, and their behaviour under tensor product."
*Tohoku Mathematical Journal* (Series 2) 63(4), 629–649, 2011 (bibliography key `Andre2011`). https://doi.org/10.2748/tmj/1325886284 (published journal PDF, 21 pp., printed pp. 629–649 with `PDF page = printed page - 628`, 235,262 bytes, SHA-256 `5253dc2ee6db3ca6f24e7295947f7d4d15b17c213b11de005e5055168575c3a8`, received 11 Mar 2010, revised 11 Aug 2010); preprint arXiv:1008.1553v1 [math.NT], https://arxiv.org/pdf/1008.1553v1.pdf (27 pp., 298,557 bytes, SHA-256 `18d319fc149bc750337e73a81d3c2b8012ea246f03ebcf2665978e54275fc176`, also checked).
Checked firsthand against the published *Tohoku Math.
J.* PDF on 2026-12-18 UTC: §0.2 (p. 630, Euclidean lattice degree `deĝ Ē = -log vol Ē`, slope `μ`, maximal slope `μ_max`, semistability, duals, and slope filtration), §0.3 (pp. 630–631, eq. (1) p. 630 `μ(Ē₁ ⊗ Ē₂) = μ(Ē₁) + μ(Ē₂)`, Conjecture 0.1 eq. (2) p. 631 stating Bost's conjecture `μ_max(Ē₁ ⊗ Ē₂) = μ_max(Ē₁) + μ_max(Ē₂)` and attributing it in fn. 1 to Bost's July 1997 Oberwolfach talk, noting equivalence with tensor-product preservation of semistability, and Proposition 0.2 eq. (3) p. 631 giving the `(1 / 2) log rk(Ē₁ ⊗ Ē₂)` upper bound), Theorem 0.4 (p. 632 eq. (5), proved §3.4 p. 638, `[K : ℚ] / 2 log rk(Ē₁ ⊗ Ē₂)` bound for Hermitian `o_K`-lattices), §1.1–1.2 (pp. 633–634, proto-abelian category of Euclidean lattices, Hilbert–Schmidt vs operator norm, rank-1 sublattice bound `vol L̄ ≥ 1`, and Remark 1.1 pp. 634–635 Hermite-constant bound `μ(Ē) ≤ (1 / 2) log γ_r`), §3.1 (p. 636, `Alt^p Ē` inner product `⟨v₁ ∧ ⋯ ∧ v_p, w₁ ∧ ⋯ ∧ w_p⟩ = det(⟨vᵢ, w_j⟩)` and eqs. (11)–(12)), §3.5 Question (1) (p. 638, asking whether alternate powers of a semistable Hermitian lattice are semistable and noting that `Alt^2(Ē₁ ⊥ Ē₂)` splits isomorphically as `Alt^2 Ē₁ ⊥ Ē₁ ⊗ Ē₂ ⊥ Alt^2(Ē₂)` so a positive answer implies Bost's conjecture), and §5.1 Lemma 5.1 (p. 643 eq. (24), `ν(M₁ ⊗ M₂) ≤ μ_max(M₁) + μ_max(M₂)`).
Note that in arXiv:1008.1553v1 (pp. 1–27), published Theorem 0.4 is numbered Theorem 0.5 (p. 5), §3.5 Question 1 (p. 12) also asks about symmetric powers, and an additional Proposition 0.6 claiming a counterexample to `nef ⊗ nef` being nef was relaxed in the published version to an expectation (§4.3, p. 641).
The paper cites [deshalitparzanchevski2012](#deshalitparzanchevski2012) (as its 2006 preprint `[12]`) and Zannier (fn. 2, p. 631) for rank-`≤ 3` sublattice results; it does not prove the exact `(2, 2)` or `(2, 3)` tensor cases or low-rank exterior-square cases itself.
Cited in [TensorProduct.lean](../CslibFrontier/Foundations/Analysis/Lattice/TensorProduct.lean), [TensorProductRankTwo.lean](../CslibFrontier/Foundations/Analysis/Lattice/TensorProductRankTwo.lean), [BostLowRank.lean](../CslibFrontier/Foundations/Analysis/Lattice/BostLowRank.lean) (Conjecture 0.1 eq. (2), Proposition 0.2 eq. (3)), [BostTwoThree.lean](../CslibFrontier/Foundations/Analysis/Lattice/BostTwoThree.lean) (Conjecture 0.1 eq. (2)), [ExteriorSquare.lean](../CslibFrontier/Foundations/Analysis/Lattice/ExteriorSquare.lean) (§3.1, §3.5 Question (1)), [ExteriorSquareKlein.lean](../CslibFrontier/Foundations/Analysis/Lattice/ExteriorSquareKlein.lean) (§3.1, §3.5 Question (1)), and [ExteriorSquareRankFour.lean](../CslibFrontier/Foundations/Analysis/Lattice/ExteriorSquareRankFour.lean) (§3.1, §3.5 Question (1)).

<a id="andreev1989"></a>
## andreev1989

A. E. Andreev.
"On the Complexity of the Realization of Partial Boolean Functions by Circuits of Functional Elements" (in Russian).
*Diskretnaya Matematika* 1(4), 36–45, 1989 (English translation in *Discrete Mathematics and Applications* 1(3), 251–261, 1991). https://www.mathnet.ru/eng/dm939 . The library's key is `Andreev1989`.
Bibliographic data and abstract summary were checked via search-indexed Math-Net.Ru records (`https://www.mathnet.ru/eng/dm939`) on 2026-12-01 UTC (direct HTTP requests to `mathnet.ru` returned HTTP 403 / JavaScript-gated responses, and neither the 1989 Russian article nor the 1991 English translation was inspected directly), so no internal theorem number or page locator is claimed (`unverified`).
According to the Math-Net record and [jukna2012](#jukna2012) (§1.4.2, equation (1.7), printed p. 27), the paper establishes the asymptotically optimal upper bound `ρ(B) m / log₂ m + O(n)` for realizing partial Boolean functions of `n` variables defined on `m` inputs by circuits over a complete non-degenerate weighted basis `B` of reduced weight `ρ(B)`.
[PartialSynthesis.lean](../CslibFrontier/Computability/Circuit/Boolean/PartialSynthesis.lean) formalizes the unweighted De Morgan basis specialization (`ρ = 1`) as `Cslib.Circuits.Boolean.PartialSynthesis.eventually_complexityOn_le` and `Cslib.Circuits.Boolean.PartialSynthesis.complexityOn_le` (registered in [Entries/PartialSynthesis.lean](../CslibFrontierResults/Entries/PartialSynthesis.lean)); neither general weighted bases nor any number-of-ones refinement is claimed.

<a id="andreevclementirolim1998"></a>
## andreevclementirolim1998

Alexander E. Andreev, Andrea E. F. Clementi and José D. P. Rolim.
"A New General Derandomization Method."
*Journal of the ACM* 45(1), 179–213, 1998 (bibliography key `AndreevClementiRolim1998`). https://doi.org/10.1145/273865.273873 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem or page locators are claimed.
Cited in [TargetedHSGRefutation.lean](../CslibFrontier/Computability/Complexity/Classes/BPP/TargetedHSGRefutation.lean) for using hitting-set generators together with Lautemann's shift-covering argument to derandomize two-sided-error probabilistic computation (`PromiseBPP ⊆ PromiseP`).

<a id="andrews2021"></a>
## andrews2021

George E. Andrews.
"Partition Identities for Two-Color Partitions."
*Hardy-Ramanujan Journal* 44, 74–80, 2021 (published online 9 January 2022). https://doi.org/10.46298/hrj.2022.8929 ; open-access copy https://hrj.episciences.org/8929 . Read on 2026-12-03 in the episciences PDF (https://hrj.episciences.org/8929/pdf, text extracted with `pdftotext`) during AI-assisted preparation of the formalization.
An outside agent source check (reviewer-codex-edemaine, https://github.com/cslib-community/cslib-frontier/pull/11355#pullrequestreview-6207498701) compared eq. (3.6) on p. 76 and the Conjecture on p. 80 with the Lean statements.
§3, p. 76, eq. (3.6): the generating function `∑_{n ≥ 0} (−q; q)_n q^{n²} / (q; q)_n` of basis partitions, attributed there to Nolan, Savage and Wilf ([nolansavagewilf1998](#nolansavagewilf1998)); the paper credits basis partitions to Hansraj Gupta and does not state their definition.
§6, p. 79: `B(n)` is the number of basis partitions of `n` and `p_k(n)` the number of partitions of `n` with no part divisible by `k`, and the paper asks whether `B(n)` and `p_3(n)` satisfy an inequality (OEIS A350636 cites this page).
§6, p. 80: the Conjecture, `p_3(n) ≥ B(n)` with strict inequality for `n > 3`, stated as `Nat.Partition.AndrewsConjecture` and proved as `Nat.Partition.andrewsConjecture` in [Andrews.lean](../CslibFrontier/Foundations/Combinatorics/Partition/Andrews.lean); the paper gives no proof, and the library's proof is original.
[Basis.lean](../CslibFrontier/Foundations/Combinatorics/Partition/Basis.lean) proves eq. (3.6) from the definition of basis partitions in [nolansavagewilf1998](#nolansavagewilf1998) as `Nat.Partition.hasSum_basisPartitions`.

<a id="andrewsaskeyroy1999"></a>
## andrewsaskeyroy1999

George E. Andrews, Richard Askey, and Ranjan Roy.
*Special Functions.*
Encyclopedia of Mathematics and its Applications 71, Cambridge University Press, 1999 (bibliography key `AndrewsAskeyRoy1999`, ISBN 978-0-521-62321-6).
For [Gegenbauer.lean](../CslibFrontier/Foundations/Data/Polynomial/Gegenbauer.lean), only bibliographic metadata (`references.bib`) was inspected locally and no internal theorem or page locators are claimed yet (tracked in #17961).
Cited in [Gegenbauer.lean](../CslibFrontier/Foundations/Data/Polynomial/Gegenbauer.lean) for the classical algebraic theory of Gegenbauer (ultraspherical) polynomials (`gegenbauer`, derivative and differential identities, Christoffel–Darboux formulas, and Jacobi matrices).

<a id="andrewswigderson2024"></a>
## andrewswigderson2024

Robert Andrews and Avi Wigderson.
"Constant-Depth Arithmetic Circuits for Linear Algebra Problems."
*2024 IEEE 65th Annual Symposium on Foundations of Computer Science (FOCS)*, 2367–2386, 2024; preprint arXiv:2404.10839 (bibliography key `AndrewsWigderson2024`). https://doi.org/10.1109/FOCS61266.2024.00138 . Bibliographic metadata checked via Crossref on 2026-12-10 UTC; the full text was not inspected locally in this pass and no internal theorem or page locators are claimed.
Cited in [SymmetricRootFormula.lean](../CslibFrontier/Computability/Circuit/Arithmetic/Factorization/SymmetricRootFormula.lean) for the constant-depth algebraic construction of symmetric polynomials of rational root evaluations (`awPhiPoly`, `awUniversalFormula`, `awGeneralFormula`, `awGeneralCircuit`).

<a id="angluin1980b"></a>
## angluin1980b

Dana Angluin.
"Local and Global Properties in Networks of Processors."
*Proceedings of the Twelfth Annual ACM Symposium on Theory of Computing (STOC 1980)*, 82–93, 1980. https://doi.org/10.1145/800141.804655 . The library's key is `Angluin1980b` (distinguished from `Angluin1980`).
Bibliographic metadata checked via DOI and search summaries on 2026-11-22 UTC; the conference proceedings PDF was not directly inspected, so internal theorem and page locators are not claimed.
[RingElection/Anonymous.lean](../CslibFrontier/Computability/Distributed/RingElection/Anonymous.lean) proves concrete oriented-ring rotational symmetry steps toward [#7200](https://github.com/cslib-community/cslib-frontier/issues/7200) (not the paper's general processor-network covering impossibility endpoints): synchronous-round rotational invariance (`AnonProtocol.not_electsUniqueLeader_sync_of_two_le`) and sequential FIFO wave uniformity (`AnonAsyncProtocol.exists_rotWave_trace_leaders_card_ne_one`) on `Fin n` for `2 ≤ n`, even when nodes know `n`.
[LocalGraph/Basic.lean](../CslibFrontier/Computability/Distributed/LocalGraph/Basic.lean) proves synchronous simple-graph `LOCAL` covering-map lift state invariance for both broadcast/multiset and port-numbered protocols (`BroadcastProtocol.state_eq_of_graphCovering`, `PortProtocol.state_eq_of_portCovering`, following the covering-map formulation verified against [Hirvonen and Suomela](#hirvonensuomela2020), §7.1–§7.3, Theorem 7.1, printed pp. 115–121) together with anonymous leader-election impossibility (`PortProtocol.not_electsUniqueLeader_of_portCovering`, `BroadcastProtocol.not_electsUniqueLeader_of_graphCovering`, instantiated on `C_6 -> C_3` via `BroadcastProtocol.not_electsUniqueLeader_cycleGraph_six` and `PortProtocol.not_electsUniqueLeader_cycleGraphPortNumbering_six`, bipartite double covers via `PortProtocol.not_electsUniqueLeader_bipartiteDoubleCover`, and symmetric `K_{3,3}` via `Por…212152 tokens truncated…meticNepomnjascii/CRT.lean](../CslibFrontier/Computability/Complexity/Classes/TimeSpace/ArithmeticNepomnjascii/CRT.lean), [TimeSpace/CountingHierarchyTime.lean](../CslibFrontier/Computability/Complexity/Classes/TimeSpace/CountingHierarchyTime.lean), and [Quantum/Basic.lean](../CslibFrontier/Computability/Complexity/Classes/TimeSpace/Quantum/Basic.lean).

<a id="varian04"></a>
## varian04

Hal R. Varian.
"System Reliability and Free Riding."
In L. Jean Camp and Stephen Lewis (eds.), *Economics of Information Security*, Advances in Information Security 12, Springer, 2004, 1–15. https://doi.org/10.1007/1-4020-8090-5_1 ; author-hosted manuscript (revised 30 November 2004, 16 PDF pp.): https://people.ischool.berkeley.edu/~hal/Papers/2004/reliability . Checked against that 16-page author-hosted PDF (chapter pagination 1–15 matches Springer metadata) on 2026-11-24 UTC: §2 (pp. 2–3: valuations `v_i`, unit effort costs `c_i`, reliability curve `P(F)`, and total-effort `∑ x_i`, weakest-link `min_i x_i`, and best-shot `max_i x_i` aggregators), §3.1 (p. 3: Fact 1 characterizing total-effort Nash equilibria via `sup_i x̂_i` with sub-champion free-riding), §3.2 (p. 4: Fact 2 characterizing the weakest-link constant-effort continuum `[0, min_i x̂_i]` for `|ι| ≥ 2` and Pareto dominance of `min_i x̂_i`), §3.3 (pp. 4–5: best-shot single-contributor champion and asymmetric "slacker" Nash equilibria), §4.1–§4.3 (pp. 5–7: eqs. (5)–(6), Fact 3 total-effort underprovision and wrong-agent theorem, and Fact 4 comparing weakest-link and total-effort social optima), §5 (p. 7: Fact 5 opposite group-size comparative statics), §6 (p. 8: Fact 7 identical-agent weakest-link efficiency), and §7.1–§7.2 (pp. 8–11: Fact 8 on p. 9 for Pigouvian failure fine in total effort and Fact 9 on p. 11 for negligence due-care rule in weakest link).
Formalized in `CostGame` minimization form (`val i * (1 - prob (agg x)) + unitCost i * x i`) over `x : ι → ℝ≥0` in [Security/SystemReliability.lean](../CslibFrontier/GameTheory/Security/SystemReliability.lean), including boundary corner `x̂_i = 0` (together with original `((∑ i, c_i) / c_min)` / `|ι|` robust Price-of-Anarchy bounds); §8 ("Sequential moves", pp. 11–13: §8.1 total effort, §8.2 best-effort and weakest-link, Fact 10 on p. 12, and Facts 11–12 on p. 13), §9 ("Adversaries", pp. 13–14), §10 ("Sum of efforts and weakest link", pp. 14–15), and §11 ("Future work", p. 15, noting imperfect information) remain open.

<a id="varian1974"></a>
## varian1974

Hal R. Varian.
"Equity, Envy, and Efficiency."
*Journal of Economic Theory* 9(1), 63–91, 1974 (library key `Varian1974`). https://doi.org/10.1016/0022-0531(74)90075-1 . Bibliographic metadata only; the journal PDF was not directly inspected, so no internal theorem, lemma or page locators are claimed.
Cited in [Welfare.lean](../CslibFrontier/GameTheory/Market/Welfare.lean) for Fisher-market equal-budget envy-freeness (`FisherMarket.IsEquilibrium.utility_le_of_budget_le`, `LinearFisherMarket.IsEquilibrium.envyFree_of_budget_eq`), budget-weighted envy-freeness (`LinearFisherMarket.IsEquilibrium.budget_mul_utility_le`), and proportional-share guarantees (`FisherMarket.IsEquilibrium.utility_budgetShare_supply_le`, `LinearFisherMarket.IsEquilibrium.proportional_share`), steps toward [#7789](https://github.com/cslib-community/cslib-frontier/issues/7789).

<a id="vaughan1977"></a>
## vaughan1977

R. C. Vaughan.
"Sommes trigonométriques sur les nombres premiers."
*Comptes Rendus Hebdomadaires des Séances de l'Académie des Sciences.
Série A* 285(16), 981–983, 1977 (bibliography key `Vaughan1977`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal section or theorem numbers are attributed here.
Cited in [VaughanIdentity.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity.lean), [Convolution.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/Convolution.lean), [Bilinear.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/Bilinear.lean), and [ExponentialSums.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/ExponentialSums.lean) as background for Vaughan's identity for `Λ` and Type I/II exponential-sum bounds (`vaughan_vonMangoldt_eq`, `norm_sum_vonMangoldt_fourierChar_le`), foundational steps tracked in [#17963](https://github.com/cslib-community/cslib-frontier/issues/17963).

<a id="vaughan1997"></a>
## vaughan1997

R. C. Vaughan.
*The Hardy–Littlewood Method*, 2nd edition, Cambridge Tracts in Mathematics 125, Cambridge University Press, 1997 (bibliography key `Vaughan1997`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal section or theorem numbers are attributed here.
Cited in [VaughanIdentity.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity.lean), [Convolution.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/Convolution.lean), [Bilinear.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/Bilinear.lean), and [ExponentialSums.lean](../CslibFrontier/Foundations/NumberTheory/VaughanIdentity/ExponentialSums.lean) as background for Vaughan's identity and circle-method minor-arc exponential-sum bounds over primes (`vaughan_vonMangoldt_eq`, `norm_sum_vonMangoldt_fourierChar_le`), foundational steps tracked in [#17963](https://github.com/cslib-community/cslib-frontier/issues/17963).

<a id="vavasisye1996"></a>
## vavasisye1996

Stephen A. Vavasis and Yinyu Ye.
"A primal-dual interior point method whose running time depends only on the constraint matrix."
*Mathematical Programming* 74(1), 79–120, 1996. https://doi.org/10.1007/BF02592148 (bibliography key `VavasisYe1996`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally and no internal theorem locators are asserted.
Cited as background context (unformalized layered least-squares extension) in [Foundations/LinearAlgebra/Matrix/CircuitImbalance.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/CircuitImbalance.lean) and [Algorithms/WordRAM/LinearProgramming/CircuitImbalance.lean](../CslibFrontier/Algorithms/WordRAM/LinearProgramming/CircuitImbalance.lean).

<a id="vazirani2007"></a>
## vazirani2007

Vijay V. Vazirani.
"Combinatorial Algorithms for Market Equilibria."
Chapter 5 of Noam Nisan, Tim Roughgarden, Éva Tardos and Vijay V. Vazirani (eds.), *Algorithmic Game Theory*, Cambridge University Press, 2007, pp. 103–134. https://doi.org/10.1017/CBO9780511800481.007 . Key `Vazirani2007`.
Checked in same-fleet review on 2026-11-24 against the 2007 CUP book text (`ch05.txt`): Section 5.1 (pp. 103–104, Fisher market model), Section 5.2 (pp. 105–107: Eisenberg–Gale convex program `(5.1)`, KKT conditions `(i)`–`(iv)` on p. 106, bang-per-buck characterization, and Theorem 5.1 parts 1–3 on p. 107 — note `"If each good has a potential buyer"` is stated explicitly while positive budgets/supplies and buyer nonsatiation are left implicit in `IsNonDegenerate`), and Section 5.11 (p. 122, linear Arrow–Debreu exchange market background; note §5.11's `(m + 1)`-agent, `(n + 1)`-good money reduction is distinct from the same-`(I, G)` proportional-endowment embedding in `toExchangeMarket`).
Checked by implementation worker on 2026-11-28 against the 2007 CUP book PDF (`nrtv-2007.pdf`, printed pp. 107–121 = PDF pp. 128–142): Section 5.2 (Theorem 5.1 part 4 on pp. 107–108, polynomial-bit rationality of rational equilibria), Section 5.3 (pp. 108–109: equality subgraph, money-flow network `N(p)`, and Lemma 5.2 on p. 109), Section 5.6 (p. 111: tight sets, the Invariant, and Lemma 5.3), Section 5.7 (pp. 111–115: balanced flows, Lemma 5.4 on p. 112 — noting the book prints "strictly concave" where strictly convex is meant — Theorem 5.5 on pp. 112–113, and Section 5.7.1 divide-and-conquer algorithm with Lemmas 5.6–5.7 and Theorem 5.8 on pp. 113–115), Section 5.8 (pp. 115–117: price initialization, unique maximal tight set, active subgraph, Events 1 and 2 — noting p. 116 writes Case 1 of Section 5.7.1 where zero surplus is meant and assumes buyers outside `H` immediately drop edges to `J` despite possible zero-spending buyers), Section 5.9 (pp. 117–118: Lemmas 5.9–5.11 finding `(x*, S*)` in at most `|A|` max-flow calls), and Section 5.10 (pp. 118–121: Lemma 5.12 denominator bound `≤ n U^n`, Lemma 5.13 price gap `≥ 1/Δ^2` — noting the printed typo `r ≤ Δ` for `s ≤ Δ` on p. 119 — Lemmas 5.14–5.21, and Theorem 5.22 max-flow complexity bound with explicit `m = |B|` and `n = |A|`).
Formalized in [EisenbergGale.lean](../CslibFrontier/GameTheory/Market/EisenbergGale.lean) (Section 5.2, Program `(5.1)`, and Theorem 5.1 parts 1–3), [BalancedFlow.lean](../CslibFrontier/GameTheory/Market/BalancedFlow.lean) (Sections 5.3, 5.6, 5.7, 5.9, Lemma 5.12, and Theorem 5.1 part 4), and [DPSVAlgorithm.lean](../CslibFrontier/GameTheory/Market/DPSVAlgorithm.lean) (Sections 5.8 and 5.10, Lemmas 5.13–5.21, and Theorem 5.22).
Held for outside-authoring-fleet primary-source review.
Checked firsthand on 2026-11-28 UTC against the university-hosted 2007 CUP book PDF (SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`): Section 5.13 (p. 125, Eq. (5.2) proportional fairness convex program, single-route specialization cited by [NetworkUtilityMax.lean](../CslibFrontier/GameTheory/ResourceAllocation/NetworkUtilityMax.lean)).
Checked firsthand on 2026-11-29 UTC against the 2007 CUP book PDF (`nrtv-2007.pdf`, SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed pp. 121–124 = PDF pp. 142–145): Section 5.11 (pp. 121–122, `(m + 1)`-agent, `(n + 1)`-good money-good reduction from linear Fisher to linear Arrow–Debreu exchange markets; noting printed typo `a_i = ∑_{j=1}^m e_{ij}` for `n` goods on p. 122) and Section 5.12 (pp. 122–124, Garg–Kapoor `(1 + ε)`-auction algorithm: Lemmas 5.23–5.25 and Theorem 5.26; noting p. 122 writes `u_min, u_max` while p. 124 writes `v_min, v_max`, and the exact post-raise price bound is `p_max ≤ (1 + ε) · v_max / v_min`).
Formalized in [Auction.lean](../CslibFrontier/GameTheory/Market/Auction.lean).

Checked firsthand on 2026-11-29 UTC against the 2007 CUP book PDF (`nrtv-2007.pdf`, SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed p. 133 = PDF p. 154): Exercise 5.1 (asks for a strongly polynomial algorithm for `0/1` linear Fisher markets).
[ZeroOneFisher.lean](../CslibFrontier/GameTheory/Market/ZeroOneFisher.lean) proves a step: a program using at most `n (n + 1) / 2 + 1 = O(n²)` max-flow queries, without a running-time bound (open under [#7789](https://github.com/cslib-community/cslib-frontier/issues/7789)).

Checked firsthand on 2026-11-29 UTC against the 2007 CUP book PDF (`nrtv-2007.pdf`, SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed pp. 133–134 = PDF pp. 154–155): Exercises 5.3–5.5 (spending-constraint utilities for Fisher's model, greedy optimal bundle algorithm, max-flow equilibrium price test and allocation, uniqueness of spending-constraint equilibrium prices, and fixed-point characterization `p = p'` of separable piecewise-linear concave Fisher market equilibria; noting the printed typo `p_{ij}` for `p_j` in Exercise 5.5 on p. 133).
Formalized in [SpendingConstraint.lean](../CslibFrontier/GameTheory/Market/SpendingConstraint.lean).

<a id="venkateswaran1991"></a>
## venkateswaran1991

H. Venkateswaran.
"Properties that Characterize LOGCFL."
*Journal of Computer and System Sciences* 43(2), 380–404, 1991 (bibliography key `Venkateswaran1991`). https://doi.org/10.1016/0022-0000(91)90020-6 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass.
Cited in [LogCFL.lean](../CslibFrontier/Computability/Circuit/Boolean/UniformNC/LogCFL.lean) and [VenkateswaranSAC1.lean](../CslibFrontier/Computability/Circuit/Boolean/UniformNC/VenkateswaranSAC1.lean) for the exact characterization `LogCFL = L`-uniform `SAC¹`.

<a id="venkov2001"></a>
## venkov2001

Boris Venkov.
"Réseaux et designs sphériques."
In Jacques Martinet (ed.), *Réseaux euclidiens, designs sphériques et formes modulaires*, *Monographies de L'Enseignement Mathématique* 37, 10–86, L'Enseignement Mathématique, Geneva, 2001 (ISBN 978-2-940264-02-5; bibliography key `Venkov2001`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem locators are attributed here.
Cited in [RademacherShellAveraging.lean](../CslibFrontier/Foundations/Geometry/Euclidean/RademacherShellAveraging.lean) and [ClassicalSphericalDesigns.lean](../CslibFrontier/Foundations/Analysis/Lattice/ClassicalSphericalDesigns.lean) for the spherical `t`-design theory of norm shells in `D₄` and `E₈`, in [TupleShellAveraging.lean](../CslibFrontier/Foundations/Geometry/Euclidean/TupleShellAveraging.lean) for general spherical `t`-design background, and as an intermediate step in [ExtremalSphericalDesigns.lean](../CslibFrontier/Foundations/Analysis/Lattice/ExtremalSphericalDesigns.lean) and [LeechSphericalDesign.lean](../CslibFrontier/Foundations/Analysis/Lattice/LeechSphericalDesign.lean) for the explicit scaled minimal-vector configurations (`√2 · BW₁₆` and `√8 · Λ₂₄`) without `IsZLattice`, `ZLattice.minimum`, all-shell, or extremality proofs (tracked in `#17876`).

<a id="vershynin2012"></a>
## vershynin2012

Roman Vershynin.
"Introduction to the non-asymptotic analysis of random matrices."
Chapter 5 of Yonina C. Eldar and Gitta Kutyniok (eds.), *Compressed Sensing: Theory and Applications*, Cambridge University Press, 2012, pp. 210–268 (bibliography key `Vershynin2012`). https://arxiv.org/abs/1011.3027 . Checked firsthand against the `arXiv:1011.3027v7` author manuscript PDF (61 pages, SHA-256 `4e8c5b3684f9d0ae41f749ec773166624ed1c847e8c1a74d6959f423e584d8ca`): Lemma 5.2 (p. 8, covering numbers of the sphere), Lemma 5.3 (p. 8, computing the operator norm on a net), Lemma 5.4 (pp. 8–9, quadratic form on a net; noting the printed condition `ε ∈ [0, 1)` where `ε < 1/2` is required), Lemma 5.5 and Definition 5.7 (pp. 9–11, sub-Gaussian equivalences `(1) ↔ (3)` and `(3) ↔ (4)` with zero mean vs `ψ₂` moment-growth norm and Lemma 5.5(3) `exp((X/K)^2)` scale), centered-square special cases of Lemma 5.15 and Corollary 5.17 (pp. 14–15), Definition 5.19 and Example 5.21(3) (pp. 15–16, isotropy of independent centered unit-variance coordinates), Definition 5.22 and Lemma 5.24 (p. 17, sub-Gaussian random vectors and independent-coordinate product vectors), Lemma 5.36 (p. 22, approximate isometries), Theorem 5.39 (pp. 23–25, eqs. `(5.22)`–`(5.23)`), Remark 5.40 (p. 25, eqs. `(5.25)`–`(5.26)`), and Section 5.4.3 / footnote 20, Corollary 5.50, and Remark 5.51 (p. 31, raw second-moment sample complexity and its multiplicative consequence).
Formalized in [FiniteNet.lean](../CslibFrontier/Foundations/Analysis/Normed/FiniteNet.lean) (Lemmas 5.2–5.4), [ApproximateIsometry.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/ApproximateIsometry.lean) (matrix Lemmas 5.3–5.4 and Lemma 5.36), [SubGaussianPsi2.lean](../CslibFrontier/Foundations/Probability/SubGaussianPsi2.lean) (Lemma 5.5 `(1) ↔ (3)` and `(3) ↔ (4)` with zero mean, centered-square Lemma 5.15 and Corollary 5.17, Example 5.21(3), and Lemma 5.24), and [SubGaussianMatrix.lean](../CslibFrontier/Foundations/Probability/RandomMatrix/SubGaussianMatrix.lean) (Theorem 5.39, Remark 5.40, Section 5.4.3 / footnote 20, Corollary 5.50, and Remark 5.51).

<a id="vetta02"></a>
## vetta02

Adrian Vetta.
"Nash Equilibria in Competitive Societies, with Applications to Facility Location, Traffic Routing and Auctions."
*43rd Annual IEEE Symposium on Foundations of Computer Science (FOCS 2002)*, 416–425, IEEE, 2002 (bibliography key `Vetta2002`). https://doi.org/10.1109/SFCS.2002.1181966 . Bibliographic metadata from `references.bib` and the Chapter 19 bibliography of [Tardos and Wexler](#tardoswexler07) (p. 513); the full text was not inspected firsthand, so no internal section or theorem locator in this paper is claimed (`unverified` in [Entries/UtilityGame.lean](../CslibFrontierResults/Entries/UtilityGame.lean)).
Cited via [Tardos and Wexler](#tardoswexler07), §19.4 and §19.5.3 (pp. 502–505, 511), for competitive facility location, valid and basic utility games, and the price-of-anarchy bound of `2` for pure and mixed Nash equilibria in monotone utility games ([UtilityGame/Basic.lean](../CslibFrontier/GameTheory/UtilityGame/Basic.lean), [UtilityGame/CompetitiveFacilityLocation.lean](../CslibFrontier/GameTheory/UtilityGame/CompetitiveFacilityLocation.lean)).

<a id="vinogradov1918"></a>
## vinogradov1918

I. M. Vinogradov.
"Sur la distribution des résidus et des non-résidus des puissances."
*Zhurnal Fiziko-Matematicheskogo Obshchestva pri Permskom Universitete* 1, pp. 94–98, 1918 (bibliography key `Vinogradov1918`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass, so no internal theorem or page locators are asserted.
Cited by [PolyaVinogradov.lean](../CslibFrontier/Foundations/NumberTheory/PolyaVinogradov.lean) as a topic-level supporting reference for explicit `O(√p log p)` character-sum bounds on prime moduli (intermediate steps tracked under `#17957` pending primary-source verification and `CslibFrontierResults/` registration; journal volume/issue pagination unverified against the original).

<a id="vocking07"></a>
## vocking07

Berthold Vöcking.
"Selfish Load Balancing."
Chapter 20 of Noam Nisan, Tim Roughgarden, Éva Tardos and Vijay V. Vazirani (eds.), *Algorithmic Game Theory*, Cambridge University Press, 2007, 517–542 (ISBN 978-0-521-87282-9; bibliography key `Vocking2007`). https://doi.org/10.1017/CBO9780511800481.022 . Checked on 2026-11-29 against the 2007 Cambridge University Press book PDF (SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, printed pp. 517–542, PDF pp. 538–563) for: §20.1.1 (pp. 518–520: KP load-balancing model, Eq. (20.1), Proposition 20.1 mixed NE characterization, Proposition 20.2 pure NE characterization, Proposition 20.3 pure NE existence via lexicographic descent on sorted loads and `PoS = 1`), §20.1.2 (pp. 520–521, Figure 20.1: four-task `{2, 2, 1, 1}` instance on two identical machines with `opt = 3`, worst pure NE `4`, and uniform mixed NE `17 / 4 = 4.25`), §20.1.3 (pp. 521–522: Definition 20.4 price of anarchy), §20.2.1 (pp. 522–523: Theorem 20.5 identical-machine pure PoA `2 - 2 / (m + 1)`), §20.2.2 (pp. 523–524: Theorem 20.6 `≤ n`-step max-weight best-response convergence on identical machines), §20.3.1 (pp. 524–528: Theorem 20.7 uniformly related pure PoA `O(log m / log log m)`, Lemma 20.8 prefix-list inclusion `A(i) ∈ L_{k+1} → A*(i) ∈ L_k`, and Theorem 20.9 matching `Ω(log m / log log m)` lower bound with `n ≤ m` tasks), §20.3.2 (pp. 528–529: Theorem 20.10 LPT computes a pure NE on uniformly related machines), §20.4.1 (pp. 529–531: Proposition 20.11 general `(n, m)` balls-into-bins expected maximum occupancy `Θ(ln m / ln(1 + (m / n) ln m))`, Theorem 20.12 `Ω(log m / log log m)` identical-machine mixed PoA lower bound, and the Fischer–Vöcking `m = 2^(2k)` counterexample to the Fully Mixed Nash Equilibrium Conjecture), §20.4.2 (pp. 531–533: Theorem 20.13 `O(log m / log log m)` identical-machine mixed PoA upper bound and Lemma 20.14 weighted Chernoff bound), §20.5 (pp. 533–537: Theorem 20.15 `O(log m / log log log m)` uniformly related mixed PoA upper bound, Lemma 20.16 speed doubling `s(k + 2) ≥ 2 s(k)`, Lemma 20.17 `w_i ≤ 12 s_j` on `0 < p_i^j < 1 / 4`, and Theorem 20.18 matching `Ω(log m / log log log m)` lower bound with `n ≤ m` tasks), and Exercises 20.1–20.6 (p. 542: 3-task 2-machine optimality, `2m`-task tight Finn–Horowitz family, golden-ratio 2-machine related pure PoA, 2-unit-task `(1 / 2, 2)` fully mixed window, uniqueness of fully mixed NE requiring `|ι| ≠ 1` and `w_i > 0`, and bounded-weight pure `< (1 + α) OPT` and mixed `O(OPT)` PoA).
Formalized across `CslibFrontier/GameTheory/LoadBalancing/` (`Basic`, `PureNash`, `PurePoA`, `RelatedPureLower`, `MixedNash`, `MixedPoA`, `BallsIntoBins`, `GeneralBallsIntoBins`, `UtilitarianAndFMNE`, `RelatedMixedPoA`, `RelatedMixedLower`).

<a id="voleact26"></a>
## voleact26

Tianyu Zhang, Christopher Patton and Samuel Schlesinger.
*VOLE-ACT* (`VOLEACT2026`), design draft at [revision 8869b7255d8f595da79ab4e2edddb364c830978d](https://github.com/Moderation-of-unLinkable-Endorsements/internet-drafts/blob/8869b7255d8f595da79ab4e2edddb364c830978d/draft-authors-mole-vole-act.md).
Read on 2026-11-21: Overview, Tag, Spending, MQ zero-opening scaling forgery, and Proof status.
The formalization factors the target as `Tag(Com(nf, ctx, t, r), x)`, proves extracted-state credit accounting, and implements an original semantic-freshness-to-target-forgery-or-binding-witness reduction.
The source explicitly leaves the structured-target hardness argument and full protocol reductions open.
The scaling lemmas cover the abstract vector equations and the fixed-zero-opening obstruction from a nonzero tail, not byte-encoded balance totals or security of the corrected MQ construction.
Re-read on 2026-11-24: Overview, Parameters / Tag, Initial Issuance (Issue Request and Issue Response), Spending (Spend Request and Spend Response, including checks V1–V4 and the per-key, per-context nullifier records) and Proof status, for `AnonymousToken.Conservation`.
That module proves an original extracted-model credit-conservation reduction step for single-issuer VOLE-ACT: an order-independent accounting bound over request transcripts, an adaptive game bounded by the target EUF-CMA success of `targetForger` plus a target-collision term, and, for `tag = Prod.mk`, a bound on that term by the binding of a keyless commitment scheme.
The draft states no security game or theorem for this property, and the module claims none for the unextracted protocol.
Re-read on 2026-11-25 for `AnonymousToken.ACTMQ`: Instantiations / VOLE-ACT-MQ (`#mq-commitment`, `#mq-com`, `#mq-tag`), Spending `(V4)` `< 2^(8*L)` range checks (`#spending`), Security Considerations (`#mq-zero-opening-forgery`), and Proof status (`#proof-status`).
That module defines the concrete `clawExperiment` and `gCollisionExperiment` games, enforces `(V4)` note range bounds (`NoteInRange`, `actMQConservationExperiment`) so `Set.InjOn actEmbed` instantiates over finite fields, proves structural `G`-collision and zero-opening scaling bounds/obstructions, and keeps all results concrete-game-only; [ACTMQPolyTime.lean](../CslibFrontier/Crypto/Protocols/AnonymousToken/ACTMQPolyTime.lean) later certifies its reductions in uniform strict PPT / oracle-PPT and derives asymptotic credit conservation conditional on `WordStructuredClawUnforgeable` and `CollisionResistantFor`.
Re-read on 2026-11-25: Protocol Specification / Initial Issuance (`IssueRequest`, `IssueResponse`, witness `(nf, r)`, `T_init > 0`), Spending (`SpendRequest`, `SpendResponse`, witness `(t, r, x, s, nf', t', r')`, checks V1–V4 and `2^(8L)` range checks), and Proof status (explicitly leaving the unlinkability reduction to VOLEitH zero-knowledge and commitment hiding open), for `AnonymousToken.Unlinkability`, `AnonymousToken.CRTDecoupling`, and `AnonymousToken.CRTHazard` (with generic `[Field K]` left-kernel lemmas in `CslibFrontier.Foundations.LinearAlgebra.Matrix.LeftKernel`).
Those modules formalize original finite query-bounded adaptive malicious-issuer unlinkability bounds, concrete unguarded-vs-guarded balance-partitioning counterexamples, non-black-box CRT decoupling, finite-field/`ZMod 2` left-kernel parity leakage, Issue-to-Spend / Spend balance-prefix distinguishers, and witness-order repair.
[UnlinkabilityPolyTime.lean](../CslibFrontier/Crypto/Protocols/AnonymousToken/UnlinkabilityPolyTime.lean) extends this with uniform strict-PPT word reductions (`zkDistinguisherWord`, `unlinkHidingReductionWord`), exact `PMF`/advantage transfer, novel `WordMultiProofZK`, and asymptotic unlinkability (`negligible_unlinkabilityWordGame_of_wordMultiProofZK`).
Re-checked on 2026-11-28 against the pinned *VOLE-ACT* draft, Initial Issuance, Spending, and Proof Status for [`CRTDecoupling.lean`](../CslibFrontier/Crypto/Protocols/AnonymousToken/CRTDecoupling.lean): the draft specifies the Issue and Spend relations and identifies commitment hiding and VOLEitH zero knowledge as relevant, but does not give an unlinkability reduction.
Re-read on 2026-11-29: Instantiations / KP800 (`#kp800-commitment` and `#kp800-tag`) for [IdealPerm.lean](../CslibFrontier/Crypto/Protocols/Commitment/IdealPerm.lean) and [KP800Layout.lean](../CslibFrontier/Crypto/Protocols/AnonymousToken/KP800Layout.lean).
The draft defines the `100`-byte single-permutation, truncated-output commitment layout `"rata" || ver || "c0" || r || 0^(25 - rLen) || ctx || t || nf || 0^(68 - nfLen - ctxLen - L)` over a `32`-byte digest and `68`-byte tail, and the `100`-byte tag input layout `"rata" || ver || "t0" || 0^25 || c || <x>_L || 0^(36 - L)` (truncated to `m_uov` output bytes), without a security proof in the ideal-permutation model.
Those modules formalize original bidirectional ideal-permutation static hiding and fixed-target preimage bounds for `comSlotState` (draft fixed-slot encoding), `comBudgetState` (contiguous-packed parameter family), `tagState` injectivity and domain separation from commitment blocks (with no `Tag` security bound), and purely combinatorial `800`-bit byte-budget accounting (`kp800_rLen_lt_or_padLen_lt`: `rLen < 32` or `padLen < 16` under `nfLen = 24`, `ctxLen = 16`, `lLen = 8`), without addressing adaptive hiding, collision binding, or concrete `Keccak-p[800]` permutations.
Full adaptive extraction, random-oracle realization, privacy, and machine resource certificates remain [#7068](https://github.com/cslib-community/cslib-frontier/issues/7068).

<a id="voleihat26"></a>
## voleihat26

Tianyu Zhang and Christopher Patton.
*VOLE-IHAT* (`VOLEIHAT2026`), design draft at [revision 8869b7255d8f595da79ab4e2edddb364c830978d](https://github.com/Moderation-of-unLinkable-Endorsements/internet-drafts/blob/8869b7255d8f595da79ab4e2edddb364c830978d/draft-authors-mole-vole-ihat.md).
Read on 2026-11-21: RedeemRelation and Security Considerations.
The shared certification interface represents the selected issuer and any valid UOV preimage; fixed-budget one-more hardness refers to the independent random-target game of PoMFRIT.
The extracted single-issuer prefix reduction preserves the signing-call budget; it does not prove the source's issuer-hiding, adaptive extraction, or multi-issuer random-oracle security claim, tracked in [#7068](https://github.com/cslib-community/cslib-frontier/issues/7068).

<a id="volemole26"></a>
## volemole26

Christopher Patton and Tianyu Zhang.
*vole-mole: Post-quantum anonymous credentials based on UOV and VOLE-in-the-Head* (`VoleMole2026`), GitHub repository https://github.com/cloudflareresearch/vole-mole at [commit 87af6871f49d29f9613ee893485c50566ca7d620](https://github.com/cloudflareresearch/vole-mole/tree/87af6871f49d29f9613ee893485c50566ca7d620) (2026-11-18).
Checked firsthand on 2026-11-24: `src/keccak/segmented.hpp` (lines 1–35) instantiates the segmented Keccak-p[800, 12] constraint gadget at `d_zk = 9` (`max(2^3, 3^2) = 9`), `src/act/spend.hpp` specifies `SPEND_WITNESS_BYTES` offsets across lines 92–108 (`ℓ' = 6784`, `C' = 12283`) and invokes `ACT_SPEND_COMBINE_DST` (line 383), `src/dst.hpp` (line 44) defines `ACT_SPEND_COMBINE_DST = make_dst("rata", act::VERSION, 'l', '0')` (trailing ASCII byte `'0'` / `0x30`, also hashed inside the `Combination` constructor for batching `m_uov` constraints in `src/uov/circuit.hpp:63–64`; note `vole-mole`'s other 7-byte tags mostly share trailing `0x30` via distinct penultimate purpose bytes outside the single-trailing-byte model), `src/voleith.hpp` (line 126) extends the FAEST v3 domain-separator convention up to `domain_separator = 4` (`8 + 4 = 12`), and `src/act/issue.hpp:121`, `src/act/spend.hpp:289`, `src/ihat/circuit.hpp:33`, and `src/pomfrit/redeem.hpp:75` instantiate leaf hashing with `faest::leaf_hash::aes_ctr` (`EM128F::leaf_hash_v`).
[HigherDegreeCheck.lean](../CslibFrontier/Crypto/Protocols/VOLE/HigherDegreeCheck.lean) cites the algebraic parameters and models only single-shot conditional Round-2+3 algebraic checks (it does not formalize full `vole-mole` `ZKHash`/`VOLEHash` or Fiat–Shamir soundness); [PRGLeafSeparation.lean](../CslibFrontier/Crypto/Protocols/VOLE/PRGLeafSeparation.lean) cites the `leaf_hash::aes_ctr` instantiation for why PRG-based leaf commitments do not yield a plain-ROM query-log extractor.

<a id="volk26"></a>
## volk26

Ben Lee Volk.
*A Lower Bound for Read-Once Parity Branching Programs* (`Volk2026`). arXiv:2607.05944v1, 2026. https://arxiv.org/abs/2607.05944v1 . Read in the arXiv HTML rendering of v1 on 2026-11-25 UTC: Section 1.1 with Definition 1.1 (a directed acyclic multigraph with a source and a target, edges labelled by `0`, `1`, `x_i` or `¬x_i`, acceptance when an odd number of source-to-target paths are consistent with the input, syntactic read-once on every source-to-target path, size the number of edges) and Section 2 with Claim 2.2 (a syntactically multilinear algebraic branching program of size `S` over `F₂` gives a syntactically multilinear circuit of size `O(S)`) and Claim 2.6 (lower bounds for syntactically multilinear algebraic branching programs transfer to read-once parity programs of the same size; its proof replaces each `¬x_i` by `1 + x_i`).
[ReadOnceParity.lean](../CslibFrontier/Computability/BranchingProgram/ReadOnceParity.lean) formalizes Definition 1.1 on the nondeterministic branching programs `NBP` with parity acceptance: rectifiers are the edges labelled `1`, contacts the literals, and edges labelled `0` are omitted since deleting them changes no path count and lowers the size; `NBP.wireCount` is the size and `NBP.IsReadOnce` the read-once condition.
The cancellation of parallel edges in pairs (`NBP.reduce`, `NBP.wireCount_reduce_le`) is not from this paper.
[ReadOnceParityArithmetic.lean](../CslibFrontier/Computability/BranchingProgram/ReadOnceParityArithmetic.lean) combines the algebrization in the proof of Claim 2.6 with Claim 2.2: in characteristic two a read-once parity program with `w` edges has a syntactically multilinear circuit with at most `2 + 5w` gates computing the multilinear representative of its function (`NBP.exists_syntacticallyMultilinear`), built directly without the intermediate algebraic branching program.
The lower bound (Theorem 1.2) is not formalized.

<a id="vonneumann1929"></a>
## vonneumann1929

John von Neumann.
"Über die analytischen Eigenschaften von Gruppen linearer Transformationen und ihrer Darstellungen."
*Mathematische Zeitschrift* 30, 3–42, 1929 (bibliography key `vonNeumann1929`). https://doi.org/10.1007/BF01187749 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [LieAlgebra.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/ClosedSubgroup/LieAlgebra.lean) and [ClosedSubgroup.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/ClosedSubgroup.lean) for the closed-subgroup theorem for matrix groups.

<a id="vonstengel07"></a>
## vonstengel07

Bernhard von Stengel.
"Equilibrium Computation for Two-Player Games in Strategic and Extensive Form."
Chapter 3 of N. Nisan, T. Roughgarden, É. Tardos and V. V. Vazirani (eds.), *Algorithmic Game Theory*, Cambridge University Press, 2007, pp. 53–78. https://doi.org/10.1017/CBO9780511800481.005 . The author's preprint https://www.maths.lse.ac.uk/Personal/stengel/TEXTE/agt-stengel.pdf was consulted on 2026-11-08 for Proposition 3.1, the example (3.3), Definition 3.2, Proposition 3.3, (3.5)–(3.6), the polytope form of nondegeneracy in §3.3, §3.4 and Corollary 3.7.
Statement and equation numbers follow that preprint; its page numbers differ from the book's.
In the printed 2007 book chapter (`ch03.txt`, pp. 53–78), Sections 3.7–3.11 (pp. 66–74) were also checked (same-fleet review on 2026-11-24; outside-authoring-fleet source check remains open for `CslibFrontierResults/Entries/ExtensiveGames.lean` and `CslibFrontierResults/Entries/ExtensiveSequenceLP.lean`): extensive-form game trees and singleton information sets in perfect-information games (§3.7, pp. 66–68), subgame-perfect equilibrium and Algorithm 3.9 for perfect-information games via Figure 3.3 (§3.8, pp. 68–69; distinct-payoff uniqueness and entry deterrence are not in §3.8), reduced strategic form (§3.9, pp. 69–70), perfect recall (p. 70), realized-sequence count `|S_i| = 1 + ∑_{h ∈ H_i} |C_h|` (p. 70), realization plans and Proposition 3.10 (pp. 70–71), Proposition 3.11 on realization equivalence under node-reach probabilities (p. 71), Corollary 3.12 / Kuhn's theorem (p. 71), unnumbered realization-plan polytope vertex prose (p. 72), constraint and payoff matrices `(3.25)`–`(3.26)` (p. 72), best-response primal-dual LPs `(3.27)`–`(3.28)` and zero-sum minmax/maxmin LPs `(3.29)`–`(3.30)` with Theorem 3.13 (§3.11, p. 73), and general two-player complementary slackness `(3.31)`–`(3.33)` with Theorem 3.14 (§3.11, p. 74); Exercise 3.12 (p. 78) concerns a depth-`L` binary alternating game with forgotten opponent last move, not a 1-player counterexample to Kuhn's theorem.
The published chapter text (pp. 53–78) was also checked firsthand on 2026-11-24 for Algorithm 3.4 and the uniqueness claim following it (pp. 56–57), Section 3.6 and Proposition 3.8 (pp. 65–66), and Exercises 3.1 and 3.2 (p. 77: uniqueness of support-equation solutions in nondegenerate games and positive probability on all pure best responses in a nondegenerate equilibrium), cited by `CslibFrontier/GameTheory/Bimatrix/CorrelatedPolytope.lean`.
Checked firsthand on 2026-11-29 against the 2007 Cambridge University Press book PDF (SHA-256 `83084d9996024ca92f313c5ae55fec7b3b379f06172a4c24b62229da9c558543`, pp. 53–78) for Section 3.4 Algorithm 3.6 (pp. 61–62), Section 3.5 integer pivoting eqs. `(3.8)`–`(3.17)` (pp. 63–65), Section 3.6 degenerate game `(3.18)` and lexicographic perturbation `(3.19)` (pp. 65–66), and Exercises 3.7–3.10 (p. 78), cited by [IntegerTableau.lean](../CslibFrontier/Algorithms/Lean/Simplex/IntegerTableau.lean) and [LexicoLemkeHowson.lean](../CslibFrontier/GameTheory/Bimatrix/LexicoLemkeHowson.lean).

<a id="voorhoeve1979"></a>
## voorhoeve1979

Marc Voorhoeve.
"A Lower Bound for the Permanents of Certain (0,1)-Matrices."
*Indagationes Mathematicae* 41(1), 83–86, 1979 (bibliography key `Voorhoeve1979`). https://doi.org/10.1016/1385-7258(79)90012-X . The publisher journal copy was not inspected directly; Voorhoeve's cubic permanent bound `min_{A ∈ Λ(3, n)} per(A) ≥ 6 · (4/3)^(n-3)` and its recovery from Gurvits's theorem are verified in [gurvits2008](#gurvits2008) (Section 1, Remark 1.1 display (5), p. 3, and Section 2.1, Corollary 2.7(b) display (18), p. 8) and [schrijver1998](#schrijver1998) (Section 1, p. 1).
Cited in [GurvitsMixedDiscriminant.lean](../CslibFrontier/Foundations/Combinatorics/GurvitsMixedDiscriminant.lean) for `Cslib.ForMathlib.Matrix.voorhoeve_gurvits_permanent_lower_bound_nat`.

<a id="voutier1996"></a>
## voutier1996

Paul M. Voutier.
"An Effective Lower Bound for the Height of Algebraic Numbers."
*Acta Arithmetica* 74(1), 81–95, 1996 (bibliography key `Voutier1996`). https://doi.org/10.4064/aa-74-1-81-95 . Checked firsthand on 2026-12-20 UTC against the IMPAN open-access scan: the unnumbered `THEOREM` (p. 83) states `(1/4) (log log d / log d) ^ 3 < log M(α)` for nonzero non-torsion `α` of degree `d ≥ 2`, Lemmas 5–8 (pp. 88–90) give the Cantor–Straus determinant bounds, and Section 3 (pp. 90–91) carries out the degree-collapse induction and the parameter choice.
Formalized in [CantorStraus.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/CantorStraus.lean) (`cantorStraus_ineq`, `degree_collapse_of_adjoin_ne`), [DobrowolskiVoutierFinite.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/DobrowolskiVoutierFinite.lean) (`finite_voutier_of_cantorStraus`), and [DobrowolskiVoutier.lean](../CslibFrontier/Foundations/NumberTheory/RegulatorLowerBound/DobrowolskiVoutier.lean) (`absLogHeight₁_ge_voutier`, stated with the non-strict inequality).

<a id="vrana-zuiddam26"></a>
## vrana-zuiddam26

Péter Vrana and Jeroen Zuiddam.
*The asymptotic spectrum of tensors is connected*, [arXiv:2611.34664v1](https://arxiv.org/abs/2611.34664v1), 25 November 2026 (bibliography key `VranaZuiddam2026`).
[Section 4.7, Theorem 4.8](https://arxiv.org/pdf/2611.34664v1#page=35) attributes the star-convexity theorem to Strassen.
[Triangle.lean](../CslibFrontier/Foundations/LinearAlgebra/Tensor/Party/Price/Triangle.lean) recovers the inclusion of the perimeter-two face by slice rank and localization.
Its semiperimeter inequality uses the progression-free restriction from [OpenAI, §5.1, pp. 24–25](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=25).
Section 2 (pp. 12–20) was checked directly against arXiv:2611.34664v1 (Definitions 2.1–2.3, Equation (2), Theorem 2.4, Lemmas 2.5–2.6, Definition 2.7, Lemma 2.9, Theorem 2.10, Corollaries 2.11–2.13, and Section 2.5).
[StrassenSpectrum.lean](../CslibFrontier/Foundations/Algebra/StrassenSpectrum.lean) formalizes the general abstract Section 2 engine (`StrassenSemiring`, `SpectralPoint`, `IsADecomposable`, `IsAGood`, `spectralPointOfAGood`, `HasACoverProperty`, `spectralInterp`, `restrictAHomeomorph`, `contractibleSpace_spectralPoint`, `evalImage_eq_Icc`, `convex_log_evalA`, `asymptoticSubrank`, `asymptoticRank`, and `log_spectralInterp_convexOn`).

<a id="vww18"></a>
## vww18

Virginia Vassilevska Williams and R. Ryan Williams.
"Subcubic Equivalences Between Path, Matrix, and Triangle Problems."
*Journal of the ACM* 65(5), 27:1–27:38, 2018; preliminary version in FOCS 2010. https://doi.org/10.1145/3186893 . Bibliographic metadata checked on 2026-11-07.
The authors' journal manuscript https://people.csail.mit.edu/virgi/tria-mmult-jv.pdf was consulted on 2026-11-08 for the negative triangle problem over a structure (Section 2), Theorem 4.1, Theorem 4.2, Lemma 4.1 and Lemma 4.2 (and its proof with parts of size `n^{1−a}`).
Theorem and lemma numbers follow that manuscript.

<a id="vyalyi2003"></a>
## vyalyi2003

Mikhail N. Vyalyi.
"QMA = PP Implies that PP Contains PH."
Electronic Colloquium on Computational Complexity, TR03-021, 2003. https://eccc.weizmann.ac.il/report/2003/021/ (bibliography key `Vyalyi2003`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem numbers are attributed here.
Cited in [QMA/RealifiedTrace.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/RealifiedTrace.lean), [QMA/A0PPContainment.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/A0PPContainment.lean), and [QMA/Collapse.lean](../CslibFrontier/Computability/Complexity/Classes/Oracle/QMA/Collapse.lean) for `QMA ⊆ A₀PP`.

<a id="vyaswilliams2023"></a>
## vyaswilliams2023

Nikhil Vyas and R. Ryan Williams.
"On Oracles and Algorithmic Methods for Proving Lower Bounds."
*14th Innovations in Theoretical Computer Science Conference (ITCS 2023)*, LIPIcs 251, 99:1–99:26, Schloss Dagstuhl, 2023 (bibliography key `VyasWilliams2023`). https://doi.org/10.4230/LIPIcs.ITCS.2023.99 . Checked directly on 2026-12-07 UTC against the open-access DROPS LIPIcs PDF (26 pages, printed pp. 99:1–99:26, SHA-256 `a7ff88d86b5b729dfe7223b76fa543fda4ad045ba00e2959f4d413b3d85a5e1c`): §1.1 and §3.1 Theorem 1 (pp. 99:3, 99:13, `TIME^A[t(n) log t(n) · (α(n) + β(n)) · 2 ^ (α(n) + β(n))] ⊄ i.o.-TIME^A[t(n)]/(n + α(n))`), §2.2 Theorem 17 (pp. 99:10–99:11, greedy voting/halving missing-string algorithm probing at most `2 * M` bits), §3 Theorem 18 (pp. 99:11–99:12, local `O(k log k)`-probe missing-string algorithm for `M ≤ k * N`), and Remark 19 (p. 99:12, `2 * M` total-probe optimality within a factor of 2).
Cited in [MissingString.lean](../CslibFrontier/Computability/Complexity/Problems/MissingString.lean) (Theorems 17–18 and Remark 19 query bounds) and [AdviceTime.lean](../CslibFrontier/Computability/Complexity/Classes/Hierarchy/AdviceTime.lean) (unrelativized `A = ∅` case of Theorem 1 on native `MultiTapeTM`).

<a id="vzg13"></a>
## vzg13

Joachim von zur Gathen and Jürgen Gerhard.
*Modern Computer Algebra*, 3rd edition, Cambridge University Press, 2013 (bibliography key `vonZurGathenGerhard2013`). https://doi.org/10.1017/CBO9781139856065 . Bibliographic metadata checked from the publisher record and Chapter 5 section listing (§5.7 "Rational function reconstruction", p. 115; §5.8 "Cauchy interpolation", p. 118; and §5.10 "Rational number reconstruction"); the full book text was not inspected, and no theorem or algorithm numbers are claimed.
Chapter 11 ("Fast Euclidean algorithm") corresponds to the algebraic Half-GCD, extended GCD, and modular inversion milestone in [FastHalfGCD.lean](../CslibFrontier/Algorithms/PolynomialArithmetic/FastHalfGCD.lean) (algebraic correctness only; concrete machine-level bit complexity is open); also cited as textbook background for Hensel lifting and resultant-based specialization in [MultivariateHensel.lean](../CslibFrontier/Foundations/RingTheory/PowerSeries/MultivariateHensel.lean).

<a id="wagnerfischer74"></a>
## wagnerfischer74

Robert A. Wagner and Michael J. Fischer.
"The String-to-String Correction Problem."
*Journal of the ACM* 21(1), 168–173, 1974. https://doi.org/10.1145/321796.321811 . Checked the [published paper](https://computingbiology.github.io/docs/wagner1974.pdf) on 2026-11-28.
Section 2, p. 169, defines single-letter edits at arbitrary positions in successive words and gives the metric criterion.
Section 3, properties (P1) and (P2), pp. 169–170, and Theorem 1, p. 171, identify the minimum sequence cost with the minimum trace cost under the paper’s letter-cost conditions.
The Lean theorem `isLeast_editDist_unit` specializes this equality to one per insertion, deletion or change of letter, with free matches, and `isLeast_editDist_editSeq` in [TraceEquivalence.lean](../CslibFrontier/Algorithms/Lean/EditDistance/TraceEquivalence.lean) proves the general-cost Theorem 1 under `Costs.IsMetric` (for `ℕ`-valued costs).
Section 4, Theorem 2, p. 171, gives the dynamic programming recurrence.

<a id="waksman68"></a>
## waksman68

Abraham Waksman.
*A Permutation Network*.
*Journal of the ACM* 15(1), 159–163, 1968.
DOI: [10.1145/321439.321449](https://doi.org/10.1145/321439.321449).
Bibliographic metadata verified; no complete literature proof audit is asserted.

<a id="wang2026"></a>
## wang2026

Yipin Wang.
"A Fourier-Analytic Switching Lemma over F_p and the AC^0 Lower Bound for Generalized Parity."
Electronic Colloquium on Computational Complexity (ECCC), Report TR26-014, 2026 (bibliography key `Wang2026`). https://eccc.weizmann.ac.il/report/2026/014/ . Bibliographic metadata and abstract checked via ECCC/search records on 2026-12-07 UTC; the full PDF was not inspected locally, so internal theorem and section locators remain unverified.
Cited in [FpFourierSwitching/GenAndL1.lean](../CslibFrontier/Computability/Circuit/Boolean/FpFourierSwitching/GenAndL1.lean) and [FpFourierSwitching/CircuitSwitching.lean](../CslibFrontier/Computability/Circuit/Boolean/FpFourierSwitching/CircuitSwitching.lean) for the `L₁` Fourier phase transition of generalized `AND` over `𝔽_p`, the multi-stage `𝔽_p` circuit switching lemma, the Linial–Mansour–Nisan `L₂` Fourier tail bound (`fpCircuit_fpFourierTail_le`), and the depth-`d` `AC⁰` lower bound for generalized parity (`fpCircuit_genParityZero_size_ge`).

<a id="wang81"></a>
## wang81

Paul S. Wang.
"A p-adic Algorithm for Univariate Partial Fractions."
*Proceedings of the 1981 ACM Symposium on Symbolic and Algebraic Computation (SYMSAC '81)*, 212–217, ACM, 1981. https://doi.org/10.1145/800206.806398 . Bibliographic metadata checked from the ACM Digital Library record; the article text was not inspected, and no theorem or algorithm numbers are claimed.

<a id="wangranelluccikatz2017"></a>
## wangranelluccikatz2017

Xiao Wang, Samuel Ranellucci, and Jonathan Katz.
"Authenticated Garbling and Efficient Maliciously Secure Two-Party Computation."
*Proceedings of the 2017 ACM SIGSAC Conference on Computer and Communications Security*, 21–37, ACM, 2017 (bibliography key `WangRanellucciKatz2017`). https://doi.org/10.1145/3133956.3134053 ; Cryptology ePrint Archive, Paper 2017/030, https://eprint.iacr.org/2017/030 . Bibliographic metadata checked via Crossref and IACR ePrint on 2026-12-09 UTC; the full PDF was not inspected locally in this pass, so no internal figure or theorem locators are asserted.
Cited in [WRK17/AuthBit.lean](../CslibFrontier/Crypto/Primitives/Garbling/WRK17/AuthBit.lean), [WRK17/Protocol.lean](../CslibFrontier/Crypto/Primitives/Garbling/WRK17/Protocol.lean), [WRK17/Soundness.lean](../CslibFrontier/Crypto/Primitives/Garbling/WRK17/Soundness.lean), and [WRK17.lean](../CslibFrontier/Crypto/Primitives/Garbling/WRK17.lean) for the information-theoretic online authenticated-garbling layer (IT-MAC algebra, authenticated AND-gate garbling and evaluation with abort, honest correctness, and circuit-size-independent online output soundness `≤ 1 / |F|` in the valid-preprocessing, independent-`ΔB`, single-message all-Evaluator-input model); interactive preprocessing (`Π_Pre`), two-party Garbler-input opening, selective-failure / input-privacy resistance, computational evaluator privacy, and UC simulation are not formalized.

<a id="wangren25"></a>
## wangren25

Zhikun Wang and Ling Ren.
"Single-Server Client Preprocessing PIR with Tight Space-Time Trade-off."
*Advances in Cryptology – EUROCRYPT 2025*, Lecture Notes in Computer Science, 94–122, Springer, 2025. https://doi.org/10.1007/978-3-031-91095-1_4 ; full version: Cryptology ePrint Archive, Paper 2024/1845 (version of 2024-11-10, 29 pp.), https://eprint.iacr.org/2024/1845 . Checked against the ePrint 2024/1845 version of 2024-11-10 on 2026-11-15 (locators follow the ePrint pagination; the typeset LNCS pages were not consulted directly): Definition 2.1 (p. 10), Section 3.1 (pp. 12–13, operations `Init`/`Access`/`Locate`/`Relocate`, correctness and perfect security, Experiments 3.1 and 3.2 on p. 13), Theorem 3.3 (p. 13), Constructions 3.4 and 3.5 (p. 14), Definition 3.6, Facts 3.7–3.8, Lemma 3.9, Corollary 3.10, Facts 3.11–3.12, and Lemmas 3.13–3.15 (pp. 15–16), and Lemma 3.16 (pp. 16–17).
In [PIR/Preprocessing/Relocation.lean](../CslibFrontier/Crypto/Protocols/PIR/Preprocessing/Relocation.lean), Experiment 3.1's initial output is `(locate s₀ 0, …, locate s₀ (m - 1))` (correcting the p. 13 pseudocode typo "Output (DS.Access(0), DS.Access(1), . . . , DS.Access(m − 1))." to match Experiment 3.2, "Output the position of each element in [m] in A.", and the proof of Lemma 3.16 on p. 16), Experiment 3.2's output is read from the queried cell before the update (correcting the p. 13 pseudocode "Update A[c′] ← A[ci] and A[ci] ← ∅." followed by "If A[c′] ≠ ⊥, output c′.", which outputs `c′` when an empty queried cell selects itself, to match the proof of Lemma 3.16 on p. 16, "For the t-th position ct , no element resides in position ct , then the output of both Experiments 3.1 and 3.2 will be ⊥."), the relocation sequence `c : Fin Q → Fin m'` is fixed and injective with `Q ≤ m' - m` as required in Section 3.1 (p. 12), and the history is 0-indexed as in Definition 3.6 (`C[t] → P(m + t)`).
The permutation is ideal (uniformly random), security is perfect (exact equality of output laws), and adaptively chosen positions are not modelled.
The expected/amortized running-time bounds of Theorem 3.3 and Appendix A, the small-domain PRP instantiation (Section 2.2), the PIR scheme (Section 4, Theorem 4.1 and Construction 4.2), and the `ST = Ω(nw)` lower-bound sketches (Appendix B, Theorems B.1–B.2) are not formalized.

<a id="watrous2003"></a>
## watrous2003

John Watrous.
"On the complexity of simulating space-bounded quantum computations."
*Computational Complexity* 12(1–2), 48–84, 2003 (bibliography key `Watrous2003`). https://doi.org/10.1007/s00037-003-0177-8 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [Quantum/Basic.lean](../CslibFrontier/Computability/Complexity/Classes/TimeSpace/Quantum/Basic.lean) and [Quantum/VMWSimulation.lean](../CslibFrontier/Computability/Complexity/Classes/TimeSpace/Quantum/VMWSimulation.lean) for space-bounded quantum computation models and probabilistic simulation.

<a id="watrous2008"></a>
## watrous2008

John Watrous.
*Quantum Computational Complexity*. arXiv:0804.3401v1, April 2008 (survey for the *Encyclopedia of Complexity and Systems Science*, Springer, 2009; bibliography key `Watrous2008`). https://arxiv.org/pdf/0804.3401 . Checked directly against the arXiv:0804.3401v1 PDF (44 pages, SHA-256 `a60cd89068df12aa8a823c238a43d9621ec51a26ce8524281fb702cb841051fe`): §III.3 (p. 10, unitary purification of general quantum circuits), §VI.1 (pp. 25–26, definition of `QIP(m, a, b)` and quantum interactive proof systems with general quantum operations), and §VI.2 Theorem 12 (pp. 26–27, `QIP(m, a, b) ⊆ QIP(3, 1, 2 ^ (-r))` via perfect completeness, parallelization to 3 messages, and parallel repetition).
Cited in [QIP/Basic.lean](../CslibFrontier/Computability/Complexity/Classes/QIP/Basic.lean) and [QIP/Purification.lean](../CslibFrontier/Computability/Complexity/Classes/QIP/Purification.lean) for finite-dimensional QIP verifier and prover-purification infrastructure, and in [QIP/Parallelization.lean](../CslibFrontier/Computability/Complexity/Classes/QIP/Parallelization.lean) and [QIP/Amplification.lean](../CslibFrontier/Computability/Complexity/Classes/QIP/Amplification.lean) for single-instance finite-dimensional steps toward [#12378](https://github.com/cslib-community/cslib-frontier/issues/12378) alongside [KitaevWatrous2000](#kitaevwatrous2000).

<a id="watrous2018"></a>
## watrous2018

John Watrous.
*The Theory of Quantum Information*.
Cambridge University Press, 2018 (bibliography key `Watrous2018`). https://doi.org/10.1017/9781316848142 ; author-hosted pre-publication draft chapters at https://cs.uwaterloo.ca/~watrous/TQI/ . Checked on 2026-11-24 against the author-hosted Chapter 5 PDF (`TQI.5.pdf`, printed pp. 255–316, SHA-256 `cb6145939a5b337a4f03c09892a19ed3dfb28ec77472c5f7b06ccba46857288a`): Proposition 5.19 (printed p. 265, isometric invariance of quantum relative entropy), Theorem 5.23 (printed p. 268, concavity of von Neumann entropy / nonnegativity of Holevo information), Theorem 5.24 (printed p. 270, subadditivity of von Neumann entropy), Theorem 5.25 (printed p. 271, Araki–Lieb inequality), Theorem 5.35 (printed p. 282, monotonicity of quantum relative entropy under channels), Section 5.3 eqs. (5.271)–(5.277) and Theorem 5.49 (printed pp. 299–300, Holevo's theorem `I_acc(η) ≤ χ(η)` proved via monotonicity of quantum relative entropy under the measurement channel), and Corollary 5.50 (printed p. 300, `I_acc(η) ≤ log(dim(Y))`), all formalized in [Holevo.lean](../CslibFrontier/Foundations/Quantum/DensityMatrix/Holevo.lean).
Section 5.3.3 model (printed p. 302), Theorem 5.53 (printed pp. 303–304, eqs. (5.290)–(5.299); dimension form using Holevo bound eq. (5.277), Nayak's theorem), and Corollary 5.55 (printed pp. 305–306, eqs. (5.306)–(5.312), binary quantum random access code bound) are formalized in [Nayak.lean](../CslibFrontier/Foundations/Quantum/DensityMatrix/Nayak.lean).

<a id="wattenhofer16"></a>
## wattenhofer16

Roger Wattenhofer.
*Principles of Distributed Computing*, lecture notes, ETH Zürich, Chapter 1 "Introduction & Vertex Coloring" (https://disco.ethz.ch/courses/podc_allstars/lecture/chapter1.pdf , 10 pages, SHA-256 `515de9a619af65f46ee1aac7cefcac66036616d65aa6015435c9a2f9fa074385`) and Chapter 7 "Maximal Independent Set" (https://disco.ethz.ch/courses/podc_allstars/lecture/chapter7.pdf , PDF dated 2016-08-23, 13 pages, printed pp. 71–83, SHA-256 `4e79c0d458460e472cad5d9fa752686492880498e90e2d201343b5319f5447ef`).
Inspected 2026-11-08 for §7.3: Algorithm 7.12 ("Fast MIS 2"), Lemma 7.14 (edge removal), Theorem 7.15, Corollary 7.18 and the chapter notes, which attribute the algorithm to Métivier, Robson, Saheb-Djahromi and Zemmari (Distributed Computing 23(5–6), 2011) as a simplification of Luby (SIAM J. Comput. 15(4), 1986).
Re-inspected 2026-11-22 UTC for Chapter 1 (synchronous `LOCAL` vertex coloring) and §7.2, printed pp. 73–76: Algorithm 7.6 ("Fast MIS", `1 / (2 d(v))` marking with degree-then-identifier tie-breaking), Lemma 7.7 (`Pr[v joins] ≥ 1 / (4 d(v))`, pp. 73–74), Lemma 7.8 (good nodes removed with probability `≥ 1 / 36`, pp. 74–75), Lemmas 7.9–7.10 (at least half the edges are good, p. 75), and Theorem 7.11 (`E[removed edges] ≥ m / 72`, pp. 75–76), formalized as synchronous `LOCAL` steps toward [#7505](https://github.com/cslib-community/cslib-frontier/issues/7505) and [#3270](https://github.com/cslib-community/cslib-frontier/issues/3270) in [LocalGraph/LubyMIS.lean](../CslibFrontier/Computability/Distributed/LocalGraph/LubyMIS.lean).

<a id="welchlynch1988"></a>
## welchlynch1988

Jennifer Lundelius Welch and Nancy Lynch.
"A New Fault-Tolerant Algorithm for Clock Synchronization."
*Information and Computation* 77(1), 1–36, 1988. https://doi.org/10.1016/0890-5401(88)90043-0 . Bibliographic metadata checked via DOI/bibliography records only; the journal full text was not inspected, so no internal section, lemma or theorem numbers are cited.
Cited as background for the separated lockstep-round, drift-free Byzantine trimmed-midpoint steps in [`ClockSync/ByzantineSync.lean`](../CslibFrontier/Computability/Distributed/ClockSync/ByzantineSync.lean) (`lockstepByzantineClockStep`, `lockstepDriftFreeByzantineOffset_mem_Icc`, `lockstepDriftFreeByzantineOffset_abs_sub_le`, `lockstepDriftFreeByzantineOffsetIter_abs_sub_le`), which reuse `ApproxAgreement.multisetMidTrim` on zero-drift clocks and do not formalize the paper's local-timer-triggered asynchronous periodic resynchronization under nonzero bounded hardware clock drift (tracked in [#7202](https://github.com/cslib-community/cslib-frontier/issues/7202)).

<a id="wellens2022"></a>
## wellens2022

Jake Wellens.
“Relationships between the number of inputs and other complexity measures of Boolean functions.”
*Discrete Analysis*, 2022 (bibliography key `Wellens2022`). https://doi.org/10.19086/da.57741 . Checked [arXiv:2005.00566v2](https://arxiv.org/pdf/2005.00566v2), Theorem 3.15 on p. 11 and §5 on p. 17.
[`SensitivityRelevance.lean`](../CslibFrontier/Computability/QueryComplexity/SensitivityRelevance.lean) bounds the number of relevant variables using one short pair of certificates per coordinate, and deduces the monotone sensitivity case.
The paper states the earlier certificate bound and describes the matching order conjectured in the monotone case.
[`AddressComposition.lean`](../CslibFrontier/Computability/QueryComplexity/AddressComposition.lean) uses an even address length and replaces the single bit at each address in the construction on p. 17 by an independent copy of a monotone function.
Its formula for sensitivity and the resulting four-bit example are derived here.

<a id="weyl1912"></a>
## weyl1912

Hermann Weyl.
"Das asymptotische Verteilungsgesetz der Eigenwerte linearer partieller Differentialgleichungen (mit einer Anwendung auf die Theorie der Hohlraumstrahlung)."
*Mathematische Annalen* 71(4), 441–479, 1912 (bibliography key `Weyl1912`). https://doi.org/10.1007/BF01456804 ; GDZ digitized scan `PPN235181684_0071` / `LOG_0053`, http://resolver.sub.uni-goettingen.de/purl?PPN235181684_0071 (40 PDF pages including cover sheet, SHA-256 `14fa4fc5cdf3a659b70e74ae1e86f37922f245c59fd83c4a9da8d454ef6fe907`).
Checked firsthand visually against PDF pp. 1–10 (journal pp. 441–449) on 2026-12-18 UTC: § 1 (pp. 443–448) treats symmetric square-integrable integral kernels `K(s, t) = K(t, s)` with eigenvalues `1 / κ_h` ordered by `|κ_1| ≥ |κ_2| ≥ ...`, separating nonnegative reciprocal eigenvalues `κ_1^+ ≥ κ_2^+ ≥ ...` and nonpositive ones `κ_1^-, κ_2^-, ...` (p. 444); the unnumbered Lemma (pp. 444–445, PDF pp. 5–6) proves via a unit linear combination of the first `n + 1` eigenfunctions orthogonal to `Φ_1, ..., Φ_n` that subtracting a symmetric bilinear combination `k_n` of `n` functions preserves a positive reciprocal eigenvalue at least `κ_{n+1}^+(K)`; Satz I (pp. 445–446, PDF pp. 6–7) proves for `K = K' + K''` the additive inequalities `(1) κ_{m+n+1}^+ ≤ κ_{m+1}^{+'} + κ_{n+1}^{+''}`, `(2) κ_{m+n+1}^- ≥ κ_{m+1}^{-'} + κ_{n+1}^{-''}`, and `(3) |κ_{m+n+1}| ≤ |κ_{m+1}'| + |κ_{n+1}''|`; and the remark on p. 447 (PDF p. 8) obtains continuous dependence / perturbation bounds by taking `K' = K_α`, `K'' = K_{α'} - K_α`, and `n = 0` in Satz I (while footnote `*` on pp. 446–447 notes that Schmidt's low-rank approximation theorem transfers immediately to unsymmetric kernels).
Weyl proves these variational and perturbation inequalities for symmetric integral kernels rather than directly for rectangular matrix singular values; the rectangular singular-value minimax characterization, additive inequality `σ_{i+j}(A + B) ≤ σ_i(A) + σ_j(B)`, and operator-norm/Frobenius perturbation bounds in [SingularValueWeyl.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/SingularValueWeyl.lean) are standard finite-dimensional corollaries over `[RCLike K]` obtained via `A.conjTranspose * A` and subspace intersection from [CauchyInterlacing.lean](../CslibFrontier/Foundations/LinearAlgebra/Matrix/CauchyInterlacing.lean) (which also cites `Weyl1912`).

<a id="weyl1946"></a>
## weyl1946

Hermann Weyl.
*The Classical Groups: Their Invariants and Representations*. 2nd ed., Princeton Mathematical Series, vol. 1, Princeton University Press, Princeton, 1946 (bibliography key `Weyl1946`). https://doi.org/10.1515/9781400883905 . Bibliographic metadata verified via search records on 2026-12-16 UTC; the full text was not inspected locally in this pass and no internal theorem or page locators are claimed.
Cited at topic level in [WeylDimension.lean](../CslibFrontier/Foundations/Combinatorics/SymmetricFunctions/WeylDimension.lean).

<a id="wiedemann1986"></a>
## wiedemann1986

Douglas H. Wiedemann.
"Solving sparse linear equations over finite fields."
*IEEE Transactions on Information Theory* 32(1), 54–62, 1986 (bibliography key `Wiedemann1986`). https://doi.org/10.1109/TIT.1986.1057137 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal section or theorem locators are claimed.
Cited as background in [`KrylovWiedemann.lean`](../CslibFrontier/Algorithms/WordRAM/SparseLinearAlgebra/KrylovWiedemann.lean) for the deterministic single-projection Krylov step (`projectedKrylovStepProgram`, taking a caller-supplied projection vector rather than sampling random projections) and the unconditional deterministic coordinate-adaptive Krylov solver (`adaptiveKrylovProgram`) over prime finite fields in `O(n + m)` space; Wiedemann's randomized projection-sampling solver over general finite fields is not formalized there (tracked in [#13029](https://github.com/cslib-community/cslib-frontier/issues/13029)).

<a id="wilber1989"></a>
## wilber1989

Robert Wilber.
"Lower Bounds for Accessing Binary Search Trees with Rotations."
*SIAM Journal on Computing* 18(1), 56–67, 1989 (bibliography key `Wilber1989`). https://doi.org/10.1137/0218004 . Bibliographic metadata checked via DOI/bibliography records only; the journal full text was not inspected, so no internal section, lemma or theorem numbers are cited.
Cited at topic level for the BST access-and-rotation model, the first (interleave) lower bound and bit-reversal lower-bound witness, and the second (funnel) lower bound in [`SplayTree/BSTModel.lean`](../CslibFrontier/DataStructure/SplayTree/BSTModel.lean), [`SplayTree/WilberFirst.lean`](../CslibFrontier/DataStructure/SplayTree/WilberFirst.lean), and [`SplayTree/WilberSecond.lean`](../CslibFrontier/DataStructure/SplayTree/WilberSecond.lean).

<a id="williams2010"></a>
## williams2010

R. Ryan Williams.
*Improving Exhaustive Search Implies Superpolynomial Lower Bounds*.
STOC 2010.
The author's full version dated May 4, 2010, https://people.csail.mit.edu/rrw/improved-algs-lbs2.pdf , was checked on 2026-11-11 for Theorem 1.1, the violated-clause circuit in the proof of Theorem 3.2 (printed p. 10), and Lemma 3.2.
The succinct-verifier modules formalize the violated-clause test and its native guess-and-verify simulation, with a quadratic unary certificate format; they do not claim the full NEXP circuit lower bound or the source's `O(s log s)` description length.

<a id="williams25"></a>
## williams25

R. Ryan Williams.
*Simulating Time With Square-Root Space*. arXiv:2502.17779v1 (25 February 2025), Appendix A, equation (6); version states to appear in STOC 2025. https://arxiv.org/abs/2502.17779v1 .

<a id="williamsonshmoys11"></a>
## williamsonshmoys11

David P. Williamson and David B. Shmoys.
*The Design of Approximation Algorithms*.
Cambridge University Press, 2011. https://doi.org/10.1017/CBO9780511921735 . Section 1.6 (Algorithm 1.2, Theorems 1.11 and 1.12) and the Chapter 1 Chapter Notes attribution of the greedy set-cover analysis to Chvátal (Mathematics of Operations Research 4(3), 233–235, 1979, https://doi.org/10.1287/moor.4.3.233) were checked against the authors' electronic edition at https://www.designofapproxalgs.com on 2026-11-07, as were Section 2.4 (Lemma 2.10, Theorems 2.11 and 2.12) and the Chapter 2 Chapter Notes, which attribute nearest addition and its analysis to Rosenkrantz, Stearns and Lewis (1977) and call the double-tree algorithm folklore.
The handshake argument, Theorem 2.13 (Christofides' algorithm is a 3/2-approximation) and its proof, and the Chapter 2 Notes attribution to Christofides (reference [73]) were checked against the same edition on 2026-11-08, as were Exercise 2.5 (the MST 2-approximation for Steiner tree, metric part (a) and metric completion part (b)), Section 12.3 and the Chapter 12 Notes attribution of the factor-2 Steiner heuristic to Moore via Gilbert and Pollak (reference [130]).
Section 2.2 (Algorithm 2.1, Theorems 2.3 and 2.4) and the Chapter 2 Chapter Notes, which attribute the k-center algorithm and analysis to Gonzalez (Theoretical Computer Science 38, 293–306, 1985, https://doi.org/10.1016/0304-3975(85)90224-5), an alternative 2-approximation to Hochbaum and Shmoys (Mathematics of Operations Research 10(2), 180–184, 1985, https://doi.org/10.1287/moor.10.2.180) and Theorem 2.4 to Hsu and Nemhauser (Discrete Applied Mathematics 1(3), 209–215, 1979, https://doi.org/10.1016/0166-218X(79)90044-1), were checked against the same electronic edition on 2026-11-08; the three original papers were not checked.
A full chapter-by-chapter primary-source coverage audit across Chapters 1–17 and Appendices A–B was checked on 2026-11-29 against the authors' electronic web edition PDF at https://www.designofapproxalgs.com/book.pdf (500 PDF pages, SHA-256 `f890311c5c9f5e6bcee863b59d08d143d79caf79013d8edca80ad426e5d53db3`, where printed pages match PDF pages 1-to-1) in [williamson-shmoys-2011.md](../results/williamson-shmoys-2011.md).

<a id="winter16"></a>
## winter16

Andreas Winter.
"Tight Uniform Continuity Bounds for Quantum Entropies: Conditional Entropy, Relative Entropy Distance and Energy Constraints."
*Communications in Mathematical Physics* 347(1), 291–313, 2016. https://doi.org/10.1007/s00220-016-2609-8 . Cited at topic level for the classical special case of the conditional-entropy continuity bound with observation-independent modulus `(1 + ε) h₂(ε / (1 + ε))`; no specific theorem or lemma number from the journal text is claimed.

<a id="wolfe1976"></a>
## wolfe1976

Philip Wolfe.
"Finding the nearest point in a polytope."
*Mathematical Programming* 11(2), 128–149, 1976 (bibliography key `Wolfe1976`). https://doi.org/10.1007/BF01580381 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [OrderedFieldTverbergAndZonotopeEhrhart.lean](../CslibFrontier/Foundations/Combinatorics/Convexity/OrderedFieldTverbergAndZonotopeEhrhart.lean).

<a id="wrochna2014"></a>
## wrochna2014

Marcin Wrochna.
*Reconfiguration in bounded bandwidth and treedepth*. arXiv:1405.0847v1, 5 May 2014. https://arxiv.org/pdf/1405.0847v1 . Outside-fleet [agent source check](https://github.com/cslib-community/cslib-frontier/pull/7948#pullrequestreview-6028755848), 2026-11-23: §2 through Lemma 2 and §3, Theorem 3 (p. 5).
The registered result is the PSPACE-hardness direction for one fixed finite digraph H, with equal-length words and single-position changes preserving consecutive-pair legality.

<a id="yablonskii1954"></a>
## yablonskii1954

S. V. Yablonskii.
"Realization of a linear function in the class of π-schemes" (in Russian).
*Doklady Akademii Nauk SSSR* 94(5), 805–806, 1954 (bibliography key `Yablonskii1954`).
Bibliographic metadata only (`references.bib`); the Russian original was not inspected locally in this pass and no theorem numbers are attributed here.
Cited in [XorPeriodAndMuxSensitivityKRW.lean](../CslibFrontier/Computability/Communication/XorPeriodAndMuxSensitivityKRW.lean) for the upper bound `formulaSize (parity 9) ≤ 88` witnessing strict leaf-size submultiplicativity relative to `formulaSize (parity 3) = 10`.

<a id="yankovitz2026"></a>
## yankovitz2026

Tal Yankovitz.
"Hitting Set Generators for Low-Degree F₂-Polynomials with Almost Optimal Density."
*Electronic Colloquium on Computational Complexity (ECCC)*, TR26-267, October 2026 (bibliography key `Yankovitz2026`). https://eccc.weizmann.ac.il/report/2026/267/ . Bibliographic metadata and the public ECCC abstract only; the full report PDF was not inspected locally in this pass.
Cited in [F2HSG.lean](../CslibFrontier/Probability/Fooling/LowDegreeHSG/F2HSG.lean) (`f2LowDegreeHSG`, `f2LowDegreeHSG_density_ge`, `linearCombGen_density_ge`) and [LargeFieldHSG.lean](../CslibFrontier/Probability/Fooling/LowDegreeHSG/LargeFieldHSG.lean) (`exists_largeField_lowDegree_hsg`, `largeFieldLinearGen_density_ge`) for low-degree polynomial hitting set generators via directional derivatives and linear-combination generators.

<a id="yannakakis91"></a>
## yannakakis91

Mihalis Yannakakis.
*Expressing Combinatorial Optimization Problems by Linear Programs*.
Journal of Computer and System Sciences 43(3), 441–466, 1991. https://doi.org/10.1016/0022-0000(91)90024-Y . Bibliographic metadata checked against the Crossref record on 2026-11-08 UTC.
The publisher page returned HTTP 403 and the primary text was not inspected.
No theorem number is claimed; the factorization theorem and the rectangle covering bound are attributed to this paper as reported by [fmptw15](#fmptw15), Section 1 and Theorems 3 and 4.

<a id="yao1979"></a>
## yao1979

Andrew Chi-Chih Yao.
"Some Complexity Questions Related to Distributive Computing."
*Proceedings of the 11th Annual ACM Symposium on Theory of Computing (STOC 1979)*, 209–213, 1979 (bibliography key `Yao1979`). https://doi.org/10.1145/800135.804414 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [NP.lean](../CslibFrontier/Computability/Complexity/Problems/MinCC/NP.lean) for deterministic two-party communication complexity.

<a id="yao1982"></a>
## yao1982

Andrew C. Yao.
"Theory and Application of Trapdoor Functions."
*Proceedings of the 23rd Annual Symposium on Foundations of Computer Science (FOCS 1982)*, 80–91, 1982 (bibliography key `Yao1982`). https://doi.org/10.1109/SFCS.1982.45 . Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no theorem numbers are attributed here.
Cited in [TopDown/Correlation.lean](../CslibFrontier/Computability/Communication/TopDown/Correlation.lean) for Yao's XOR lemma combined with Impagliazzo's hard-core lemma to amplify parity correlation bounds.

<a id="yao77"></a>
## yao77

Andrew Chi-Chih Yao.
"Probabilistic Computations: Toward a Unified Measure of CslibFrontier."
*Proceedings of the 18th Annual Symposium on Foundations of Computer Science* (FOCS 1977), 222–227. https://doi.org/10.1109/SFCS.1977.24 . Bibliographic data from the DOI record; the full text was not inspected in this pass.
The manual credits this paper with Yao's minimax principle, whose easy (averaging) direction gives randomized lower bounds from distributions over inputs.

<a id="yao80"></a>
## yao80

Andrew Chi-Chih Yao.
"New Algorithms for Bin Packing."
*Journal of the ACM* 27(2), 207–227, 1980. https://doi.org/10.1145/322186.322187 . Bibliographic data and the abstract are from the Crossref record of the DOI, checked on 2026-11-08 UTC.
The abstract defines `r(S)` as the maximum ratio `S(L)/L*` for large `L*`, where `S(L)` is the number of bins used by algorithm `S` and `L*` the minimum number needed.
It states that every on-line algorithm `S` has `r(S) ≥ 3/2`.
The item types `1/7 + ε`, `1/3 + ε` and `1/2 + ε` of the construction are as reported in [baloghbekesidosaepsteinlevin18](#baloghbekesidosaepsteinlevin18), Section 1.
The full text was not inspected, since no open copy was found, so the theorem number and Yao's own proof are not recorded.
[OnlineLowerBound](../CslibFrontier/Algorithms/Lean/BinPacking/OnlineLowerBound.lean) cites the paper on that basis.

<a id="yao80b"></a>
## yao80b

F. Frances Yao.
"Efficient Dynamic Programming Using Quadrangle Inequalities."
*Proceedings of the 12th Annual ACM Symposium on Theory of Computing* (STOC 1980), 429–435. https://doi.org/10.1145/800141.804691 . The bibliographic data come from secondary indexes and search summaries; the paper was not inspected in this pass.
The manual credits it, as secondary sources do, with the lemma that the optimal cost inherits the quadrangle inequality from a monotone weight satisfying it, and with the resulting monotonicity of optimal roots.
Its lemma and theorem numbers are not cited.

<a id="yao86"></a>
## yao86

Andrew Chi-Chih Yao.
"How to Generate and Exchange Secrets (Extended Abstract)."
*27th Annual Symposium on Foundations of Computer Science (FOCS 1986)*, 162–167, 1986. https://doi.org/10.1109/SFCS.1986.25 . Bibliographic data from the DOI record and secondary listings, cited as the customary origin of garbled circuits.
The full text was not inspected in this pass.

<a id="yap1983"></a>
## yap1983

Chee K. Yap.
"Some Consequences of Non-Uniform Conditions on Uniform Classes."
*Theoretical Computer Science* 26(3), 287–300, 1983. https://doi.org/10.1016/0304-3975(83)90020-8 . Bibliographic data from the library bibliography (`Yap1983`); the full text is paywalled and was not inspected, so no theorem number in Yap's paper is cited.
The manual attributes to it the collapse `coNP ⊆ NP/poly → PH = Σ₃` (`NP ⊆ coNP/poly → PH = Σ₃`), as cited in [Bodlaender, Jansen and Kratsch](#bodlaenderjansenkratsch2014), Theorem 2 (p. 6 of arXiv v1).

<a id="yates37"></a>
## yates37

Frank Yates.
*The Design and Analysis of Factorial Experiments*.
Imperial Bureau of Soil Science, Technical Communication No. 35, Harpenden, 1937.
Bibliographic metadata verified; no complete literature proof audit is asserted.

<a id="yekhanin12"></a>
## yekhanin12

Sergey Yekhanin.
*Locally Decodable Codes*.
Foundations and Trends in Theoretical Computer Science 6(3), 139–255, 2012. https://doi.org/10.1561/0400000030 . Definition 6.1 and Lemma 6.2 (§6.1.1, private information retrieval from perfectly smooth codes) were checked on 2026-11-08 against the author's draft at https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/LDC_now.pdf (90 PDF pages, SHA-256 `96609f6b46a0cdf08899df2900603b61c096e7678fa282d9757979f879b7efe6`); the numbering of the published monograph was not checked.
Checked firsthand against that same `LDC_now.pdf` draft on 2026-12-10 UTC for §5.3 ("Exponential lower bound for 2-query codes", printed pp. 63–65 / PDF pp. 67–69): Theorem 5.5 (Nayak QRAC bound, p. 64 / PDF p. 68) and Theorem 5.6 (`N ≥ 2^{Ω((1/2 - ε)^4 δ^2 k)}` for `(2, δ, ε)`-LDCs, p. 64 / PDF p. 68), cited by [TwoQueryExponential.lean](../CslibFrontier/Computability/LocallyDecodable/TwoQueryExponential.lean).

<a id="younger67"></a>
## younger67

Daniel H. Younger.
"Recognition and Parsing of Context-Free Languages in Time n³."
*Information and Control* 10(2), 189–208, 1967. https://doi.org/10.1016/S0019-9958(67)80007-X . Bibliographic metadata was checked on 2026-11-08; the article body was not inspected.
It is cited, with [Kasami 1965](#kasami65), as an original source of the CYK algorithm.

<a id="zachosheller1986"></a>
## zachosheller1986

Stathis Zachos and Hans Heller.
"A Decisive Characterization of BPP."
*Information and Control* 69(1–3), 125–135, 1986 (bibliography key `ZachosHeller1986`). https://doi.org/10.1016/S0019-9958(86)80044-4 . Bibliographic metadata only (`references.bib`); the full text was not inspected on disk in this pass, so no internal section, theorem, or page locator is asserted.

<a id="zagier2008"></a>
## zagier2008

Don Zagier.
"Elliptic Modular Forms and Their Applications."
In *The 1-2-3 of Modular Forms: Lectures at a Summer School in Nordfjordeid, Norway* (K. Ranestad, ed.), Universitext, 1–103, Springer, 2008 (bibliography key `Zagier2008`). https://doi.org/10.1007/978-3-540-74119-0_1 ; author's PDF https://people.mpim-bonn.mpg.de/zagier/files/doi/10.1007/978-3-540-74119-0_1/fulltext.pdf (103 pp., printed pp. 1–103, SHA-256 `95a76c0978676f85833317a553aaa0df91f4dd3545139bf89647b272fe83e33b`).
Checked visually on 2026-12-20 UTC against the author's PDF: §1.3 Proposition 2 Corollary 1 eq. (7) (p. 10) and §2.1 Proposition 4 Corollary (p. 15, recalled p. 18) establishing `dim M_4(Γ_1) = 1`, §2.2 Proposition 5 eq. (13) (pp. 16–17) giving `E_4(z) = 1 + 240 ∑ σ_3(n) q^n`, §3.1 eq. (32) (pp. 27–28) introducing `θ_3`, `θ_4`, `θ_2`, the vanishing of `θ_1` via `n ↦ -n - 1`, and the `z ↦ z + 1` and `z ↦ -1 / z` transformation laws of `(θ_2^4, -θ_3^4, θ_4^4)`, and §3.2 (pp. 31–34) defining `Λ_8 = E_8 ⊂ ℝ^8`, identifying `Θ_{Λ_8} = E_4`, and deriving the exact shell count `240 σ_3(n)` for `(x, x) = 2 n` (`n ≥ 1`, with `{0}` as the unique length-`0` vector).
Cited in [E8Theta.lean](../CslibFrontier/Foundations/Analysis/Lattice/E8Theta.lean) for `e8ThetaForm_eq_E4`, `e8Lattice_shell_zero`, `e8Lattice_shell_ncard`, and `e8Lattice_shell_ncard_pos`.

<a id="zak1983"></a>
## zak1983

Stanislav Žák.
"A Turing Machine Time Hierarchy."
*Theoretical Computer Science* 26(3), 327–333, 1983. https://doi.org/10.1016/0304-3975(83)90015-4 . Bibliographic metadata only (`references.bib`, key `Zak1983`); the full text was not inspected locally in this pass and no theorem locators are attributed here.
Cited in [LinearNondeterministicTime.lean](../CslibFrontier/Computability/Complexity/Classes/Hierarchy/LinearNondeterministicTime.lean) for lazy diagonalization proving `NTIME(id) ⊂ NTIME(n · g(n))` and in particular `NTIME(id) ⊂ NTIME(n · (log* n + 1))`.

<a id="zaman2015"></a>
## zaman2015

Asif Zaman.
"On the least prime ideal and Siegel zeros."
Preprint, arXiv:1506.01635v1 [math.NT], 2015 (bibliography key `Zaman2015`), https://arxiv.org/abs/1506.01635v1 . Checked on 2026-12-20 UTC and 2026-12-22 UTC against the arXiv PDF `arXiv:1506.01635v1 [math.NT] 4 Jun 2015` (25 pages, SHA-256 `9d1d403ab2d835fd9a865e2b352540b8458386ee4b2bab7a2360fe8fdb883e24`, rendered PNG pages `page-01.png` SHA-256 `04e88e55c42d557da6cce9c357a94f853af8a8d1d550265fdf408c146d853906`, `page-07.png` SHA-256 `70f5d054fbac20016c811da882379b61760d9296140dedaebec0f20d527ae242`, `page-08.png` SHA-256 `ddeab510f90c16d2183c9a292402ebe84301a06c818e563f3a93f7e373bedd98`, `page-09.png` SHA-256 `7803c50f25bf27bc12e3d0adffac951d6ad5adf56fea62807c4783e6f9e02bed`, `page-10.png` SHA-256 `5541b33a4f62e2da2a07ecef24bccdf9c8de85b81dc7ec5c297b36821ca3754e`, `page-11.png` SHA-256 `1a8ea6173b1bea4a19e89446f04d2cd0d441b72ac002ec524c0dd4814ca0607c`); locators use printed/PDF page numbers (1–25).
§2.1 (pp. 7–8, eqs. `(2.1)`–`(2.5)`): sieve notation on nonzero integral ideals `n` with summable non-negative weights `a_n`, sifted sum `S(A, z)`, Euler factor `V(z)`, ideal Möbius orthogonality `(2.1)`–`(2.2)`, combinatorial sieve inequalities `(2.3)`–`(2.4)` (the middle sum in `(2.3)` is printed as `∑_{d ∣ n} μ_K(d)` on p. 8, which would be `0` when `n` is a prime not dividing `P(z)`, whereas `∑_{d ∣ n} λ_d^- = 1`; the true combinatorial identity formalized in [Buchstab.lean](../CslibFrontier/Foundations/NumberTheory/ZeroDimensionalSieve/Buchstab.lean) sums over `d ∣ (n, P(z))`), and dimension condition `(2.5)`.
§2.2 (pp. 8–9, eqs. `(2.6)`–`(2.13)`): norm-respecting total prime ordering `(2.6)`, Rosser–Buchstab truncation sets `(2.7)` with arbitrary truncation thresholds `y_m`, and exact Buchstab identities `(2.8)`–`(2.10)` for `S(A, z)` and `(2.11)`–`(2.13)` for `V(z)`.
§2.3 (pp. 10–11, eq. `(2.14)`): Rosser–Iwaniec choice `y_m = D / N(p₁ ⋯ pₘ)` (top of p. 10) and Theorem 2.1 (Fundamental Lemma for Zero-Dimensional Sieves) for `κ = 0`, `C ≥ 1` (generalizing `C > 1`), and `0 ≤ X` (implicit in applications on p. 7), with signed remainders `R^±(D, z)` for all `D ≥ 1, z ≥ 2` and `N d < D`-filtered remainders requiring `1 < D` for the upper bound and `1 < D, z ≤ D` for the lower bound; closed-form `E₁(C; τ)`, `E₀(C; τ)` and remainder bound `|λ_d^±| ≤ 1` with qualitative Taylor Remark on p. 11 (for `0 ≤ τ < 1`, `evenTailIndex τ = 1` omits `n = 0` matching `(2.12)` and gives `errEvenBound C τ = E₀(C; τ) - C`, agreeing identically with p. 11's `E₀(C; τ)` for `τ ≥ 1`; `errOddBound_le_exp` and `errEvenBound_le_exp` are original explicit corollaries).
Cited in [IdealMoebius.lean](../CslibFrontier/Foundations/NumberTheory/ZeroDimensionalSieve/IdealMoebius.lean), [Buchstab.lean](../CslibFrontier/Foundations/NumberTheory/ZeroDimensionalSieve/Buchstab.lean), [FundamentalLemma.lean](../CslibFrontier/Foundations/NumberTheory/ZeroDimensionalSieve/FundamentalLemma.lean), [ZeroDimensionalSieve.lean](../CslibFrontier/Foundations/NumberTheory/ZeroDimensionalSieve.lean), and [ZeroDimensionalIdealSieve.lean](../CslibFrontierResults/Entries/ZeroDimensionalIdealSieve.lean).

<a id="zaslavsky1975"></a>
## zaslavsky1975

Thomas Zaslavsky.
"Facing Up to Arrangements: Face-Count Formulas for Partitions of Space by Hyperplanes."
*Memoirs of the American Mathematical Society* 1(154), 1975 (bibliography key `Zaslavsky1975`). https://doi.org/10.1090/memo/0154 . Bibliographic metadata checked via DOI/search records on 2026-12-07 UTC; the full text was not inspected on disk, so no internal theorem or page locator is asserted.
Cited in [LinearDecisionTree.lean](../CslibFrontier/Algorithms/Lean/Query/ThreeSum/LinearDecisionTree.lean) for the deletion–contraction bound on realized ternary sign patterns of `m` homogeneous linear forms in `d` variables over any ordered field (`zaslavskyCount_eq_sum`, `card_ternarySignPatterns_le`, `card_realizableLexPerms_le`).

<a id="zelikovsky1993"></a>
## zelikovsky1993

Alexander Z. Zelikovsky.
"An 11/6-Approximation Algorithm for the Network Steiner Problem."
*Algorithmica* 9(5), 463–470, 1993. https://doi.org/10.1007/BF01187035 . Bibliographic metadata comes from standard references; the full journal text was not inspected directly, so no internal theorem or page locator is asserted.
Cited by [SteinerTree/Zelikovsky.lean](../CslibFrontier/Algorithms/Lean/SteinerTree/Zelikovsky.lean) for the 3-restricted Steiner tree `5/3` structural bound and the greedy 3-star contraction `11/6`-approximation algorithm.

<a id="zhandry2025"></a>
## zhandry2025

Mark Zhandry.
"Quantum Money from Abelian Group Actions."
*TheoretiCS* 4, Art. 18, 2025, https://doi.org/10.46298/theoretics.25.18 ; preprint arXiv:2307.12120v5, 18 August 2025, https://arxiv.org/pdf/2307.12120.pdf (62 pp., SHA-256 `58fa00537d505dcfeae7b854e122fbf875a7f0dc5b7360306597996de6f5a936`, bibliography key `Zhandry2025`).
Checked firsthand against arXiv:2307.12120v5 on 2026-12-18 UTC: Section 2.3 (pp. 16–18, regular abelian group actions written additively), Assumption 2.4 (p. 18, DLog / Vectorization), Assumption 2.5 (p. 18, CDH / Parallelization), Assumption 2.6 (p. 18, DDH), and Remark 2.7 (p. 18, probabilistic family descriptions).
Cited in [GroupAction/Basic.lean](../CslibFrontier/Crypto/Computational/GroupAction/Basic.lean), [GroupAction/CSIDH.lean](../CslibFrontier/Crypto/Computational/GroupAction/CSIDH.lean), [GroupAction/Identification.lean](../CslibFrontier/Crypto/Computational/GroupAction/Identification.lean), and [assumptions.md](programs-crypto-and-probability/assumptions.md).

<a id="zhang05"></a>
## zhang05

Shengyu Zhang.
"On the power of Ambainis's lower bounds."
*Theoretical Computer Science* 339(2–3), 241–256, 2005. https://doi.org/10.1016/j.tcs.2005.01.019 ; open version arXiv:quant-ph/0311060v2, https://arxiv.org/abs/quant-ph/0311060 . Checked in arXiv:quant-ph/0311060v2 on 2026-11-11 (and Section 4 Theorem 11 on 2026-12-24): Section 1 Definition 1 and Theorem 3 (the per-endpoint weighted adversary `Alb₃`, proved in [WeightedAdversary.lean](../CslibFrontier/Computability/QueryComplexity/Quantum/WeightedAdversary.lean) via `one_sub_mul_sqrt_le_of_load_le_value`, `one_sub_two_mul_sqrt_mul_sqrt_le_of_load_le_value`, `one_sub_mul_sqrt_le_of_load_le`, and `one_sub_two_mul_sqrt_mul_sqrt_le_of_load_le`), Section 2 Theorem 5 (`Alb₂ ≤ Alb₃`, where [WeightedAdversary.lean](../CslibFrontier/Computability/QueryComplexity/Quantum/WeightedAdversary.lean) proves the properties of `WeightScheme.ofUnweighted` and [QuantumGeneralAdversary.lean](../CslibFrontierTests/QuantumGeneralAdversary.lean) applies them), and Section 4 Theorem 11 (the pairwise weighted adversary `Alb₄`, proved in [WeightedAdversary.lean](../CslibFrontier/Computability/QueryComplexity/Quantum/WeightedAdversary.lean) via `one_sub_mul_sqrt_le_of_load_mul_le_value`, `one_sub_mul_sqrt_le_of_load_mul_le`, and `one_sub_two_mul_sqrt_mul_sqrt_le_of_load_mul_le`, reducing internally to `Alb₃` by rescaling coordinate weights under the `0 < w p` guard).
The `Alb₃ ≤ ADV` mapping (`WeightScheme.le_spectralAdversary`) is an original proof; the cited Theorem 6 maps `Alb₃` to `√(N C_-(f))` instead.
Journal pagination was not inspected directly.

<a id="zhangkatzpapamanthou2016"></a>
## zhangkatzpapamanthou2016

Yupeng Zhang, Jonathan Katz, and Charalampos Papamanthou.
"All Your Queries Are Belong to Us: The Power of File-Injection Attacks on Searchable Encryption."
*25th USENIX Security Symposium (USENIX Security 16)*, 707–720, USENIX Association, 2016 (bibliography key `ZhangKatzPapamanthou2016`).
Bibliographic metadata only (`references.bib`); the full text was not inspected locally in this pass and no internal theorem or page locators are asserted here.
Cited in [ForwardBackwardPrivacy.lean](../CslibFrontier/Crypto/Protocols/SSE/ForwardBackwardPrivacy.lean) for the file-injection attack separating deterministic-token dynamic SSE from forward-private dynamic SSE.

<a id="zhangyeung1997"></a>
## zhangyeung1997

Zhen Zhang and Raymond W. Yeung.
"A non-Shannon-type conditional inequality of information quantities."
*IEEE Transactions on Information Theory* 43(6), 1982–1986, 1997. https://doi.org/10.1109/18.641561 . Bibliographic metadata verified against the Crossref DOI record on 2026-12-06 UTC; the paywalled IEEE Xplore PDF was not inspected locally, and the convex-cone property of $\overline{\Gamma^*_n}$ is consulted via [zhangyeung1998](#zhangyeung1998), Section I, p. 1442, and Section IV, Lemma 3, p. 1448, and [matuscsirmaz2016](#matuscsirmaz2016), Section 1, p. 1 (citing [44, Theorem 1]).
Cited in [AlmostEntropicCone.lean](../CslibFrontier/Probability/AlmostEntropicCone.lean) for `entropicRegion_add_mem`, `almostEntropicCone_add_mem`, `almostEntropicCone_smul_mem`, and `convex_almostEntropicCone`, and in [EntropicConeNonClosure.lean](../CslibFrontier/Probability/EntropicConeNonClosure.lean) for `entropic_xor3_eq_logb_nat` and `entropicRegion_ssubset_almostEntropic` (non-closure $\Gamma^*_n \subsetneq \overline{\Gamma^*_n}$ for all $n \ge 3$).

<a id="zhangyeung1998"></a>
## zhangyeung1998

Zhen Zhang and Raymond W. Yeung.
"On characterization of entropy function via information inequalities."
*IEEE Transactions on Information Theory* 44(4), 1440–1452, 1998. https://doi.org/10.1109/18.681320 ; open copy hosted at Cornell https://www.cs.cornell.edu/courses/cs783/2007fa/papers/ZYnonShannon.pdf . Checked firsthand on 2026-12-06 UTC against the Cornell PDF (13 pages, printed pp. 1440–1452, 623,000 bytes, SHA-256 `4f61aae8b12c149ba1fabebb4fe9b6bb8765e861033264ea57c0092ce934f38a`): Section I (p. 1442, citing [zhangyeung1997](#zhangyeung1997) that `closure (Γ*_n)` is a convex cone) and Section IV, Lemma 3 (p. 1448, restating closure of `closure (Γ*_n)` under addition and positive scaling), Section II, Theorem 3, eqs. (20)–(21) (p. 1442, matching `zhangYeungExpr_eq_classic`, `zhangYeung_ineq_entropic`, `zhangYeung_ineq_almostEntropic`, and `zhangYeung_ineq_pmf` under `(X, Y, Z, U) = (A, B, C, D)` for finite-alphabet `PMF`s, whereas the paper states "discrete" random variables), and Section II, Theorem 4, eq. (26) (p. 1443, proving `closure (Γ*_n) ≠ Γ_n` for all `n ≥ 4` via the 4-variable witness `vamos4Vec` with scale `a = 1`, lifted to `n ≥ 4` in `almostEntropicCone_ne_polymatroids`).
Cited in [NonShannon.lean](../CslibFrontier/Probability/NonShannon.lean) and [AlmostEntropicCone.lean](../CslibFrontier/Probability/AlmostEntropicCone.lean).

<a id="zhou2026dynamicallysuboptimal"></a>
## zhou2026dynamicallysuboptimal

Renfei Zhou.
"Dynamically Suboptimal: Lean 4 Proofs of Linear Upper Bounds for Splay and Greedy Binary Search Trees."
GitHub repository `orbitingflea/dynamically-suboptimal`, commit `cec89367d5137bf8334b522171bdb377db2ac8cf` (2026-12-07 UTC, Apache 2.0, unrefereed AI-generated Lean 4 formalization, bibliography key `Zhou2026DynamicallySuboptimal`), https://github.com/orbitingflea/dynamically-suboptimal/tree/cec89367d5137bf8334b522171bdb377db2ac8cf . `DynamicallySuboptimal/Abstract.lean` (definitions at lines 24–66 and 160–230, results at lines 359–364, 375–383, and 406–411) was independently checked by `reviewer-codex-edemaine-12276-8e1c898a` on 2026-12-08 UTC in PR #12276 against `weaklyVisible_linear`, `exists_positiveRowCostFrom_le_mul_length_of_avoidsPermutation`, and `exists_greedy_traversal_linear`; definitions at lines 24–66 and 68–124 and results at lines 368–373, 392–397, and 399–404 were independently checked by automated non-author review on 2026-12-08 UTC in PR #12383 (https://github.com/cslib-community/cslib-frontier/pull/12383#issuecomment-7507049716) against `exists_splaySeqRotations_le_of_avoidsPattern`, `exists_splayStrategy_linear_of_avoidsPattern`, `exists_splay_traversal_linear`, `splayAccessSeq_patternAvoiding_linear`, and `splayAccessSeq_traversal_linear`; definitions at lines 24–158 and 160–202 and results at lines 422–434 and 436–440 were independently checked by automated non-author review on 2026-12-08 UTC in PR #12435 (https://github.com/cslib-community/cslib-frontier/pull/12435#issuecomment-7509684873) against `exists_splay_splitCost_linear`, `exists_splay_splitRotations_linear`, `splitCost_eq_splitRotations_add_length`, `exists_greedy_split_linear`, and `exists_greedy_split_from_heights_linear`; definitions at lines 24–66, 160–203, and 261–352 and results at lines 454–459 were independently checked (prior to the `KeyedOp` record refactor) by automated non-author review on 2026-12-08 UTC in PR #12483 (https://github.com/cslib-community/cslib-frontier/pull/12483#issuecomment-7511895097) against `exists_greedy_dequeCost_linear` and `exists_greedy_dequeCost_fromTree_linear`; definitions at lines 24–66 and 232–305 and results at lines 444–452 were independently checked (prior to the `KeyedOp` record refactor) by automated non-author review on 2026-12-08 UTC in PR #12483 (https://github.com/cslib-community/cslib-frontier/pull/12483#issuecomment-7513855161) against `exists_splay_dequeCost_linear`, `exists_splay_dequeRotations_linear`, `exists_keyed_splay_dequeCost_linear`, and `exists_keyed_splay_dequeRotations_linear`.
Cited in [PatternLinear.lean](../CslibFrontier/DataStructure/SplayTree/Geometry/PatternLinear.lean), [Traversal.lean](../CslibFrontier/DataStructure/SplayTree/Geometry/Traversal.lean), [PatternLinear.lean](../CslibFrontier/DataStructure/SplayTree/PatternLinear.lean) (`exists_splaySeqRotations_le_of_avoidsPattern`, `exists_splayStrategy_linear_of_avoidsPattern`, `exists_splay_traversal_linear`, lines 368–373, 392–397, and 399–404), [WordRAMPatternLinear.lean](../CslibFrontier/DataStructure/SplayTree/WordRAMPatternLinear.lean) (`splayAccessSeq_patternAvoiding_linear`, `splayAccessSeq_traversal_linear`), [Split/Splay.lean](../CslibFrontier/DataStructure/SplayTree/Split/Splay.lean) (`exists_splay_splitCost_linear`, `exists_splay_splitRotations_linear`, `splitCost_eq_splitRotations_add_length`, lines 422–434), [Split/Greedy.lean](../CslibFrontier/DataStructure/SplayTree/Split/Greedy.lean) (`exists_greedy_split_linear`, `exists_greedy_split_from_heights_linear`, lines 436–440), [Deque/SplayTheorem.lean](../CslibFrontier/DataStructure/SplayTree/Deque/SplayTheorem.lean) (`exists_splay_dequeCost_linear`, `exists_splay_dequeRotations_linear`, `exists_keyed_splay_dequeCost_linear`, `exists_keyed_splay_dequeRotations_linear`, lines 444–452), and [Deque/Greedy.lean](../CslibFrontier/DataStructure/SplayTree/Deque/Greedy.lean) (`exists_greedy_dequeCost_linear`, `exists_greedy_dequeCost_fromTree_linear`, lines 454–459).

<a id="zimin1984"></a>
## zimin1984

A. I. Zimin.
"Blocking sets of terms."
*Mathematics of the USSR-Sbornik* 47(2), 353–364, 1984 (English translation of *Mat.
Sb.
(N.S.)* 119(161), no. 3, 363–375, 1982; bibliography key `Zimin1984`). https://doi.org/10.1070/SM1984v047n02ABEH002647 . Bibliographic metadata verified via Crossref on 2026-11-30 UTC; Theorem 1 was checked against the Math-Net.Ru English translation PDF (`sm2889_eng.pdf`) during PR #9392 review, while exact internal page locators were not locally inspected.
Cited by [Avoidability.lean](../CslibFrontier/Foundations/Combinatorics/Words/Avoidability.lean) and [Zimin.lean](../CslibFrontier/Foundations/Combinatorics/Words/Zimin.lean).

<a id="zivlempel77"></a>
## zivlempel77

Jacob Ziv and Abraham Lempel.
"A Universal Algorithm for Sequential Data Compression."
*IEEE Transactions on Information Theory* 23(3), 337–343, 1977. https://doi.org/10.1109/TIT.1977.1055714 . Bibliographic data from the DOI record and secondary summaries.
It is cited as the origin of the sliding-window code that writes each phrase as (pointer, length, next symbol).
The paper's text was not inspected, and its bounded lookahead and fixed-width codewords are not formalized.

<a id="zivlempel78"></a>
## zivlempel78

Jacob Ziv and Abraham Lempel.
"Compression of Individual Sequences via Variable-Rate Coding."
*IEEE Transactions on Information Theory* 24(5), 530–536, 1978. https://doi.org/10.1109/TIT.1978.1055934 . Bibliographic data from the DOI record and secondary summaries.
The incremental parsing rule (each phrase is the shortest new prefix) is attributed through [Cover and Thomas](#coverthomas06); the paper's text was not inspected in this pass.

<a id="zpzs24"></a>
## zpzs24

Mingxun Zhou, Andrew Park, Wenting Zheng and Elaine Shi.
"Piano: Extremely Simple, Single-Server PIR with Sublinear Server Computation."
*2024 IEEE Symposium on Security and Privacy (SP)*, 4296–4314, 2024. https://doi.org/10.1109/SP54263.2024.00055 ; full version (author order Mingxun Zhou, Andrew Park, Elaine Shi and Wenting Zheng): Cryptology ePrint Archive, Paper 2023/452, https://eprint.iacr.org/2023/452.pdf . Checked against the full ePrint version on 2026-11-12: Section 2 and Section 3.1–3.2 (Figure 1 on p. 6, Definition 3.1 on pp. 7–8, Theorems 3.2–3.4 on pp. 8–9), Appendix A (pp. 20–21, Figure 3 compacted query offsets and `√n`-parity server replies), and Appendix C.1–C.2 (pp. 24–26, Theorem C.1 and Lemma C.2).
Outside-fleet [agent source check](https://github.com/cslib-community/cslib-frontier/pull/10929#pullrequestreview-6211186466) on 2026-12-06 against the 12 November 2023 revision of ePrint 2023/452: §3.2 (pp. 8–9) and Appendix C (pp. 24–27, including Lemma C.2 on pp. 24–26 and Theorem C.3 on pp. 26–27).
The library packages the Figure 1 `HintTable` client as a single ideal-random-set `Preprocessing.Scheme` (`pianoIdealScheme`, with replacement and backup entries sharing one per-chunk counter `used` that advances on every query while `used x.1 < M₂`, and a fresh uniform dummy query once `used x.1 ≥ M₂`), proving both availability-conditioned deterministic correctness (`HintTable.isCorrectFrom_pianoIdealScheme_of_canAnswerSeq` under `CanAnswerSeq`) and exact adaptive multi-query perfect privacy (`isPerfectlyPrivateWith_pianoIdealScheme`) on that same scheme, together with the exact bit-alphabet online communication counts.
In `CslibFrontier/Crypto/Protocols/PIR/Preprocessing/PianoFailure.lean`, the library further proves fixed-list marginal primary-table uniformity (`eval_primarySets_runOnlineSteps_pianoIdealScheme`), single-step and deterministic chunk-capped failure bounds (`toOuterMeasure_noHint_uniform_toReal`, `toOuterMeasure_not_canAnswerSeq_pianoIdealScheme_le`, `toOuterMeasure_runQueries_pianoIdealScheme_ne_le`), and the ideal-random-set with-replacement joint `(M₁, M₂)` failure-rate bound over `Q` independent uniform queries (`toOuterMeasure_runQueries_replicate_pianoIdealScheme_ne_le`, `toOuterMeasure_runQueries_replicate_pianoIdealScheme_ne_le_exp`).
In `CslibFrontier/Crypto/Protocols/PIR/Preprocessing/Piano.lean` and `CslibFrontier/Crypto/Protocols/PIR/Preprocessing/PianoAvailability.lean`, the library proves ideal-random-set adaptive primary-table uniformity conditional on seen server messages (`eval_realAdaptiveWithPrimarySets_pianoIdealScheme`, `toOuterMeasure_adaptive_noHint_pianoIdealScheme_eq`; Lemma C.2, pp. 24–26) and the ideal-random-set without-replacement distinct-index failure bound under a uniform random permutation (`toOuterMeasure_runQueries_embedding_pianoIdealScheme_ne_le`, `toOuterMeasure_runQueries_perm_pianoIdealScheme_ne_le`, `toOuterMeasure_runQueries_perm_pianoIdealScheme_ne_le_exp`; Theorem C.3, pp. 26–27).
In `CslibFrontier/Crypto/Protocols/PIR/Preprocessing/PianoPRF.lean`, the library instantiates `Concrete.pianoWithTables` with a uniform computational pseudorandom function (`PseudorandomFunctionOver inLen ℓ family`, via `prgFromPRF` and `decodePianoWord`), proves `pianoWithTables` and `pianoPRFScheme` availability-conditioned correctness (`valid_of_mem_support_preprocess_pianoWithTables`, `isCorrectFrom_pianoWithTables_of_canAnswerSeq`, `isCorrectFrom_pianoPRFScheme_of_canAnswerSeq`), and proves an honest-answer word-channel computational adaptive privacy step toward Theorems 3.2 and C.1 (pp. 8–9 & 24–26) against uniform strict oracle-PPT servers (`isPPT_pianoPrivacyDistinguisher`, `pianoPRF_adaptivePrivate`, `pianoPRF_adaptivePrivate_canonical`), via `pianoSchemeOracle`, which feeds honest `P.answer db q` to `P.refresh` without placing `db` on `adv`'s input tape; the relation to arbitrary malicious server answers is argued in prose only (`query`, `primarySets`, `replOffsets`, `backupSets`, and `used` never read `primaryParities`), dummy queries after `M₂` exhausted entries stay truly uniform, chunk indices are sent in unary, and the hint table is materialized via `prgFromPRF`.
Theorems 3.2 and C.1 themselves (malicious-answer channel), PRF/PRP-instantiated Theorem 3.3, pipelining, the Appendix A server algorithm, and Theorem 3.4 storage and runtime bounds remain open ([#6041](https://github.com/cslib-community/cslib-frontier/issues/6041)).

<a id="zre15"></a>
## zre15

Samee Zahur, Mike Rosulek, David Evans.
"Two Halves Make a Whole: Reducing Data Transfer in Garbled Circuits Using Half Gates."
*Advances in Cryptology – EUROCRYPT 2015*, Lecture Notes in Computer Science 9057, 220–250, 2015. https://doi.org/10.1007/978-3-662-46803-6_8 . Full version: Cryptology ePrint Archive, Report 2014/756, https://eprint.iacr.org/2014/756 . Checked on 2026-11-15 against the ePrint PDF of March 16, 2015, headed "In 34th Eurocrypt, Sofia, Bulgaria, April 2015" (28 pages, SHA-256 `789ecaf8651b6dc8341d6033f951d76c0e6f4b04427cdde26cf91ecfb0af3083`); locators use its printed page numbers, which are also its PDF page numbers.
P. 8: the hash `H : {0,1}^k × ℤ → {0,1}^k` used with a unique public index for each group of calls.
§4, p. 10: the opening remark that for circuits of AND and XOR gates everything about `f` is public, so no separate `Φ(f)` is defined, and §4.1, Definition 1: circular correlation robustness, with the oracle `Circ_R(x, i, b) = H(x ⊕ R, i) ⊕ bR` for `R ∈ {0,1}^(k−1)1`, a random function `Rand` with `k`-bit output, legal query sequences that never ask one `(x, i)` with different `b`, polynomial-time adversaries and negligible advantage; the adversary has unrestricted access to `H`.
P. 11: Definition 3, circular correlation robustness for naturally derived keys.
P. 12: Definition 3 is a restricted version of Definition 1, and Theorem 1 states that the scheme satisfies `obv.simS` and `prv.simS` (the notions of [bhr12](#bhr12)) for any `H` with correlation robustness for naturally derived keys.
`Computational/CircularCorrelationRobust.lean` formalizes Definition 1 with the differences listed in the [assumptions inventory](programs-crypto-and-probability/assumptions.md).
P. 9: Figure 2, the garbling scheme, whose hash calls at AND gates are numbered by `NextIndex`.
Pp. 12–14: the proof of Theorem 1, a chain of hybrids from the simulator to the real garbling; Fig. 3 (p. 13) gives the simulator `S` and the hybrid `G₁^O`, which knows the input, samples the labels the evaluator holds and, at each AND gate, asks its oracle `(W_a, j, v_b ⊕ lsb W_b)` and `(W_b, j', v_a)` on the labels `W_a`, `W_b` it holds.
`Garbling/HalfGates/Reduction.lean` follows `G₁^O` (checked on 2026-11-15 against the same PDF, by the author of that module).
The per-instance concrete reduction step of `Garbling/HalfGates/Privacy.lean` is still cited at paper level.

