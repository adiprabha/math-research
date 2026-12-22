// stdin: graphs on n-1 vertices in the class; stdout: all one-vertex extensions in the class (graph6).
#include "common.h"
int main(){string s; while(getline(cin,s)){G g=rd(s); int v=g.n; vector<u32> T; for(int x=0;x<v;x++)for(int y=x+1;y<v;y++)for(int z=y+1;z<v;z++) if(!((g.a[x]>>y|g.a[x]>>z|g.a[y]>>z)&1))T.push_back(1u<<x|1u<<y|1u<<z);
 for(u32 S=0;S<(1u<<v);S++){bool ok=true; for(u32 t:T){u32 i=t&S; if(i==t||!i){ok=false;break;}} if(!ok)continue; // claw centred at v / stable 4-set
  G h=g; h.n=v+1; h.a[v]=S; FORB(i,S)h.a[i]|=1u<<v; if(clawfree(h)&&netfree(h)&&alpha3(h))puts(wr(h).c_str());}}}
