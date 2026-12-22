#include "common.h"
int main(){G g;while(rd(g)){int n=g.n;for(U m=1;m<(1u<<n);m++){G h=g;h.n=n+1;h.a[n]=m;FB(v,m)h.a[v]|=1u<<n;if(claw(h)||net(h))continue;puts(wr(h).c_str());}}}
