# Referee report

## First (and only) step found that does not follow
Location: manuscript.tex line 2177, Section "Proof of the main theorem", proof of Theorem B:thm:main, Step 3.

> "The case alpha(G)>=4. Each component G_i is connected, with no induced claw and no induced net, so Theorem B with mu=1 shows that G_i is e-positive."

Theorem B requires alpha(G_i)>=4 for the graph it is applied to. Only alpha(G)>=4 is assumed, and alpha(G) is the sum of the
alpha(G_i), so a component can have alpha(G_i)<=3. Examples: four isolated vertices (alpha(G)=4, each alpha(G_i)=1), or the
manuscript's own 2H (Example B:ex:alpha: alpha(2H)=6, alpha(H)=3). H is connected, claw-free, net-free, non-PCA and has no crossing
homogeneous pair, so the argument for Theorem B really does not cover it. The missing hypothesis is not cosmetic.

The theorem still follows from Theorems A and B. Repair: split on alpha(G_i) for each component, not on alpha(G).
If alpha(G_i)<=3 use Theorem A; if alpha(G_i)>=4 use Theorem B (G_i is connected). Then use Lemma B:lem:mult(b).
Step 2 and the closing sentence of the proof should be reworded to match.

## Further steps
None found.

## Coverage
Re-derived by hand, step by step: Part A Sections 3-7 (all K4/sun lists in Lemmas split and i4, the type table, Lemma choose,
the local sum, the outgoing/incoming weight bounds); Part B Sections 8-12 (blow-up, averaging identity, C4 lemma, forced
closure, classes, linking graph, comparison, interval lemma, arcs, structure theorem, reduction, induction) and Section 14.
Checked more lightly: Section 2 bridge lemma and the worked examples (claw, net, K_{1,4}, extended net, H).
Only read: abstract, remarks, hypothesis-use tables. No computer check was run.
