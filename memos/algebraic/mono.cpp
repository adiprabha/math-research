// test rho_b >= rho_{b+1} for b+1<=n/2 on singleton D and D=K
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned U;
int main(){ string s; ll G=0,v1=0,v2=0,p1=0,t1=0,t2=0; vector<ll>A; string e1,e2;
 while(getline(cin,s)){ int n=s[0]-63; U adj[16]={0}; int k=0; for(int j=0;j<n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1){adj[i]|=1u<<j;adj[j]|=1u<<i;}
  U N=1u<<n,full=N-1; if(A.size()<(size_t)N<<n)A.assign((size_t)N<<n,0);
  #define AA(S,D) A[((size_t)(S)<<n)|(D)]
  AA(0,0)=1; for(U S=1;S<N;S++){AA(S,0)=0; for(U D=(0u-S)&S;D;D=(D-S)&S){U x=D&-D;int i=__builtin_ctz(x);U D1=D^x;AA(S,D)=AA(S,D1)+AA(S^x,(D1|adj[i])&(S^x));}}
  G++; for(int q=0;q<=n;q++){ U D=q==n?full:1u<<q; vector<ll> R(n+1,0); for(U B=1;B<N;B++){int b=__builtin_popcount(B); if(b<n) R[b]+=b*AA(B,B&-B)*AA(full^B,D&~B);} 
    ll a=AA(full,D); for(int b=1;b+1<=n/2;b++){ bool viol=R[b]<R[b+1]; if(q==n){t2++; if(viol){v2++; if(e2.empty())e2=s+" b="+to_string(b);} } else {t1++; if(viol){v1++; if(e1.empty())e1=s+" v="+to_string(q)+" b="+to_string(b);} } } if(q==n) for(int b=1;b<=n/2;b++) if(R[b]<a) p1++; } }
 printf("graphs %lld singleton: tests %lld violations %lld %s | D=K: tests %lld violations %lld %s ; D=K rho_b<1 (b<=n/2): %lld\n",G,t1,v1,e1.c_str(),t2,v2,e2.c_str(),p1); }
