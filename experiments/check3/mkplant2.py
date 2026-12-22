import os,subprocess
src=open('/home/user/math-research/manuscript/fhm-proof.tex').read()
def rep(s,old,new):
    assert s.count(old)==1,(s.count(old),old[:70]); return s.replace(old,new)
# Q1: heap proposition: disjointness of supports dropped
q1=src
q1=rep(q1,r"""If $m_g,m_h\geq1$ for two distinct pieces $g,h$ whose supports intersect, then
$\psi(x)=0$, because $z^{\supp(g)}z^{\supp(h)}=0$. This includes the case of two distinct pieces with the same support. So $\psi(x)\neq0$ only if $x=x^A$ for a set $A$ of pieces with pairwise disjoint supports, and then $\psi(x^A)=t^{w(A)}z^{\supp(A)}$, where""",
r"""So $\psi(x)\neq0$ only if $x=x^A$ for a set $A$ of pieces, and then $\psi(x^A)=t^{w(A)}z^{\supp(A)}$, where""")
q1=rep(q1,r"""summed over all non-empty sets $A$ of pieces with pairwise disjoint supports. Different sets $A$ are counted separately, even if they have the same support.""",
r"""summed over all non-empty sets $A$ of pieces. Different sets $A$ are counted separately, even if they have the same support.""")
# Q2: algebra slip in the formula for K (case b>d)
q2=src
q2=rep(q2,r"""K=\begin{cases}\epsilon_3^{\,d}\;p_{b-d}(q)&\text{if }b>d,""",r"""K=\begin{cases}\epsilon_3^{\,b}\;p_{b-d}(q)&\text{if }b>d,""")
q2=rep(q2,r"""If $b>d$, then $q_k^br_k^d=\epsilon_3^dq_k^{b-d}$.""",r"""If $b>d$, then $q_k^br_k^d=\epsilon_3^bq_k^{b-d}$.""")
q2=rep(q2,r"""$\phi(K)=s_3^d\,\phi(p_{b-d}(q))$. By \eqref{A:eq:product}, its coefficient at $z^V$ is the sum, over the ordered lists $(T_1,\dots,T_d)$""",r"""$\phi(K)=s_3^b\,\phi(p_{b-d}(q))$. By \eqref{A:eq:product}, its coefficient at $z^V$ is the sum, over the ordered lists $(T_1,\dots,T_d)$""")
# Q3: connectivity in the reduction lemma: theta(a)=a_2, but a_2 is not adjacent to b_1
q3=src
q3=rep(q3,r"""$\theta(a)=a_1$ for $a\in A$, $\theta(b)=b_1$ for $b\in B$.""",r"""$\theta(a)=a_2$ for $a\in A$, $\theta(b)=b_1$ for $b\in B$.""")
q3=rep(q3,r"""If $v,w\in A$, then $\theta(v)=\theta(w)=a_1$.""",r"""If $v,w\in A$, then $\theta(v)=\theta(w)=a_2$.""")
q3=rep(q3,r"""If $v\in A$ and $w\in B$, then $\theta(v)=a_1\sim b_1=\theta(w)$.""",r"""If $v\in A$ and $w\in B$, then $\theta(v)=a_2\sim b_1=\theta(w)$.""")
q3=rep(q3,r"""If $v\in U$ and $w\in A$, then $v$ is complete to $A$ by homogeneity, so $v\sim a_1$.""",r"""If $v\in U$ and $w\in A$, then $v$ is complete to $A$ by homogeneity, so $v\sim a_2$.""")
q3=rep(q3,r"""any two vertices of $\theta(V)=U\cup\{a_1,b_1\}$ are joined by a walk in $G'$. Since $a_2\sim a_1$, $G'$ is connected.""",r"""any two vertices of $\theta(V)=U\cup\{a_2,b_1\}$ are joined by a walk in $G'$. Since $a_1\sim a_2$, $G'$ is connected.""")
# Q4: assembly: Theorem B applied to components of a graph with alpha(G)>=4
i=src.index(r"\Step{2} \emph{Components with $\alpha(G_i)\le3$.}"); j=src.index(r"\end{proof}",i)
n4=r"""\Step{2} \emph{The case $\alpha(G)\le3$.} Every component satisfies $\alpha(G_i)\le\alpha(G)\le3$. Theorem~A states that every graph with no induced claw, no induced net and independence number at most $3$ is $e$-positive. So each $G_i$ is $e$-positive. This case does not use \EXT{V}.

\Step{3} \emph{The case $\alpha(G)\ge4$.} Each component $G_i$ is connected, with no induced claw and no induced net, so Theorem~\ref{B:thm:B} with $\mu\equiv1$ shows that $G_i$ is $e$-positive. This case uses \EXT{V}, through Case~1 of the proof of Theorem~\ref{B:thm:B}.

Since $\alpha(G)\le3$ or $\alpha(G)\ge4$, the proof is complete.
"""
q4=src[:i]+n4+src[j:]
docs={'m1':q2,'m2':q4,'m3':src,'m4':q1,'m5':q3}
for d,s in docs.items():
    os.makedirs(d,exist_ok=True); open(f'{d}/manuscript.tex','w').write(s)
    for _ in range(3):
        r=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','manuscript.tex'],cwd=d,capture_output=True,text=True)
    assert r.returncode==0,(d,r.stdout[-800:])
    for e in ('aux','log','out'):
        try: os.remove(f'{d}/manuscript.{e}')
        except FileNotFoundError: pass
    print(d,len(s))
