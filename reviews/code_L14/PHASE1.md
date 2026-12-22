# Phase 1 (written before opening the memo)

What a correct proof must handle, with my own prediction of each point.

P1. Statement 1: formal. prod_j prod_k(1+r_k x_j) = sum_lambda m_lambda(r)e_lambda(x). E-K from m_(b+d,b)=sum_k q_k^b(p_d-r_k^d).
    K must be rewritten as 3 s_3^b (b=d), s_3^b p_(d-b)(r), or s_3^d p_(b-d)(q).
P2. J truncates at t^3 only because i_4=0 (4c); w(sink)=degree of sink requires the "sink equidistribution" of
    acyclic orientations (Greene-Zaslavsky) and Delta>=0 (4b). 4b and 4c are finite: 6-vertex and 8-vertex graphs.
P3. Inserted e goes on top, so e is a source; e is a second sink unless it fails to commute with something. Same for u.
    Sinks preserved => w(sink) constant along a path (base M0 nonempty). For M empty the sink is a pair, w=1.
P4. k after insertion = 1 + surviving old peelable pairs + MIXED pairs (e,v'), (e',u). Mixed ones must be excluded:
    (e,v'): v' nonadjacent to e => v'~u by alpha<=3 => v' no longer a source.
    (e',u): e' still a source => commutes with e => e u e' contains a triple, all nonadjacent to u => stable 4-set.
P5. Old pair (e',v') survives iff e' commutes with e AND v' not adjacent to u.
P6. Peelable pairs form a matching (same argument as P4), and D has <=3 sources, so p<=3.
P7. p=0 with both heaps nonempty: (II) can FAIL there. G = triangle xyu + edge zv + isolated w, D={x}, M={yz}, T=uvw.
    So the proof must say p>=1 whenever both heaps are nonempty (last inserted pair is always peelable).
P8. p=1: (6). p=2: (6) twice; same u => k=1, different u => 1/2+1/2.
P9. p=3: using (6) alone gives only 1/2+1/3 = 5/6 if two of the three u's coincide. Must use (4c) to make all three u valid.
P10. First step: b=d all three u, k=1 each, total 3. d>b needs u~D; b>d needs 2nd half of (6), or a big piece.
P11. (I): path -> (target, peeling sequence) injective, product of 1/k exactly the sequence probability; sequences that end in
     an illegal residue or get stuck only lose probability, so the inequality direction is right.
P12. Recursion for 3 parts: G-T stays CN-free, alpha<=3; ends at 2 parts, 1 part or empty. alpha<=2: K=0.
