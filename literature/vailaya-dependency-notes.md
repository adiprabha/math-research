# External dependency: Vailaya, "Proper circular arc graphs are e-positive", arXiv:2609.33124 (source in src/2609.33124)

Director's READ-ONLY pass, 2026-12-22 02:05–02:10 UTC. Scope: statements and the proof of the positivity theorem's last
step only. NOT done: line-by-line audit of Sections 3–5 (colour matrices, change of basis U_k, Prop. `finite`);
cloning or building the Lean repository (an agent launch for that was blocked by the session's auto-mode classifier;
needs the owner's approval); re-fetching arXiv to see whether a version after the downloaded one exists.

## What the paper states (quoted from the TeX source)
- Definition: "A proper circular arc graph is then the intersection graph of finitely many arcs of a circle, none of
  which contains another." No connectivity or other hypothesis.
- Lemma `lem:pca`: every proper circular arc graph is tr(G,(n+1..n+k),(1..k)) for a natural unit interval graph G on
  [n+k] whose first k and last k vertices form cliques (cut the circle at a point p meeting k arcs).
- Theorem `thm:pca` (= "Theorem 21" in the Lean file's numbering): for Γ = tr 𝐆 a proper circular arc graph and any N,
  X_Γ(x_1..x_N) = tr M_𝐆^(N), "which is e-positive. In particular, Γ is e-positive."
  Positivity argument: entries are Laurent polynomials in e_1..e_N with nonnegative coefficients; the trace is a
  polynomial; e_i algebraically independent ⇒ e-positive. (Confirmed by me that this last inference is sound: a
  Laurent polynomial with nonnegative coefficients that equals a polynomial in algebraically independent e_i is that
  polynomial, with the same coefficients.)
- This is ordinary e-positivity of X_Γ (q = 1), not a quasisymmetric refinement; the paper says the q-version remains open.
- Lean challenge file (src/2609.33124/Challenge.lean), statement `pca_epositive`: for every finite simple graph G with
  `IsPCA G` (closed arcs [s_v, s_v+ℓ_v] on ℝ/ℤ, 0 ≤ ℓ_v < 1, no arc contains another, adjacency ⟺ distinct and
  intersecting) there is a polynomial P with nonnegative coefficients with X_G(x_1..x_N) = P(e_1,e_2,…) for every N.
  The file claims a comparator run re-checks proofs with the Lean kernel and nanoda and only standard axioms. I have
  NOT run or built anything; this is the author's claim.

## Assessment for our use (L8(b), L13)
- The statement we need — every proper circular arc graph in the standard sense, connected or not, twins allowed,
  K_n / cycles / cycle powers included — is exactly what the paper and its Lean statement assert. No hidden hypothesis
  found in the statements.
- Trust level: preprint (not peer reviewed as far as we know) + author-supplied formalization, not built by us.
  It depends on Hikita's tableau rule only through its own re-proof (the paper says it re-proves unit interval
  e-positivity without the modular law); that claim is unaudited by us.
- Our L7 uses the same definition of the class (intersection graphs of arc families with no containment).
