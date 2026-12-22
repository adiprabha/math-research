// good.cpp: for each connected claw-free alpha<=3 graph from stdin (already filtered) compute good-root set
// v good iff b*sum_{B not ni v,|B|=b}T(B)T(V-B) >= T(V) for all 1<=b<=n-1. Prints g6, n, hex good mask, netflag, c-negative flag
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned U; 
#define _
static map<int,long long> FB,EQ; static map<int,string> FE; static ll T[1<<13],A[1<<13];
int main(int c,char**v){ bool all=c>1; string s; ll cnt=0,none=0; map<int,ll> hist; ll simpT=0,simpG=0,nosimp=0; ll slackmin=1e18;
 while(getline(cin,s)){ s=s.substr(0,s.find(' ')); int n=s[0]-63; U adj[13]={0}; int k=0; for(int j=0;j<n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1){adj[i]|=1u<<j;adj[j]|=1u<<i;}
  U full=(1u<<n)-1; vector<vector<U>> by(n); vector<U> st;
  function<void(int,U,U)> rec=[&](int i,U cur,U forb){ for(int j=i;j<n;j++) if(!(forb>>j&1)){U t=cur|1u<<j; st.push_back(t); by[__builtin_ctz(t)].push_back(t); rec(j+1,t,forb|adj[j]);} }; rec(0,0,0);
  A[0]=1;T[0]=0; for(U S=1;S<=full;S++){ ll y=0; for(U t:by[__builtin_ctz(S)]) if(!(t&~S)) y+=(__builtin_popcount(t)&1)?A[S^t]:-A[S^t]; T[S]=y; ll x=0; for(U t:st) if(!(t&~S)) x+=(__builtin_popcount(t)&1)?A[S^t]:-A[S^t]; A[S]=x;}
  static ll P[13][13]; memset(P,0,sizeof P);
  for(U S=1;S<full;S++){ ll w=T[S]*T[full^S]; if(w){int b=__builtin_popcount(S); for(int x=0;x<n;x++) if(!(S>>x&1)) P[x][b]+=b*w;} }
  U g=0,simp=0; for(int x=0;x<n;x++){ bool ok=true; for(int b=1;b<n;b++) if(P[x][b]<T[full]) ok=false; if(ok) g|=1u<<x; bool sm=true; for(int w=0;w<n;w++) if(adj[x]>>w&1) if(adj[x]&~adj[w]&~(1u<<w)) sm=false; if(sm) simp|=1u<<x; }
  for(int x=0;x<n;x++)for(int b=1;b<n;b++){ if(P[x][b]<T[full]){FB[b]++; if(!FE.count(b))FE[b]=s+" v="+to_string(x)+" "+to_string(P[x][b])+"<"+to_string(T[full]);} if(P[x][b]==T[full])EQ[b]++; } cnt++; hist[__builtin_popcount(g)]++; simpT+=__builtin_popcount(simp); simpG+=__builtin_popcount(simp&g); if(simp&&!(simp&g)) nosimp++; if(!g){none++; if(none<=8)cerr<<"  NONE "<<s<<"\n";}
  if(all) printf("%s %x %x\n",s.c_str(),g,simp);
 }
 for(auto&q:EQ)cerr<<"   b="<<q.first<<" equal "<<q.second<<" fail "<<FB[q.first]<<" "<<FE[q.first]<<"\n"; cerr<<"graphs "<<cnt<<" with no good root "<<none<<" simplicial "<<simpT<<" good "<<simpG<<" graphs with simplicial but no good simplicial "<<nosimp<<" hist:"; for(auto&q:hist)cerr<<" "<<q.first<<":"<<q.second; cerr<<"\n"; }
