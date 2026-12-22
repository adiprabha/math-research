#include <bits/stdc++.h>
using namespace std; typedef uint32_t u32; typedef unsigned long long u64;
#define FORB(i,m) for(u32 _m##i=(m),i;_m##i&&(i=__builtin_ctz(_m##i),1);_m##i&=_m##i-1)
struct G{int n; u32 a[16];};
inline G rd(const string&s){G g; g.n=s[0]-63; memset(g.a,0,sizeof g.a); int k=0; for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;} return g;}
inline string wr(const G&g){string s(1,char(63+g.n)); int k=0,c=0; for(int j=1;j<g.n;j++)for(int i=0;i<j;i++){c=c*2+((g.a[i]>>j)&1); if(++k==6){s+=char(63+c);k=c=0;}} if(k)s+=char(63+(c<<(6-k))); return s;}
inline bool clawfree(const G&g){for(int c=0;c<g.n;c++)FORB(x,g.a[c]){u32 r=g.a[c]&~g.a[x]&~((2u<<x)-1); FORB(y,r) if(r&~g.a[y]&~((2u<<y)-1))return false;} return true;}
inline bool alpha3(const G&g){u32 V=(1u<<g.n)-1; for(int x=0;x<g.n;x++){u32 r=V&~g.a[x]&~((2u<<x)-1); FORB(y,r){u32 q=r&~g.a[y]&~((2u<<y)-1); FORB(z,q) if(q&~g.a[z]&~((2u<<z)-1))return false;}} return true;}
inline bool netfree(const G&g){for(int a=0;a<g.n;a++)FORB(b,g.a[a]&~((2u<<a)-1))FORB(c,g.a[a]&g.a[b]&~((2u<<b)-1)){
 u32 A=g.a[a]&~g.a[b]&~g.a[c]&~(1u<<b|1u<<c),B=g.a[b]&~g.a[a]&~g.a[c]&~(1u<<a|1u<<c),C=g.a[c]&~g.a[a]&~g.a[b]&~(1u<<a|1u<<b);
 FORB(x,A)FORB(y,B&~g.a[x]) if(C&~g.a[x]&~g.a[y])return false;} return true;}
