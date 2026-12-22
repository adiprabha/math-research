// For every graph on stdin (class, n<=12): run every insertion path from every start for every (b,d), b,d>=1, 2b+d=n,
// with states identified by (pieces of M, sources of M, pieces of D, sources of D), which determine all later choices and counts (H1).
// Reports the maximal number p of peelable pairs of a state produced by a move / from which a move is made, and the minimal local sum.
#include "common.h"
G g; int n; bool st(u32 S){FORB(x,S) if(g.a[x]&S)return false; return true;}
bool comm(u32 e,u32 f){if(e&f)return false; if(__builtin_popcount(e)!=2||__builtin_popcount(f)!=2)return false; u32 U=e|f; FORB(x,U) if(st(U&~(1u<<x)))return true; return false;}
const u32 SRC=1u<<15; // M piece: support mask | SRC if it is a source (n<=12)
struct S{array<uint16_t,6> m; uint16_t D,ds; bool operator<(const S&o)const{return tie(m,D,ds)<tie(o.m,o.D,o.ds);} bool operator==(const S&o)const{return m==o.m&&D==o.D&&ds==o.ds;}};
bool putM(S&s,u32 e){bool empty=!s.m[0],val=empty; int i=0; for(;i<6&&s.m[i];i++){u32 h=s.m[i]&0xfff; if(!comm(h,e)){s.m[i]=h;val=true;}} if(i==6)abort(); s.m[i]=e|SRC; sort(s.m.begin(),s.m.begin()+i+1); return val;}
bool putD(S&s,int u){bool val=!s.D||(g.a[u]&s.D); s.ds=(s.ds&~g.a[u])|1u<<u; s.D|=1u<<u; return val;}
int peel(const S&s){int p=0; for(u32 e:s.m) if(e&SRC){e&=0xfff; if(__builtin_popcount(e)==2)FORB(v,s.ds) if(st(e|1u<<v))p++;} return p;}
u32 supp(const S&s){u32 r=s.D; for(u32 e:s.m)r|=e&0xfff; return r;}
int main(){string line; long ng=0,nst=0,nmv=0,bigb=0; map<int,long> prod,from; map<int,long> gmax; double minls=99; 
 while(getline(cin,line)){g=rd(line); n=g.n; if(n>12)abort(); ng++; u32 V=(1u<<n)-1; vector<u32>P,T; for(u32 X=1;X<=V;X++){int c=__builtin_popcount(X); if(c==2&&st(X))P.push_back(X); if(c==3&&st(X))T.push_back(X);}
  vector<char> part(V+1,0); part[0]=1; for(u32 X=1;X<=V;X++)for(u32 t:T)if((t&X)==t&&part[X&~t]){part[X]=1;break;}
  vector<u32> big; if(n>=9)for(u32 X=1;X<=V;X++)if(__builtin_popcount(X)==6){int s2=0,i3=0; for(u32 t:T)if((t&X)==t&&st(X&~t))s2++; for(size_t i=0;i<P.size();i++)if((P[i]&X)==P[i])for(size_t j=i+1;j<P.size();j++)if((P[j]&X)==P[j]&&comm(P[i],P[j])){u32 k=X&~(P[i]|P[j]); if(k>P[j]&&__builtin_popcount(k)==2&&st(k)&&comm(k,P[i])&&comm(k,P[j]))i3++;} if(s2<i3)abort(); if(s2>i3)big.push_back(X);}
  int mx=0;
  for(int b=1;2*b<n;b++){int d=n-2*b; set<S> cur; S z{}; cur.insert(z);
   if(b<d) for(int i=0;i<d-b;i++){set<S> nx; for(S s:cur)FORB(u,V&~s.D){S t=s; if(putD(t,u))nx.insert(t);} cur.swap(nx);}
   if(b>d){ vector<set<S>> lv(b-d+1); lv[0]=cur; for(int i=0;i<b-d;i++)for(const S&s:lv[i]){u32 U=supp(s); for(u32 e:P)if(!(e&U)){S t=s; if(putM(t,e))lv[i+1].insert(t);} if(i+3<=b-d)for(u32 A:big)if(!(A&U)){S t=s; if(putM(t,A))lv[i+3].insert(t);}} cur=lv[b-d]; for(auto&s:cur)for(u32 e:s.m)if(__builtin_popcount(e&0xfff)==6)bigb++;}
   for(auto it=cur.begin();it!=cur.end();) if(!part[V&~supp(*it)])it=cur.erase(it); else ++it;
   int m=min(b,d); for(int i=0;i<m;i++){set<S> nx; for(const S&s:cur){u32 F=V&~supp(s); int p0=peel(s); from[p0]++; nst++; for(u32 t:T)if((t&F)==t&&part[F&~t]){double ls=0; FORB(u,t){S r=s; bool a=putM(r,t&~(1u<<u)),c=putD(r,u); if(!a||!c)continue; int p=peel(r); if(p>3||p<1)abort(); nmv++; prod[p]++; mx=max(mx,p); ls+=1.0/p; nx.insert(r);} minls=min(minls,ls);}} cur.swap(nx);} 
  } gmax[mx]++; }
 printf("graphs %ld  distinct (state) nodes left %ld  valid moves %ld  bases with a big piece %ld  min local sum %.4f\n",ng,nst,nmv,bigb,minls);
 printf("  moves by p after the move:"); for(auto&[k,c]:prod)printf("  p=%d:%ld",k,c); printf("\n  states (from which a move is made) by p:"); for(auto&[k,c]:from)printf("  p=%d:%ld",k,c); printf("\n  graphs by max p on a path:"); for(auto&[k,c]:gmax)printf("  %d:%ld",k,c); puts("");}
