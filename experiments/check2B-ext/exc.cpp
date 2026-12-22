// exc < F.g6 : graphs of F having NO vertex v with G-v connected and alpha(G-v)>=4 (exceptions to the generator's completeness lemma)
#include "common.h"
int main(){string s;map<int,pair<u64,u64>>m;string w;while(getline(cin,s)){G g=parse6(s);bool ok=false;for(int v=0;v<g.n&&!ok;v++){G h=induced(g,g.all()&~(1u<<v));ok=connected(h)&&alphaof(h)>=4;}m[g.n].first++;if(!ok){m[g.n].second++;w+=" "+s;}}for(auto&x:m)printf("n=%d graphs %lu exceptions %lu%s\n",x.first,x.second.first,x.second.second,w.c_str());}
