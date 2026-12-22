// all proper circular-arc graphs on n vertices: start points 0..n-1 cyclic, arc i covers next f(i) starts, i+f(i) weakly increasing cyclically
#include "com.h"
int n,f[16];void rec(int i){if(i==n){if(f[0]<f[n-1]-1)return;G g;g.n=n;memset(g.a,0,sizeof g.a);for(int i=0;i<n;i++)for(int k=1;k<=f[i];k++)g.set(i,(i+k)%n,1);puts(wr(g).c_str());return;}
 for(f[i]=i?max(0,f[i-1]-1):0;f[i]<n;f[i]++)rec(i+1);}
int main(int c,char**v){n=atoi(v[1]);rec(0);}
