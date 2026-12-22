import os,subprocess,shutil,sys
src=open('/home/user/math-research/manuscript/fhm-proof.tex').read()
def rep(s,old,new):
    assert s.count(old)==1,(s.count(old),old[:60]); return s.replace(old,new)
# Plant 1: Lemma i4 Step 8, K4 claimed with a missing edge (f2h1 not available)
o1=r"""\Step{8} \emph{Case (B): $f_2g_2$ is a $B$-edge.} If it is not, then $f_2h_1$ is a $B$-edge by Step 7. Then $e_2f_2$ is not a $B$-edge: otherwise $e_1e_2f_2h_1$ would be a $K_4$, with edges $e_1e_2,e_1f_2,e_1h_1,e_2h_1,f_2h_1$ and $e_2f_2$ \ALPHA. The set $e_2g_1g_2$ is a triple, with edges $e_2g_1,e_2g_2,g_1g_2$, and $f_2$ is not in it. By
Lemma~\ref{A:lem:translate}(b) \CLAW, $f_2$ is $B$-adjacent to one of $e_2,g_1,g_2$. It is not $B$-adjacent to $e_2$, as just shown, nor to $g_1$, by Step 6. So $f_2g_2$ is a $B$-edge after all."""
n1=r"""\Step{8} \emph{Case (B): $f_2g_2$ is a $B$-edge.} First, $e_2f_2$ is not a $B$-edge: otherwise $e_1e_2f_2h_1$ would be a $K_4$, with edges $e_1e_2,e_1f_2,e_1h_1,e_2h_1$ from Step 5 and $e_2f_2$ \ALPHA. The set $e_2g_1g_2$ is a triple, with edges $e_2g_1,e_2g_2,g_1g_2$, and $f_2$ is not in it. By
Lemma~\ref{A:lem:translate}(b) \CLAW, $f_2$ is $B$-adjacent to one of $e_2,g_1,g_2$. It is not $B$-adjacent to $e_2$, as just shown, nor to $g_1$, by Step 6. So $f_2g_2$ is a $B$-edge."""
# Plant 2: Lemma localsum Step 7, distinctness of u_1,u_2,u_3 silently assumed
i=src.index(r"\Step{7} \emph{$p=3$.} Let $u\in T$ be arbitrary."); j=src.index(r"\end{proof}",i)
o2=src[i:j]
n2=r"""\Step{7} \emph{$p=3$.} By Step 4, for each $i\in\{1,2,3\}$ the choice $u_i$ is valid and covers $P_i$. So at most two of the three peelable pairs survive $u_i$, and $k(u_i)\le3$. The sum is at least $\frac13+\frac13+\frac13=1$.
"""
# Plant 3: Lemma reduction (c), last bullet uses b_2 which is not a vertex of G'
o3=r"""\item If $P\cap A\ne\emptyset$ and $P\cap B\neq\emptyset$, let $P'=Q\cup\{a_2,b_1\}$; it is stable because $Q$ is anticomplete to $A$ and to $B$ and $a_2\nadj b_1$."""
n3=r"""\item If $P\cap A\ne\emptyset$ and $P\cap B\neq\emptyset$, let $P'=Q\cup\{a_1,b_2\}$; it is stable because $Q$ is anticomplete to $A$ and to $B$ and $a_1\nadj b_2$."""
# Plant 4: Lemma pca-blow without thickening (fails for arcs of length 0 and arcs meeting in one point)
i=src.index(r"\Step{2} \emph{Thickening.}"); j=src.index(r"\end{proof}",i)
o4=src[i:j]
n4=r"""\Step{2} \emph{The arc of the twin.} Let $s,l$ represent $H$ as in the definition of a PCA graph, and write $I_u=\Arc(s(u),l(u))$. Put $L=l(v)$ and $t=s(v)$. For $\varepsilon>0$ let
$I'=\Arc(t+\varepsilon,\,L)$ be the arc $I_v$ shifted by $\varepsilon$. We assign $I'$ to $v'$ and keep $I_u$ for $u\in V(H)$, and check that (i) and (ii) hold for $H^{+v}$ if $\varepsilon$ is small enough.
Finitely many conditions on $\varepsilon$ occur.
\begin{itemize}
\item \emph{Condition (i) for $v,v'$.} Let $0<\varepsilon<1-L$. The point $t$ of $I_v$ is
not in $I'$: otherwise $t+k\in[t+\varepsilon,t+\varepsilon+L]$ for some integer $k$, but $k\le0$ is impossible because
$\varepsilon>0$ and $k\ge1$ is impossible because $\varepsilon+L<1$. The point $t+\varepsilon+L$ of $I'$ is not in
$I_v$: otherwise $t+\varepsilon+L+k\in[t,t+L]$ for some integer $k$, but $k\ge0$ is impossible because
$\varepsilon>0$ and $k\le-1$ is impossible because $\varepsilon+L<1$. So neither arc contains the other.
\item \emph{Condition (ii) for $v,v'$.} The point $t+\varepsilon$ lies in $I'$, and it lies in $I_v$ as soon as $\varepsilon\le L$. So the two arcs meet, as required since $v\sim v'$.
\item \emph{Condition (i) for $u\ne v$ and $v'$.} There is a point $x\in I_u\setminus I_v$; as $I_v$ is closed, $x$ has
positive distance from $I_v$, and if $\varepsilon$ is smaller than this distance then $x\notin I'$. So
$I_u\not\subseteq I'$. There is a point $y\in I_v\setminus I_u$, at positive distance from
$I_u$; if $\varepsilon$ is smaller than this distance then $y+\varepsilon\in I'\setminus I_u$. So
$I'\not\subseteq I_u$.
\item \emph{Condition (ii) for $u\ne v$ and $v'$.} If $u\sim v$, then $I_u\cap I_v\ne\emptyset$. Neither of the two arcs contains the other, so $I_u\cap I_v$ contains an end point of $I_v$ and an end point of $I_u$, and the arc $I_v$ can be
moved by any sufficiently small amount without losing contact with $I_u$. So $I'$ meets $I_u$ if $\varepsilon$ is small enough, as required since $u\sim v'$. If $u\nadj v$, then
$I_u$ and $I_v$ are disjoint compact sets, and $I'\cap I_u=\emptyset$ as soon as $\varepsilon$ is
smaller than their distance, as required since $u\nadj v'$.
\end{itemize}
For pairs of vertices of $H$ conditions (i) and (ii) hold by assumption. So $H^{+v}$ is PCA.
"""
docs={'doc1':rep(src,o3,n3),'doc2':src,'doc3':rep(src,o1,n1),'doc4':rep(src,o4,n4),'doc5':rep(src,o2,n2)}
for d,s in docs.items():
    os.makedirs(d,exist_ok=True); open(f'{d}/manuscript.tex','w').write(s)
    for _ in range(3):
        r=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','manuscript.tex'],cwd=d,capture_output=True,text=True)
    assert r.returncode==0,(d,r.stdout[-800:])
    for e in ('aux','log','out'):
        try: os.remove(f'{d}/manuscript.{e}')
        except FileNotFoundError: pass
    print(d,len(s),[l for l in r.stdout.splitlines() if 'Output written' in l or 'undefined' in l])
