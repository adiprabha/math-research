// extend graph6 graphs by one vertex w/ nonempty nbhd; emit claw-free net-free results with alpha>=amin
#include <bits/stdc++.h>
using namespace std; int n; int N[16];
int alpha(int S){ if(!S) return 0; int v=__builtin_ctz(S); int b=1+alpha(S&~N[v]&~(1<<v)); if(N[v]&S) b=max(b,alpha(S&~(1<<v))); return b;}
bool claw(){ for(int v=0;v<n;v++) for(int a=0;a<n;a++) if(N[v]>>a&1) for(int b=a+1;b<n;b++) if((N[v]>>b&1)&&!(N[a]>>b&1)){ int r=N[v]&~N[a]&~N[b]&~((2<<b)-1); if(r) return true;} return false;}
bool net(){ for(int a=0;a<n;a++)for(int b=a+1;b<n;b++) if(N[a]>>b&1) for(int c=b+1;c<n;c++) if((N[a]>>c&1)&&(N[b]>>c&1)){
 int A=N[a]&~N[b]&~N[c]&~(1<<b)&~(1<<c),B=N[b]&~N[a]&~N[c]&~(1<<a)&~(1<<c),C=N[c]&~N[a]&~N[b]&~(1<<a)&~(1<<b);
 for(int x=0;x<n;x++) if(A>>x&1) for(int y=0;y<n;y++) if((B>>y&1)&&!(N[x]>>y&1)) if(C&~N[x]&~N[y]) return true;} return false;}
int main(int c,char**v){ int am=atoi(v[1]); string s; while(getline(cin,s)){ n=s[0]-63; int M[16]={0}; int k=0; for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1) M[i]|=1<<j,M[j]|=1<<i;
 int m=n; for(int S=1;S<1<<m;S++){ n=m+1; memcpy(N,M,sizeof N); N[m]=S; for(int i=0;i<m;i++) if(S>>i&1) N[i]|=1<<m;
  if(claw()||net()||alpha((1<<n)-1)<am) continue;
  string o(1,char(63+n)); int b=0,cn=0; for(int j=1;j<n;j++)for(int i=0;i<j;i++){ b=b*2+(N[i]>>j&1); if(++cn==6){o+=char(63+b);b=cn=0;}} if(cn) o+=char(63+(b<<(6-cn))); puts(o.c_str()); } n=m; } }
