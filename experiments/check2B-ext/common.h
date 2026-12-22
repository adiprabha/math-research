#pragma once
#include <bits/stdc++.h>
#define MAXN 64
#include <nauty/nauty.h>
using namespace std; typedef uint32_t u32; typedef uint64_t u64; typedef unsigned __int128 K;
#define PC __builtin_popcount
#define CT __builtin_ctz
#define FOR(v,S) for(u32 _t##v=(S),v; _t##v && (v=CT(_t##v),1); _t##v&=_t##v-1)
struct G{int n=0;u32 a[20]={0}; bool e(int i,int j)const{return a[i]>>j&1;} void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;} u32 all()const{return n==32?~0u:(1u<<n)-1;}};
inline G parse6(const string&s){G g;g.n=s[0]-63;int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)g.add(i,j);return g;}
inline string to6(const G&g){string s(1,char(g.n+63));int k=0,c=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++){c=c*2+g.e(i,j);if(++k%6==0){s+=char(c+63);c=0;}}if(k%6){c<<=6-k%6;s+=char(c+63);}return s;}
inline G canonG(const G&g){static DEFAULTOPTIONS_GRAPH(o);o.getcanon=TRUE;graph h[MAXN],c[MAXN];int lab[MAXN],ptn[MAXN],orb[MAXN];statsblk st;
 if(g.n==0)return g; for(int i=0;i<g.n;i++){h[i]=0;FOR(j,g.a[i])h[i]|=bit[j];}densenauty(h,lab,ptn,orb,&o,&st,1,g.n,c);G r;r.n=g.n;for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)if(c[i]&bit[j])r.a[i]|=1u<<j;return r;}
inline K keyof(const G&g){K k=g.n;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++)k=k*2+g.e(i,j);return k;}
struct KH{size_t operator()(K k)const{return (u64)k*0x9E3779B97F4A7C15ull^((u64)(k>>64)*0xC2B2AE3D27D4EB4Full)^((u64)k>>29);}};
inline G induced(const G&g,u32 S){int m[32],k=0;FOR(v,S)m[v]=k++;G r;r.n=k;FOR(v,S)FOR(w,g.a[v]&S)r.a[m[v]]|=1u<<m[w];return r;}
inline bool connected(const G&g){if(!g.n)return false;u32 s=1,f=1;while(f){int v=CT(f);f&=f-1;u32 x=g.a[v]&~s;s|=x;f|=x;}return s==g.all();}
inline bool clawfree(const G&g){for(int c=0;c<g.n;c++){u32 N=g.a[c];FOR(x,N){u32 M=N&~g.a[x]&~((2u<<x)-1);FOR(y,M)if(M&~g.a[y]&~((2u<<y)-1))return false;}}return true;}
inline bool netfree(const G&g){for(int p=0;p<g.n;p++)FOR(q,g.a[p]&~((2u<<p)-1))FOR(r,g.a[p]&g.a[q]&~((2u<<q)-1)){
 u32 X=g.a[p]&~g.a[q]&~g.a[r]&~(1u<<q|1u<<r),Y=g.a[q]&~g.a[p]&~g.a[r]&~(1u<<p|1u<<r),Z=g.a[r]&~g.a[p]&~g.a[q]&~(1u<<p|1u<<q);
 FOR(x,X)FOR(y,Y&~g.a[x])if(Z&~g.a[x]&~g.a[y])return false;}return true;}
inline bool isclique(const G&g,u32 S){FOR(v,S)if((S&~(1u<<v))&~g.a[v])return false;return true;}
inline void stabrec(const G&g,u32 cur,u32 c,vector<u32>&o){o.push_back(cur);while(c){int v=CT(c);c&=c-1;stabrec(g,cur|1u<<v,c&~g.a[v],o);}}
inline vector<u32> stables(const G&g){vector<u32>o;stabrec(g,0,g.all(),o);return o;}
inline void clrec(const G&g,u32 cur,u32 c,vector<u32>&o){o.push_back(cur);while(c){int v=CT(c);c&=c-1;clrec(g,cur|1u<<v,c&g.a[v],o);}}
inline vector<u32> cliques(const G&g,u32 in){vector<u32>o;clrec(g,0,in,o);return o;}
inline int alphaof(const G&g){int m=0;for(u32 s:stables(g))m=max(m,PC(s));return m;}
inline bool mixed(const G&g,int u,u32 S){u32 x=g.a[u]&S;return x&&x!=S;}
struct C4{int c[4];};
inline vector<C4> c4s(const G&g){vector<C4>o;for(int a=0;a<g.n;a++)for(int c=a+1;c<g.n;c++)if(!g.e(a,c)){u32 N=g.a[a]&g.a[c]&~((2u<<a)-1);FOR(b,N)FOR(d,N&~g.a[b]&~((2u<<b)-1))o.push_back({{a,(int)b,c,(int)d}});}return o;}
inline u32 nbhd(const G&g,u32 S){u32 r=0;FOR(v,S)r|=g.a[v];return r;}
