// extend connected claw/net-free graphs by one vertex; input g6 on stdin, output g6
#include <bits/stdc++.h>
using namespace std; typedef unsigned u;
int main(){string s;while(getline(cin,s)){int n=s[0]-63;vector<u>a(n+1,0);int k=0;
 for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)a[i]|=1u<<j,a[j]|=1u<<i;
 vector<u> ind3,tri; // independent triples, etc.
 for(u m=1;m<(1u<<n);m++){vector<u>b(a.begin(),a.begin()+n);b.push_back(m);
  for(int i=0;i<n;i++)if(m>>i&1)b[i]|=1u<<n; int N=n+1;bool bad=false;
  auto claw=[&](int c){for(u x=b[c];x&&!bad;x&=x-1){int i=__builtin_ctz(x);for(u y=(x&(x-1))&~b[i];y&&!bad;y&=y-1){int j=__builtin_ctz(y);if((y&(y-1))&~b[j])bad=true;}}};
  claw(n);for(int i=0;i<n&&!bad;i++)if(m>>i&1)claw(i);
  if(bad)continue;
  for(int p=0;p<N&&!bad;p++)for(int q=p+1;q<N&&!bad;q++)if(b[p]>>q&1)for(int r=q+1;r<N&&!bad;r++)if((b[p]&b[q])>>r&1){
   u P=b[p]&~b[q]&~b[r]&~(1u<<q|1u<<r),Q=b[q]&~b[p]&~b[r]&~(1u<<p|1u<<r),R=b[r]&~b[p]&~b[q]&~(1u<<p|1u<<q);
   if(!P||!Q||!R)continue;
   for(u x=P;x&&!bad;x&=x-1){int i=__builtin_ctz(x);for(u y=Q&~b[i];y&&!bad;y&=y-1)if(R&~b[i]&~b[__builtin_ctz(y)])bad=true;}}
  if(bad)continue;
  string o(1,char(63+N));int c=0,t=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++){c=c*2+(b[i]>>j&1);if(++t==6){o+=char(63+c);c=t=0;}}
  if(t)o+=char(63+(c<<(6-t)));puts(o.c_str());}}}
