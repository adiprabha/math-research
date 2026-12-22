// structural checks; reads graph6 on stdin (n<=16). usage: st [-out file]  : prints per-class tallies
#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
#define PC __builtin_popcount
#define FOR(v,m) for(U _m##v=(m),v=0;_m##v&&((v=__builtin_ctz(_m##v)),1);_m##v&=_m##v-1)
struct G{int n;U a[16];};
static U full(const G&g){return (1u<<g.n)-1;}
bool clique(const G&g,U s){FOR(v,s) if((s&~g.a[v])!=(1u<<v)) return false; return true;}
int alpha(const G&g,U s){ if(!s) return 0; int v=__builtin_ctz(s); int x=1+alpha(g,s&~g.a[v]&~(1u<<v)); if(!(g.a[v]&s)) return x; return max(x,alpha(g,s&~(1u<<v)));}
bool conn(const G&g){U s=1,f=1;while(f){U t=0;FOR(v,f)t|=g.a[v];f=t&~s;s|=t;}return s==full(g);}
bool claw(const G&g){for(int v=0;v<g.n;v++) FOR(x,g.a[v]) FOR(y,g.a[v]&~g.a[x]&~((2u<<x)-1)) if(g.a[v]&~g.a[x]&~g.a[y]&~((2u<<y)-1)) return true; return false;}
template<class F> void tris(const G&g,F f){for(U x=0;x<(U)g.n;x++)FOR(y,g.a[x]&~((2u<<x)-1))FOR(z,g.a[x]&g.a[y]&~((2u<<y)-1))f(x,y,z);}
bool net(const G&g){bool r=false;tris(g,[&](U x,U y,U z){if(r)return;U X=g.a[x]&~g.a[y]&~g.a[z]&~(1u<<y)&~(1u<<z),Y=g.a[y]&~g.a[x]&~g.a[z]&~(1u<<x)&~(1u<<z),Z=g.a[z]&~g.a[x]&~g.a[y]&~(1u<<x)&~(1u<<y);
 FOR(p,X)FOR(q,Y&~g.a[p])if(Z&~g.a[p]&~g.a[q]){r=true;return;}});return r;}
bool sun(const G&g){bool r=false;tris(g,[&](U x,U y,U z){if(r)return;U X=g.a[y]&g.a[z]&~g.a[x]&~(1u<<x),Y=g.a[x]&g.a[z]&~g.a[y]&~(1u<<y),Z=g.a[x]&g.a[y]&~g.a[z]&~(1u<<z);
 FOR(p,X)FOR(q,Y&~g.a[p])if(Z&~g.a[p]&~g.a[q]){r=true;return;}});return r;}
struct Hole{U s;};
void holes(const G&g,vector<U>&out){ // induced cycles len>=4, by DFS from min vertex
  out.clear();
  for(int s=0;s<g.n;s++){U hi=full(g)&~((2u<<s)-1);
    function<void(int,int,U,U)> rec=[&](int first,int last,U path,U forb){ // forb: nbrs of internal vertices
      FOR(w,g.a[last]&hi&~path&~forb){ if(g.a[w]>>s&1){ if(w>(U)first) { U c=path|1u<<w; if(PC(c)>=4) out.push_back(c);} } else rec(first,w,path|1u<<w,forb|g.a[last]); } };
    FOR(f,g.a[s]&hi) { // first; internal
      FOR(w,g.a[f]&hi&~g.a[s]) rec(f,w,1u<<s|1u<<f|1u<<w,g.a[f]);
    } } }
struct Prism{U s;U q[3];};
void prisms(const G&g,vector<Prism>&o){o.clear();tris(g,[&](U x,U y,U z){FOR(p,g.a[x]&~g.a[y]&~g.a[z]&~(1u<<y|1u<<z))FOR(q,g.a[y]&g.a[p]&~g.a[x]&~g.a[z]&~(1u<<x|1u<<z))FOR(r,g.a[z]&g.a[p]&g.a[q]&~g.a[x]&~g.a[y]&~(1u<<x|1u<<y)){Prism P;U X=1u<<x|1u<<p,Y=1u<<y|1u<<q,Z=1u<<z|1u<<r;P.s=X|Y|Z;P.q[0]=X|Y;P.q[1]=X|Z;P.q[2]=Y|Z;o.push_back(P);}});}
U nb(const G&g,U s){U t=0;FOR(v,s)t|=g.a[v];return t|s;}
bool phca(const G&g){ if(claw(g)||net(g)||sun(g))return false; vector<U>h;holes(g,h);for(U c:h){if(nb(g,c)!=full(g))return false; if(PC(c)<=5)FOR(v,full(g)&~c)if((g.a[v]&c)==c)return false;} vector<Prism>p;prisms(g,p);return p.empty();}
bool splits(const G&g,int v,U s){U t=g.a[v]&s;return t&&t!=s;}
bool homog(const G&g,U A,U B){FOR(v,full(g)&~(A|B))if(splits(g,v,A)||splits(g,v,B))return false;return true;}
bool proper(const G&g,U A,U B){FOR(v,A)if(!splits(g,v,B))return false;FOR(v,B)if(!splits(g,v,A))return false;return true;}
typedef pair<U,U> PP;
void maxpairs(const G&g,vector<PP>&o){vector<PP> all;vector<U> cl;for(U s=1;s<=full(g);s++)if(PC(s)>=2&&clique(g,s))cl.push_back(s);
 for(U A:cl)for(U B:cl)if(A<B&&!(A&B)&&homog(g,A,B)&&proper(g,A,B))all.push_back({A,B});
 o.clear();auto inc=[](PP p,PP q){return (!(p.first&~q.first)&&!(p.second&~q.second))||(!(p.first&~q.second)&&!(p.second&~q.first));};
 for(auto&p:all){bool m=true;for(auto&q:all)if(p!=q&&inc(p,q)){m=false;break;}if(m)o.push_back(p);}}
