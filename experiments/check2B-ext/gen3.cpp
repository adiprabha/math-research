// gen3 A OUT < parents.g6 : all connected claw-free net-free graphs with alpha>=A obtained by adding one vertex
// (nonempty neighbourhood) to a parent. Output is sorted by canonical key, one representative per isomorphism class.
// Completeness (A=4): every F-graph on N>=11 vertices has a vertex v with G-v in F, see partB-extension.md.
#include "common.h"
static bool alphaGe(const G&g,u32 c,int k){if(k<=0)return true;if(PC(c)<k)return false;while(c){int v=CT(c);c&=c-1;if(alphaGe(g,c&~g.a[v],k-1))return true;}return false;}
int main(int c,char**v){int A=atoi(v[1]);ofstream f(v[2]);string s;vector<K>buf;size_t lim=1<<22;u64 par=0,acc=0;int N=0;
 auto comp=[&]{sort(buf.begin(),buf.end());buf.erase(unique(buf.begin(),buf.end()),buf.end());};
 while(getline(cin,s)){G h=parse6(s);int n=h.n;N=n+1;par++;bool pa=alphaGe(h,h.all(),A);
  // nb[x]: neighbours; clique test on masks
  for(u32 S=1;S<(1u<<n);S++){bool ok=true;
   FOR(x,S){u32 Q=h.a[x]&~S;FOR(y,Q)if(Q&~h.a[y]&~(1u<<y)){ok=false;break;}if(!ok)break;u32 M=S&~h.a[x]&~(1u<<x);FOR(y,M)if(M&~h.a[y]&~(1u<<y)){ok=false;break;}if(!ok)break;}
   if(!ok)continue;G k=h;k.n=n+1;FOR(x,S)k.add(x,n);if(!pa&&!alphaGe(k,k.all(),A))continue;if(!netfree(k))continue;acc++;buf.push_back(keyof(canonG(k)));
   if(buf.size()>=lim){comp();lim=max<size_t>(1<<22,2*buf.size());}}
  if(par%100000==0){fprintf(stderr,"parents %lu accepted %lu buf %zu\n",par,acc,buf.size());}}
 comp();int B=N*(N-1)/2;for(K k:buf){G g;g.n=N;int p=B-1;for(int j=1;j<N;j++)for(int i=0;i<j;i++,p--)if(k>>p&1)g.add(i,j);f<<to6(g)<<"\n";}
 f.close();if(!f){puts("WRITE ERROR");return 1;}printf("N=%d alpha>=%d parents=%lu accepted extensions=%lu graphs=%zu\n",N,A,par,acc,buf.size());}
