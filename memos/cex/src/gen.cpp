// Level-by-level generation of connected CN-free graphs. usage: gen nmax mode(3=only alpha>=3, 0=all) net(1/0) outdir threads
#define MAXN 32
#include "nauty.h"
#include <bits/stdc++.h>
#include <thread>
#include <mutex>
using namespace std; typedef unsigned __int128 K; typedef uint32_t u32;
struct H{size_t operator()(K k)const{uint64_t a=k,b=k>>64;a^=b*0x9E3779B97F4A7C15ull;a^=a>>32;a*=0xD6E8FEB86659FD93ull;a^=a>>32;return a;}};
static K canon(int n,const u32*adj){ // adj bit j
  static thread_local DEFAULTOPTIONS_GRAPH(opt); static thread_local statsblk st; graph g[32],c[32];int lab[32],ptn[32],orb[32];
  opt.getcanon=TRUE;opt.defaultptn=TRUE;
  for(int i=0;i<n;i++){g[i]=0;for(int j=0;j<n;j++)if(adj[i]>>j&1)g[i]|=bit[j];}
  densenauty(g,lab,ptn,orb,&opt,&st,1,n,c);
  K k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){k<<=1;if(c[i]&bit[j])k|=1;}return k;}
static void unpack(int n,K k,u32*a){for(int i=0;i<n;i++)a[i]=0;for(int j=n-1;j>=1;j--)for(int i=j-1;i>=0;i--){if(k&1){a[i]|=1u<<j;a[j]|=1u<<i;}k>>=1;}}
static bool alpha3(int n,const u32*a){u32 f=(n==32?~0u:(1u<<n)-1);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(a[i]>>j&1))if((f&~a[i]&~a[j])>>(j+1))return true;return false;}
struct C{u32 in,out;};
static int NET=1;
template<class F> void extend(int m,const u32*a,F f){ // m = parent size
  vector<C> cs[32]; auto add=[&](u32 in,u32 out){cs[31-__builtin_clz(in|out)].push_back({in,out});};
  auto A=[&](int i,int j){return a[i]>>j&1;};
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!A(i,j)){for(int k=j+1;k<m;k++)if(!A(i,k)&&!A(j,k))add(1u<<i|1u<<j|1u<<k,0);
     for(int u=0;u<m;u++)if(A(u,i)&&A(u,j))add(1u<<u,1u<<i|1u<<j);}
  if(NET)for(int b=0;b<m;b++)for(int c=b+1;c<m;c++)if(A(b,c))for(int p=0;p<m;p++)if(p!=c&&A(p,b)&&!A(p,c))for(int q=0;q<m;q++)if(q!=b&&A(q,c)&&!A(q,b)&&q!=p&&!A(p,q))
    for(int x=0;x<m;x++){if(x==b||x==c||x==p||x==q||A(x,p)||A(x,q))continue; u32 B=1u<<b|1u<<c,P=1u<<p|1u<<q;
      if(A(x,b)&&A(x,c))add(1u<<x,B|P); else if(!A(x,b)&&!A(x,c))add(B|1u<<x,P);}
  function<void(int,u32)> rec=[&](int i,u32 N){ if(i==m){if(N)f(N);return;}
    for(int v=0;v<2;v++){u32 M=N|(u32)v<<i;bool ok=true;for(auto&c:cs[i])if((M&c.in)==c.in&&!(M&c.out)){ok=false;break;}if(ok)rec(i+1,M);}};
  rec(0,0);}
int main(int c,char**v){int nmax=atoi(v[1]),mode=atoi(v[2]);NET=atoi(v[3]);string dir=v[4];int T=atoi(v[5]);
  nauty_check(WORDSIZE,1,32,NAUTYVERSIONID);
  vector<K> cur; if(!mode){cur.push_back(0);printf("n=1 count=1\n");}
  for(int n=2;n<=nmax;n++){ const int SH=256; vector<unordered_set<K,H>> S(SH); vector<mutex> mu(SH);
    auto ins=[&](const u32*b){K k=canon(n,b);int s=H()(k)>>56;lock_guard<mutex> l(mu[s]);S[s].insert(k);};
    if(mode){ // seeds: P_n and triangle with two pendant paths (all lengths>=1)
      u32 b[32]; auto e=[&](int i,int j){b[i]|=1u<<j;b[j]|=1u<<i;};
      for(int t=-1;t<n-3;t++){ if(t==0)continue; memset(b,0,sizeof b); if(t<0){for(int i=0;i+1<n;i++)e(i,i+1);} else {for(int i=0;i+1<n-1;i++)e(i,i+1);e(t,n-1);e(t+1,n-1);if(t+1>=n-2)continue;}
        if(alpha3(n,b))ins(b);} }
    atomic<size_t> pos{0};vector<thread> th;
    for(int t=0;t<T;t++)th.emplace_back([&]{size_t p;while((p=pos.fetch_add(64))<cur.size())for(size_t q=p;q<min(p+64,cur.size());q++){u32 a[32];unpack(n-1,cur[q],a);
       extend(n-1,a,[&](u32 N){u32 b[32];for(int i=0;i<n-1;i++)b[i]=a[i]|((N>>i&1)<<(n-1));b[n-1]=N;ins(b);});}});
    for(auto&t:th)t.join();
    cur.clear();for(auto&s:S){for(K k:s)cur.push_back(k);unordered_set<K,H>().swap(s);} sort(cur.begin(),cur.end());
    size_t a3=0;for(K k:cur){u32 a[32];unpack(n,k,a);a3+=alpha3(n,a);}
    printf("n=%d count=%zu alpha>=3: %zu  t=%.0fs\n",n,cur.size(),a3,(double)clock()/CLOCKS_PER_SEC);fflush(stdout);
    if(dir!="-"){string fn=dir+"/lev"+to_string(n)+".bin";FILE*f=fopen((fn+".tmp").c_str(),"wb");fwrite(cur.data(),16,cur.size(),f);fclose(f);rename((fn+".tmp").c_str(),fn.c_str());}
  }}
