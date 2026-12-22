#include "common.h"
map<string,long> C; map<string,string> ex; string cur;
void bad(const string&k){if(!C[k]++)ex[k]=cur;}
int tau(const G&g){set<U>s;for(int i=0;i<g.n;i++)s.insert(g.a[i]|1u<<i);return s.size();}
bool mixed(const G&g,int y,U S){U t=g.a[y]&S;return t&&t!=S;}
bool clq(const G&g,U S){FB(v,S)if((S&~(1u<<v))&~g.a[v])return false;return true;}
// find induced copy of H (small) by backtracking
bool sub(const G&g,const G&h,int k,int*m,U used){if(k==h.n)return true;for(int v=0;v<g.n;v++)if(!(used>>v&1)){bool ok=true;for(int i=0;i<k&&ok;i++)ok=g.e(m[i],v)==h.e(i,k);if(ok){m[k]=v;if(sub(g,h,k+1,m,used|1u<<v))return true;}}return false;}
G mk(int n,vector<pair<int,int>>e){G g;g.n=n;memset(g.a,0,sizeof g.a);for(auto[i,j]:e){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}return g;}
bool has(const G&g,const G&h){int m[16];return sub(g,h,0,m,0);}
int main(int c,char**v){int amin=c>1?atoi(v[1]):4,amax=c>2?atoi(v[2]):99;
 G S3=mk(6,{{0,1},{1,2},{0,2},{3,1},{3,2},{4,0},{4,2},{5,0},{5,1}});
 // a0 b1 c2 d3 x4 y5 w6
 vector<pair<int,int>>f{{0,1},{1,2},{2,3},{3,0},{4,0},{4,1},{5,1},{5,2},{6,4},{6,5}};G F0=mk(7,f);f.push_back({4,5});G F1=mk(7,f);
 G W4=mk(5,{{0,1},{1,2},{2,3},{3,0},{4,0},{4,1},{4,2},{4,3}}),W5=mk(6,{{0,1},{1,2},{2,3},{3,4},{4,0},{5,0},{5,1},{5,2},{5,3},{5,4}});
 G PR=mk(6,{{0,1},{1,2},{0,2},{3,4},{4,5},{3,5},{0,3},{1,4},{2,5}});
 G g;while(getline(cin,cur)){istringstream is(cur+"\n");auto*o=cin.rdbuf(is.rdbuf());rd(g);cin.rdbuf(o);
  int n=g.n;U V=(1u<<n)-1;int al=alp(g,V);if(al<amin||al>amax)continue;C["graphs"]++;
  bool s3=has(g,S3),f0=has(g,F0),f1=has(g,F1);if(s3)bad("L6: S3 occurs");if(f0)bad("L6: F0 occurs");if(f1)bad("L6: F1 occurs");
  bool alldom=true,P=pca(g);int nsq=0; set<pair<U,U>>pairs;
  for(int a=0;a<n;a++)FB(b,g.a[a])FB(cc,g.a[b]&~g.a[a]&~(1u<<a))FB(d,g.a[cc]&g.a[a]&~g.a[b]&~(1u<<b)){ // all labelled squares
    nsq++;U Q=1u<<a|1u<<b|1u<<cc|1u<<d,N=g.a[a]|g.a[b]|g.a[cc]|g.a[d]|Q;if(N==V)continue;alldom=false;
    // all w at distance 2, all x seeing exactly a,b
    FB(x,V&~Q)if((g.a[x]&Q)&&(g.a[x]&~N)){U t=g.a[x]&Q;if(__builtin_popcount(t)!=2||!clq(g,t))bad("3.3: x not on consecutive pair");
     if(t!=(1u<<a|1u<<b))continue;
     FB(w,g.a[x]&~N){C["configs(sq,x,w)"]++;
      U L=g.a[x]&~g.a[w]&~(1u<<w),R=0;FB(u,V&~g.a[x]&~g.a[w]&~(1u<<x)&~(1u<<w))if(g.a[u]&L)R|=1u<<u;
      if(!clq(g,L))bad("3.3: L not clique");if(!clq(g,R))bad("3.3: R not clique");
      if(((L>>a)&(L>>b)&(R>>cc)&(R>>d)&1)==0)bad("3.3: ab/cd not in L/R");
      // local rule over ALL squares p q v u, p,q in L; v,u in R
      FB(p,L)FB(q,L&~(1u<<p))FB(r,R&g.a[q]&~g.a[p])FB(s,R&g.a[p]&~g.a[q]){U Z=1u<<p|1u<<q|1u<<r|1u<<s;FB(y,V&~Z){C["localrule tests"]++;
        if(mixed(g,y,1u<<p|1u<<q)&&!(R>>y&1))bad("3.3: local rule ab");if(mixed(g,y,1u<<r|1u<<s)&&!(L>>y&1))bad("3.3: local rule cd");}}
      U A=1u<<a|1u<<b,B=1u<<cc|1u<<d;bool go=true;
      while(go){go=false;FB(y,V&~A&~B){if(mixed(g,y,A)){B|=1u<<y;go=true;break;}if(mixed(g,y,B)){A|=1u<<y;go=true;break;}}}
      bool ok=clq(g,A)&&clq(g,B)&&!(A&~L)&&!(B&~R);FB(y,A)ok&=mixed(g,y,B);FB(y,B)ok&=mixed(g,y,A);
      if(!ok)bad("3.3: closure not a proper homog pair");else pairs.insert({A,B});
     }}}
  if(alldom){C["all squares dominate"]++;if(nsq)C["  ...with >=1 square"]++;if(has(g,W4))bad("3.2: W4");if(has(g,W5))bad("3.2: W5");if(has(g,PR))bad("3.2: prism");if(!P)bad("P5(1): alldom but not PCA");}
  else {C["has nondominating square"]++;if(P)C["  ...yet PCA"]++;}
  if(!P){C["not PCA"]++; if(pairs.empty())bad("not PCA and no pair found");}
  for(auto[A,B]:pairs){if(__builtin_popcount(A)>__builtin_popcount(B))swap(A,B);int m=__builtin_popcount(A);
   for(int J=0;J<=m;J++){G h=g;int k=0;FB(p,A){if(k<J){h.a[p]&=~B;FB(q,B)h.a[q]&=~(1u<<p);}else{h.a[p]|=B;FB(q,B)h.a[q]|=1u<<p;}k++;}
    C["L7: replaced graphs"]++;if(claw(h)||net(h))bad("L7: G' not in C");if(tau(h)>=tau(g))bad("L7: tau not decreased");
    if(!conn(h))C["L7:  G' disconnected"]++;if(alp(h,V)<4)C["L7:  G' has alpha<=3"]++;}}
 }
 for(auto&[k,x]:C)printf("%-40s %ld %s\n",k.c_str(),x,ex.count(k)?("VIOLATION e.g. "+ex[k]).c_str():"");}
