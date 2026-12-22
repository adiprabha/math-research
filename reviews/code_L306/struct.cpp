// tests every assertion of 6.1 and 6.2 literally. stdin: g6 connected claw/net-free; argv1: file of PCA g6 (canonical, same labelling program)
#include "com.h"
map<string,ll> C; map<string,string> ex; string cur;
void fail(const string&k){C["FAIL "+k]++;ex.emplace(k,cur);}
#define CK(c,k) do{C["ok   " k]++;if(!(c)){C["ok   " k]--;fail(k);}}while(0)
typedef array<int,4> Q4; // labelled square a b c d ; p sees a,b
int main(int ac,char**av){unordered_set<string> P;{ifstream f(av[1]);string s;while(getline(f,s))P.insert(s);}
 while(getline(cin,cur)){G g=rd(cur);int n=g.n;U V=(1u<<n)-1;int al=alphaS(g,V);bool big=al>=4;C[big?"graphs a>=4":"graphs a<=3"]++;bool nd=0,sq=0,foundpair=0;
  auto has=[&](int v,int w){return g.e(v,w);};
  for(int a=0;a<n;a++)FB(b,g.a[a])FB(c,g.a[b]&~g.a[a]&~(1u<<a))FB(d,g.a[a]&g.a[c]&~g.a[b]&~(1u<<b)){ // all 8 labellings
   sq=1;U Q=1u<<a|1u<<b|1u<<c|1u<<d;U Un=0,O=V&~Q;FB(v,O)if(!(g.a[v]&Q))Un|=1u<<v;
   map<U,U> side;U S2=0;FB(v,O&~Un){U N=g.a[v]&Q;bool sd=pc(N)==2&&((N&(1u<<a|1u<<c))&&(N&(1u<<b|1u<<d)));CK(pc(N)>=3||sd,"6.1 nbr on square is side or >=3");if(sd){side[N]|=1u<<v;S2|=1u<<v;}else CK(!(g.a[v]&Un),"6.1 >=3 has no nbr in U");}
   if(!Un){ if(big){ // satellites claim: every stable 4-set lies outside Q one per side
      U R=O;FB(s1,V)FB(s2,V&~g.a[s1]&~((2u<<s1)-1))FB(s3,V&~g.a[s1]&~g.a[s2]&~((2u<<s2)-1))FB(s4,V&~g.a[s1]&~g.a[s2]&~g.a[s3]&~((2u<<s3)-1)){U T=0;for(int s:{s1,s2,s3,s4})T|=1u<<s;
       bool ok=!(T&Q);set<U> ss;for(int s:{s1,s2,s3,s4}){U N=g.a[s]&Q;ok&=(S2>>s&1);ss.insert(N);}CK(ok&&ss.size()==4,"6.2 stable 4-set = one satellite per side");}}
     continue;}
   nd=1;
   U AB=1u<<a|1u<<b,BC=1u<<b|1u<<c;bool any=0;FB(p,S2)if(g.a[p]&Un)any=1;CK(any,"6.1 exists u~p with side");
   FB(p,side[AB])if(g.a[p]&Un){
     if(side[BC]){U Up=0;FB(v,Un)if((g.a[v]&S2)==S2)Up|=1u<<v;CK(Up==Un,"6.1 U=U+ when two sides meet (no alpha hyp)");bool cl=1;FB(v,Un)cl&=((g.a[v]|1u<<v)&Un)==Un;CK(cl,"6.1 U clique (no alpha hyp)");
       if(big)fail("6.1 side bc excluded for alpha>=4");else C["a<=3 square with bc side (alpha needed)"]++;}
     else if(big)C["ok   6.1 side bc excluded for alpha>=4"]++;
     if(!big)continue;
     FB(u,g.a[p]&Un){ // move closure
       set<Q4> seen;vector<Q4> st;Q4 q0={a,b,c,d};seen.insert(q0);st.push_back(q0);U A=1u<<a|1u<<b,B=1u<<c|1u<<d;bool Bcl=1;
       for(size_t i=0;i<st.size();i++){Q4 q=st[i];U qm=0;for(int x:q)qm|=1u<<x;CK(!(g.a[u]&qm)&&(g.a[p]&qm)==(1u<<q[0]|1u<<q[1])&&!(qm>>u&1)&&!(qm>>p&1),"6.1 u,p invariants under moves");
        for(int k=0;k<4;k++){U z=g.a[q[k]]&g.a[q[(k+1)%4]]&g.a[q[(k+3)%4]]&~g.a[q[(k+2)%4]]&~qm;FB(y,z){Q4 r=q;r[k]=y;CK(has(y,r[(k+1)%4])&&!has(r[k],r[(k+2)%4]),"6.1 new square");if(seen.insert(r).second){st.push_back(r);if(k<2)A|=1u<<y;else{ if((B&~(1u<<y))&~g.a[y])Bcl=0;B|=1u<<y;}}}}}
       CK(!(A&B),"6.1 A,B disjoint");bool Ac=1,Bc=Bcl;FB(x,A)Ac&=((g.a[x]|1u<<x)&A)==A;FB(x,B)Bc&=((g.a[x]|1u<<x)&B)==B;CK(Ac,"6.1 A clique");CK(Bc,"6.1 B clique");
       bool h=1;FB(x,V&~A&~B){U s=g.a[x]&A,t=g.a[x]&B;h&=(s==0||s==A)&&(t==0||t==B);}CK(h,"6.1 homogeneous");foundpair|=Ac&&Bc&&h;}
   }}
  C[string(big?"a>=4 ":"a<=3 ")+(nd?"nondominating square":sq?"squares, all dominate":"no square")]++;
  bool pca=P.count(cur);
  if(big){CK(foundpair||!nd,"6.1 conclusion");CK(nd||pca,"6.2 conclusion: PCA");CK(pca||foundpair,"structural claim");if(nd&&pca)C["a>=4 nondominating square and PCA"]++;}
  else if(!pca&&!nd)C["a<=3 all squares dominate, not PCA"]++;
  if(!nd){ // the four obstructions of 6.2
   bool w4=0,w5=0,pr=0,tent=0;for(int z=0;z<n;z++)FB(a,g.a[z])FB(b,g.a[z]&g.a[a])FB(c,g.a[z]&g.a[b]&~g.a[a]&~(1u<<a)){if(g.a[z]&g.a[c]&g.a[a]&~g.a[b]&~(1u<<b))w4=1;FB(d,g.a[z]&g.a[c]&~g.a[a]&~g.a[b]&~(1u<<b))if(g.a[z]&g.a[d]&g.a[a]&~g.a[b]&~g.a[c]&~(1u<<z))w5=1;}
   for(int a=0;a<n;a++)FB(b,g.a[a])FB(p,g.a[a]&g.a[b]){FB(d,g.a[a]&~g.a[b]&~g.a[p]&~(1u<<b)&~(1u<<p))FB(c,g.a[d]&g.a[b]&~g.a[a]&~g.a[p]&~(1u<<a))if(g.a[c]&g.a[d]&g.a[p]&~g.a[a]&~g.a[b])pr=1;
     FB(X,g.a[a]&g.a[b]&~g.a[p]&~(1u<<p))FB(Y,g.a[a]&g.a[p]&~g.a[b]&~g.a[X]&~(1u<<b))if(g.a[b]&g.a[p]&~g.a[a]&~g.a[X]&~g.a[Y]&~(1u<<a))tent=1;}
   if(big){CK(!w4,"6.2 no W4");CK(!w5,"6.2 no W5");CK(!pr,"6.2 no prism");CK(!tent,"6.2 no tent");}else if(!sq||1){C["a<=3 all dominate with W4"]+=w4;C["a<=3 all dominate with W5"]+=w5;C["a<=3 all dominate with prism"]+=pr;C["a<=3 all dominate with tent"]+=tent;}
   if(!w4&&!w5&&!pr&&!tent)CK(pca,"Cor 2.6 implies PCA");}
 }
 for(auto&x:C)printf("%-62s %lld\n",x.first.c_str(),x.second);for(auto&x:ex)printf("EX %s: %s\n",x.first.c_str(),x.second.c_str());}
