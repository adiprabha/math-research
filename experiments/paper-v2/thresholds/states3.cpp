// For every graph on stdin (all in the class): search ALL good states (M,D), supp inside V, having >=3 peelable pairs,
// whether or not they lie on a path. Valid when |V|<=14 (then at most 5 vertices remain outside the 9 of the three peelable
// pairs, so M contains no big piece). Orientations are enumerated by brute force; nothing is assumed about pieces needed.
#include "common.h"
G g; bool st(u32 S){FORB(x,S) if(g.a[x]&S)return false; return true;}
bool comm(u32 e,u32 f){if(e&f)return false; u32 U=e|f; FORB(x,U) if(st(U&~(1u<<x)))return true; return false;}
// number of acyclic orientations of the graph nb on k nodes with exactly one sink and nodes 0,1,2 all sources
long cnt(int k,const vector<u32>&nb){vector<pair<int,int>>E; for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(nb[i]>>j&1)E.push_back({i,j}); long c=0;
 for(u64 o=0;o<(1ull<<E.size());o++){vector<u32>out(k,0); for(size_t t=0;t<E.size();t++){auto[i,j]=E[t]; if(o>>t&1)out[i]|=1u<<j; else out[j]|=1u<<i;}
  int sk=0; bool ok=true; for(int i=0;i<k;i++){if(!out[i])sk++; if(out[i]&7)ok=false;} if(sk!=1||!ok)continue;
  u32 L=(1u<<k)-1; bool ch=true; while(L&&ch){ch=false; FORB(i,L) if(!(out[i]&L)){L&=~(1u<<i);ch=true;}} if(!L)c++;} return c;}
long confs,Mok,Dok,states; map<pair<int,int>,long> bysize;
int main(){string s; long ng=0,hit=0; while(getline(cin,s)){g=rd(s); int n=g.n; if(n>14)abort(); u32 V=(1u<<n)-1; ng++; long before=states;
 vector<u32>P; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(g.a[i]>>j&1))P.push_back(1u<<i|1u<<j);
 for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)for(int z=y+1;z<n;z++){u32 T=1u<<x|1u<<y|1u<<z; if(!st(T))continue;
  for(u32 e:P)if(!(e&T)&&st(e|1u<<x))for(u32 f:P)if(!(f&(T|e))&&st(f|1u<<y)&&comm(e,f))for(u32 h:P)if(!(h&(T|e|f))&&st(h|1u<<z)&&comm(e,h)&&comm(f,h)){
   confs++; u32 R=V&~(T|e|f|h);
   for(u32 X=R;;X=(X-1)&R){ // X = further vertices of M, partitioned into pairs
    int px=__builtin_popcount(X); if(px>5)abort(); long mc=0;
    if(px%2==0){ vector<u32> pc={e,f,h}; function<void(u32)> rec=[&](u32 Y){ if(!Y){int k=pc.size(); vector<u32>nb(k,0); for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(i!=j&&!comm(pc[i],pc[j]))nb[i]|=1u<<j; mc+=cnt(k,nb); return;}
       int a=__builtin_ctz(Y); FORB(b,Y&~(1u<<a)) if(!(g.a[a]>>b&1)){pc.push_back(1u<<a|1u<<b); rec(Y&~pc.back()); pc.pop_back();}}; rec(X);}
    if(mc){Mok++;}
    // D side: evaluated independently of the M side
    if(mc) for(u32 R2=R&~X,Y=R2;;Y=(Y-1)&R2){ vector<int> vs={x,y,z}; FORB(i,Y)vs.push_back(i); int k=vs.size(); vector<u32>nb(k,0); for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(g.a[vs[i]]>>vs[j]&1)nb[i]|=1u<<j; long dc=cnt(k,nb); if(dc){Dok++; states+=mc*dc; bysize[{6+px,k}]+=mc*dc;} if(!Y)break;}
    if(!X)break;}
  }}
 if(states>before)hit++;}
 printf("graphs %ld  peel-3 configurations %ld  with connected M %ld  with connected M and D %ld  good states with 3 peelable pairs %ld  graphs having one %ld\n",ng,confs,Mok,Dok,states,hit);
 for(auto&[k,c]:bysize)printf("   |supp M|=%d |supp D|=%d: %ld states\n",k.first,k.second,c);}
