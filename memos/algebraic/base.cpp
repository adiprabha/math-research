// base.cpp b : graphs K (g6) on stdin; for every nonempty D subset V(K) computes
//  I_b(K,D)= b*sum_{B subset K,|B|=b} T(B) A(K-B, D-B) - A(K,D),  A(S,D)=#acyclic orientations of S with all sinks in D
// A via A(S,D)=A(S,D-x)+A(S-x,(D-x) u N_S(x)), A(empty)=1, A(S,empty)=0 for S nonempty.  T(B)=A(B,{lowest}).  exact int64
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned U;
int main(int c,char**v){ int b=atoi(v[1]); int show=c>2?atoi(v[2]):5; string s; ll G=0,tot=0,neg=0,zero=0,gneg=0,negS=0; vector<ll> A; map<int,ll> negByD;
 while(getline(cin,s)){ int n=s[0]-63; U adj[16]={0}; int k=0; for(int j=0;j<n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1){adj[i]|=1u<<j;adj[j]|=1u<<i;}
  U N=1u<<n,full=N-1; if(A.size()<(size_t)N<<n) A.assign((size_t)N<<n,0); 
  #define AA(S,D) A[((size_t)(S)<<n)|(D)]
  AA(0,0)=1;
  for(U S=1;S<N;S++){ AA(S,0)=0; for(U D=(0u-S)&S;D;D=(D-S)&S){ U x=D&-D; int i=__builtin_ctz(x); U D1=D^x; AA(S,D)=AA(S,D1)+AA(S^x,(D1|adj[i])&(S^x)); } }
  vector<pair<U,ll>> Bs; for(U B=1;B<N;B++) if(__builtin_popcount(B)==b){ ll t=AA(B,B&-B); if(t) Bs.push_back({B,t*b}); }
  G++; bool bad=false;
  for(U D=1;D<N;D++){ ll x=-AA(full,D); for(auto&q:Bs) x+=q.second*AA(full^q.first,D&~q.first); tot++; if(x==0)zero++; if(x<0){neg++;bad=true;negByD[__builtin_popcount(D)]++; if(__builtin_popcount(D)==1)negS++; if(neg<=show){printf("  NEG %s D={",s.c_str());for(int i=0;i<n;i++)if(D>>i&1)printf("%d ",i);printf("} I=%lld A=%lld\n",x,AA(full,D));}} }
  gneg+=bad; }
 printf("b=%d K:%lld (K,D):%lld negative:%lld (graphs %lld, singleton D %lld) zero:%lld\n",b,G,tot,neg,gneg,negS,zero); for(auto&q:negByD)printf("   |D|=%d:%lld",q.first,q.second); if(neg)puts(""); }
