/* geng PRUNE hook: reject graphs with an induced claw or net containing the newest vertex */
#include "gtools.h"
static int adj(graph*g,int i,int j){return (g[i]&bit[j])!=0;}
int cnprune(graph *g,int n,int maxn){
  int v=n-1,a,b,c,i,j,k; setword all; if(n<4) return 0;
  all=ALLMASK(n);
  /* claw centre c: 3 stable nbrs. v centre or leaf */
  { setword N=g[v],M,R;
    for(M=N;M;){TAKEBIT(a,M); for(R=M&~g[a];R;){TAKEBIT(b,R); if(R&~g[b]) return 1;}}
    for(M=N;M;){TAKEBIT(c,M); R=g[c]&~g[v]&~bit[v]; for(;R;){TAKEBIT(a,R); if(R&~g[a]) return 1;}} }
  if(n<6) return 0;
  /* nets */
  for(a=0;a<n;a++)for(b=a+1;b<n;b++)if(adj(g,a,b))for(c=b+1;c<n;c++)if(adj(g,a,c)&&adj(g,b,c)){
    setword A=g[a]&~g[b]&~g[c]&~bit[b]&~bit[c],B=g[b]&~g[a]&~g[c]&~bit[a]&~bit[c],C=g[c]&~g[a]&~g[b]&~bit[a]&~bit[b],X,Y;
    if(!A||!B||!C) continue;
    if(a!=v&&b!=v&&c!=v&&!((A|B|C)&bit[v])) continue;
    for(X=A;X;){TAKEBIT(i,X); for(Y=B&~g[i];Y;){TAKEBIT(j,Y); if(C&~g[i]&~g[j]) return 1;}}
  }
  return 0;}
