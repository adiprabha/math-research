// extend connected claw/net-free graphs by one vertex (connected graphs have a non-cut vertex)
#include "com.h"
int main(){string s;while(getline(cin,s)){G g=rd(s);int n=g.n;for(U N=1;N<(1u<<n);N++){if(alphaS(g,N)>2)continue;bool ok=1;
 FB(w,N){U R=g.a[w]&~N;FB(x,R)if(R&~g.a[x]&~(1u<<x)){ok=0;break;}if(!ok)break;}if(!ok)continue;
 G h=g;h.n=n+1;h.a[n]=0;FB(w,N)h.set(w,n,1);if(net(h))continue;if(claw(h)){cerr<<"BUG\n";return 1;}puts(wr(h).c_str());}}}
