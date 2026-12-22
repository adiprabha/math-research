#include "common.h"
// definitional generation of all PCA graphs on n vertices: starts in cyclic order 0..n-1, arc i covers starts i+1..R(i); proper <=> R(i)<=R(i+1), R(n+i)=R(i)+n, i<=R(i)<=i+n-1
int n;int R[32];
void rec(int i){if(i==n){if(R[n-1]>R[0]+n)return;G g;memset(&g,0,sizeof g);g.n=n;for(int k=0;k<n;k++)for(int j=k+1;j<=R[k];j++)g.add(k,j%n);if(conn(g))puts(enc(g).c_str());return;}
 for(R[i]=max(i,i?R[i-1]:0);R[i]<=i+n-1;R[i]++)rec(i+1);}
int main(int c,char**v){n=atoi(v[1]);rec(0);}
