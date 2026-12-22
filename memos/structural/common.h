#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
struct G{int n; U a[32]; bool e(int i,int j)const{return a[i]>>j&1;} void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;} void del(int i,int j){a[i]&=~(1u<<j);a[j]&=~(1u<<i);} };
inline G dec(const string&s){G g;memset(&g,0,sizeof g);g.n=s[0]-63;int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++){if((s[1+k/6]-63)>>(5-k%6)&1)g.add(i,j);}return g;}
inline string enc(const G&g){string s(1,char(63+g.n));int k=0,c=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++){c=c*2+g.e(i,j);if(++k%6==0){s+=char(63+c);c=0;}}if(k%6){while(k%6){c*=2;k++;}s+=char(63+c);}return s;}
inline U full(const G&g){return (1u<<g.n)-1;}
inline int alphaS(const G&g,U S){if(!S)return 0;int v=__builtin_ctz(S);// branch
  U N=g.a[v]&S; if(!N) return 1+alphaS(g,S&~(1u<<v)); int r=1+alphaS(g,S&~N&~(1u<<v)); if(__builtin_popcount(N)==1) return r; return max(r,alphaS(g,S&~(1u<<v)));}
inline int alpha(const G&g){return alphaS(g,full(g));}
inline bool conn(const G&g){U S=1,T=0;while(S!=T){T=S;for(int v=0;v<g.n;v++)if(T>>v&1)S|=g.a[v];}return S==full(g);}
// Skrien/Hell-Huang: connected g is PCA iff orientable as local tournament; constraint uv->,vw-> same for u,w in N(v) nonadjacent
struct DSU{int p[1024];char q[1024];int f(int x,int&r){r=0;while(p[x]!=x){r^=q[x];x=p[x];}return x;}};
inline bool pca(const G&g){static DSU d;int n=g.n;for(int i=0;i<n*n;i++)d.p[i]=i,d.q[i]=0;
 // var id(min,max), value 1 if min->max. direction u->v = val(id)^(u>v)
 for(int v=0;v<n;v++)for(int u=0;u<n;u++)if(g.e(u,v))for(int w=u+1;w<n;w++)if(g.e(v,w)&&!g.e(u,w)){
  int x=min(u,v)*n+max(u,v),y=min(v,w)*n+max(v,w);int par=(u>v)^(v>w);int r1,r2;int X=d.f(x,r1),Y=d.f(y,r2);
  if(X==Y){if((r1^r2)!=par)return false;}else{d.p[X]=Y;d.q[X]=r1^r2^par;}}
 return true;}
inline bool cnfree(const G&g){int n=g.n;for(int c=0;c<n;c++)for(int a=0;a<n;a++)if(g.e(c,a))for(int b=a+1;b<n;b++)if(g.e(c,b)&&!g.e(a,b)){if(g.a[c]&~g.a[a]&~g.a[b]&~((1u<<a)|(1u<<b)))return false;}
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(g.e(a,b))for(int c=b+1;c<n;c++)if(g.e(a,c)&&g.e(b,c)){U A=g.a[a]&~g.a[b]&~g.a[c],B=g.a[b]&~g.a[a]&~g.a[c],C=g.a[c]&~g.a[a]&~g.a[b];
  for(int i=0;i<n;i++)if(A>>i&1&&i!=b&&i!=c)for(int j=0;j<n;j++)if((B>>j&1)&&j!=a&&j!=c&&!g.e(i,j)){U C2=C&~g.a[i]&~g.a[j]&~((1u<<a)|(1u<<b)|(1u<<i)|(1u<<j));if(C2)return false;}}
 return true;}
// forced closure of a crossing (A|B); returns true & fills if homogeneous pair of cliques
inline bool closure(const G&g,U&A,U&B){bool ch=true;while(ch){ch=false;for(int u=0;u<g.n;u++)if(!((A|B)>>u&1)){U x=g.a[u]&A,y=g.a[u]&B;bool ma=x&&x!=A,mb=y&&y!=B;if(ma&&mb)return false;if(ma){if(y!=B)return false;B|=1u<<u;ch=true;}else if(mb){if(x!=A)return false;A|=1u<<u;ch=true;}}}return true;}
