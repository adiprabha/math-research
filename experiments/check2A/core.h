// Independent checker, written from the definitions in part-A.tex.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef __int128 LL; typedef unsigned u32;
struct Graph{int n; u32 a[16]; u32 b[16]; string g6;};      // a: G-adjacency, b: B-adjacency (complement)
static Graph parse(const string&s){Graph g;g.g6=s;g.n=s[0]-63;memset(g.a,0,sizeof g.a);int k=0;
  for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++)if(((s[1+k/6]-63)>>(5-k%6))&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}
  for(int i=0;i<g.n;i++)g.b[i]=((1u<<g.n)-1)&~g.a[i]&~(1u<<i);return g;}
#define PC __builtin_popcount
#define CT __builtin_ctz
static bool stab(const Graph&g,u32 S){for(u32 t=S;t;t&=t-1)if(g.a[CT(t)]&S)return false;return true;}
static int alpha(const Graph&g){int m=0;for(u32 S=0;S<(1u<<g.n);S++)if(PC(S)>m&&stab(g,S))m=PC(S);return m;}
static bool hasClaw(const Graph&g){for(int c=0;c<g.n;c++)for(int x=0;x<g.n;x++)if(g.a[c]>>x&1)for(int y=x+1;y<g.n;y++)if((g.a[c]>>y&1)&&!(g.a[x]>>y&1))
  {u32 r=g.a[c]&~g.a[x]&~g.a[y]&~(1u<<x)&~(1u<<y);if(r)return true;}return false;}
static bool hasNet(const Graph&g){int n=g.n;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(g.a[a]>>b&1)for(int c=b+1;c<n;c++)if((g.a[a]>>c&1)&&(g.a[b]>>c&1)){
  u32 T=1u<<a|1u<<b|1u<<c; u32 A=g.a[a]&~g.a[b]&~g.a[c]&~T,B=g.a[b]&~g.a[a]&~g.a[c]&~T,C=g.a[c]&~g.a[a]&~g.a[b]&~T;
  for(u32 x=A;x;x&=x-1)for(u32 y=B&~g.a[CT(x)];y;y&=y-1)if(C&~g.a[CT(x)]&~g.a[CT(y)])return true;}return false;}
// ---------- partitions, direct e-expansion of X_G via stable partitions ----------
typedef vector<int> P;
static void gen(int n,int mx,P&c,vector<P>&o){if(!n){o.push_back(c);return;}for(int k=min(n,mx);k>=1;k--){c.push_back(k);gen(n-k,k,c,o);c.pop_back();}}
static vector<P>& parts(int n){static map<int,vector<P>>m;auto it=m.find(n);if(it!=m.end())return it->second;vector<P>o;P c;gen(n,n,c,o);return m[n]=o;} // descending lex
static P conj(const P&l){P r;if(l.empty())return r;for(int i=1;i<=l[0];i++){int k=0;for(int x:l)k+=x>=i;r.push_back(k);}return r;}
static ll zo(vector<int> col,const P&mu,int i){ // #0-1 matrices with row sums mu, column sums col
  if(i==(int)mu.size()){for(int x:col)if(x)return 0;return 1;}
  ll t=0;int m=col.size();for(u32 S=0;S<(1u<<m);S++)if(PC(S)==mu[i]){auto c=col;bool ok=true;for(int j=0;j<m;j++)if(S>>j&1){if(!c[j]){ok=false;break;}c[j]--;}if(ok)t+=zo(c,mu,i+1);}return t;}
static map<P,map<P,ll>>& e2m(int n){static map<int,map<P,map<P,ll>>>M;auto it=M.find(n);if(it!=M.end())return it->second;auto&r=M[n];
  for(auto&mu:parts(n))for(auto&la:parts(n)){ll c=zo(la,mu,0);if(c)r[mu][la]=c;}return r;}
static void sp(const Graph&g,u32 rest,P&c,map<P,ll>&o){if(!rest){P s=c;sort(s.rbegin(),s.rend());ll f=1;int run=0;for(size_t i=0;i<s.size();i++){run=(i&&s[i]==s[i-1])?run+1:1;f*=run;}o[s]+=f;return;}
  u32 v=rest&-rest,r=rest^v,ok=r&~g.a[CT(v)]; // S ranges over all stable subsets of r not adjacent to v
  for(u32 S=ok;;S=(S-1)&ok){if(stab(g,S)){c.push_back(PC(S|v));sp(g,r&~S,c,o);c.pop_back();}if(!S)break;}}
static map<P,ll> directE(const Graph&g,u32 mask){map<P,ll>m;P c;sp(g,mask,c,m);int n=PC(mask);map<P,ll>r;auto&T=e2m(n);
  for(auto&la:parts(n)){ll x=m.count(la)?m[la]:0;P mu=conj(la);r[mu]=x;if(x)for(auto&kv:T[mu])m[kv.first]-=x*kv.second;}
  for(auto&kv:m)if(kv.second){puts("INTERNAL e-expansion");exit(1);}return r;}