const char*N[]={"L2.2","L2.3constr","L2.3exists","L2.4disj","module","noSun","noW5","domSqCenter","prism3dom","longholeDom","T2.1repl"};
struct Tal{long cnt=0,ndsq=0,ndg=0,pairs2=0,repl=0,fail[11]={0};string ex[11];};
map<string,Tal> T;
int main(){string line;while(getline(cin,line)){G g;g.n=line[0]-63;memset(g.a,0,sizeof g.a);int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++)if((line[1+k/6]-63)>>(5-k%6)&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}
 bool c=claw(g),nt=net(g);if(c&&nt)continue; bool co=conn(g);if(!co&&(c||nt))continue;int al=alpha(g,full(g));if(al<3||(al==3&&(c||nt||!co)))continue;
 string cls=string(co?"":"disconnected ")+(c?"clawOK ":"")+(nt?"netOK ":"")+(al==3?"alpha=3":"alpha>=4");if(cls=="alpha>=4")cls="* HYPOTHESES (conn,claw-free,net-free,alpha>=4)";cls="n="+to_string(g.n)+" "+cls;
 Tal&t=T[cls];t.cnt++;auto F=[&](int i){if(!t.fail[i]++)t.ex[i]=line;};
 vector<U>h;holes(g,h);vector<U>nd;U V=full(g);bool f22=0,f23=0,f5=0,fl=0,fc=0;
 for(U C:h){U N1=nb(g,C);bool dom=N1==V;int l=PC(C);
  if(l>=5&&!dom)fl=1; if(l==5)FOR(v,V&~C)if((g.a[v]&C)==C)f5=1;
  if(l==4&&dom)FOR(v,V&~C)if((g.a[v]&C)==C)fc=1;
  if(l==4&&!dom){nd.push_back(C);t.ndsq++;
   set<U> E;U H=0;FOR(v,V&~C){U e=g.a[v]&C;if(PC(e)==2&&clique(g,e)){E.insert(e);}}
   U in=~0u;for(U e:E)for(U f:E)if(PC(e&f)==1)f22=1;
   // constructive 2.3 for every r,x with x having edge
   U D2=nb(g,N1)&~N1; FOR(r,D2)FOR(x,g.a[r]&N1&~C){U e=g.a[x]&C;if(!(PC(e)==2&&clique(g,e))){f23=1;continue;}
     U L=g.a[x]&~g.a[r]&~(1u<<r);U R=0;FOR(v,V&~(g.a[x]|1u<<x|g.a[r]|1u<<r))if(g.a[v]&L)R|=1u<<v;
     if(!clique(g,L)||!clique(g,R)||(C&~(L|R))){f23=1;continue;}
     vector<U> sq;for(U S:h)if(PC(S)==4&&!(S&~(L|R)))sq.push_back(S);vector<char>in2(sq.size(),0);deque<U>Q{C};U AB=0;while(!Q.empty()){U S=Q.front();Q.pop_front();AB|=S;for(size_t i=0;i<sq.size();i++)if(!in2[i]&&(sq[i]&S&L)&&(sq[i]&S&R)){in2[i]=1;Q.push_back(sq[i]);}}
     U A=AB&L,B=AB&R;if(!proper(g,A,B)||!homog(g,A,B)||PC(C&A)!=2)f23=1;}
  }}
 if(f22)F(0);if(f23)F(1);if(nd.size())t.ndg++;
 vector<PP>mp;maxpairs(g,mp);bool dis=true;U used=0;for(auto&p:mp){U s=p.first|p.second;if(used&s)dis=false;used|=s;}if(!dis)F(3);if(mp.size()>1)t.pairs2++;
 bool cov=true;for(U C:nd){bool ok=false;for(auto&p:mp)if(PC(C&p.first)==2&&PC(C&p.second)==2)ok=true;if(!ok)cov=false;}if(!cov)F(2);
 for(U M=1;M<V;M++)if(!clique(g,M)){bool m=true;FOR(v,V&~M)if(splits(g,v,M)){m=false;break;}if(m){F(4);break;}}
 if(sun(g))F(5);if(f5)F(6);if(fc)F(7);if(fl)F(9);
 vector<Prism>P;prisms(g,P);for(auto&p:P)if(nb(g,p.q[0])==V&&nb(g,p.q[1])==V&&nb(g,p.q[2])==V){F(8);break;}
 if(dis){bool bad=false;function<void(size_t,G)>rec=[&](size_t i,G x){if(bad)return;if(i==mp.size()){t.repl++;if(!phca(x))bad=true;return;}
   for(int s=0;s<2;s++){U A=s?mp[i].second:mp[i].first,B=s?mp[i].first:mp[i].second;for(U z=A;;z=(z-1)&A){G y=x;FOR(v,A){if(z>>v&1)y.a[v]|=B;else y.a[v]&=~B;}FOR(w,B){y.a[w]=(y.a[w]&~A)|z;}rec(i+1,y);if(!z)break;}}};rec(0,g);if(bad)F(10);}else F(10);
}
 for(auto&[c,t]:T){printf("%s: graphs %ld, with nondom square %ld, nondom squares %ld, >=2 max pairs %ld, replacement graphs tested %ld\n",c.c_str(),t.cnt,t.ndg,t.ndsq,t.pairs2,t.repl);for(int i=0;i<11;i++)if(t.fail[i])printf("     FAIL %-12s %ld  first %s\n",N[i],t.fail[i],t.ex[i].c_str());}
}
