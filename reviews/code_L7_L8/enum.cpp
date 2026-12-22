// CN-free enumeration by vertex extension; PCA by direct generation of arc models; brute force homogeneous pairs
#define MAXN 32
#include <nauty/nauty.h>
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; typedef array<U,12> G; // adjacency masks
#define FOR(i,m) for(U _m=(m),i;_m&&((i=__builtin_ctz(_m)),1);_m&=_m-1)
string canon(const G&g,int n){ static DEFAULTOPTIONS_GRAPH(o); o.getcanon=TRUE;o.defaultptn=TRUE; statsblk st; graph a[MAXN],c[MAXN]; int lab[MAXN],ptn[MAXN],orb[MAXN];
 for(int i=0;i<n;i++){EMPTYSET(a+i,1); FOR(j,g[i]) ADDELEMENT(a+i,j);} densenauty(a,lab,ptn,orb,&o,&st,1,n,c);
 string s; unsigned acc=0;int b=0; for(int i=1;i<n;i++)for(int j=0;j<i;j++){acc=acc*2+!!ISELEMENT(c+i,j); if(++b==8){s+=char(acc);acc=0;b=0;}} if(b)s+=char(acc<<(8-b)); return s;}
G dec(const string&s,int n){G g{};int k=0;for(int i=1;i<n;i++)for(int j=0;j<i;j++,k++) if((unsigned char)s[k/8]>>(7-k%8)&1){g[i]|=1u<<j;g[j]|=1u<<i;}return g;}
bool clique(const G&g,U S){FOR(v,S) if((S&~g[v])!=(1u<<v))return 0;return 1;}
bool conn(const G&g,U S){if(!S)return 1;U r=S&-S,o=0;while(r!=o){o=r;FOR(v,o)r|=g[v]&S;}return r==S;}
int alpha(const G&g,U S){if(!S)return 0;int v=__builtin_ctz(S);int a=1+alpha(g,S&~g[v]&~(1u<<v)); if(!(S&g[v]))return a; return max(a,alpha(g,S&~(1u<<v)));}
bool cnfree(const G&g,U S){ // full brute force
 FOR(v,S){U N=g[v]&S; FOR(a,N){U M=N&~g[a]&~((2u<<a)-1); FOR(b,M) if(M&~g[b]&~((2u<<b)-1))return 0;}}
 FOR(a,S) FOR(b,g[a]&S&~((2u<<a)-1)) FOR(c,g[a]&g[b]&S&~((2u<<b)-1)){ U A=g[a]&S&~g[b]&~g[c]&~(1u<<b|1u<<c),B=g[b]&S&~g[a]&~g[c]&~(1u<<a|1u<<c),C=g[c]&S&~g[a]&~g[b]&~(1u<<a|1u<<b);
  FOR(x,A)FOR(y,B&~g[x]) if(C&~g[x]&~g[y])return 0;} return 1;}
int main(int c,char**v){int N=atoi(v[1]); vector<string> L={canon(G{},1)}; long totpairs=0,totprime=0;
 for(int n=2;n<=N;n++){ unordered_set<string> S; for(auto&s:L){G g=dec(s,n-1); for(U m=1;m<(1u<<(n-1));m++){ // quick claw at new vertex / centred at old
    bool ok=1; FOR(a,m){U M=m&~g[a]&~((2u<<a)-1); FOR(b,M) if(M&~g[b]&~((2u<<b)-1)){ok=0;break;} if(!ok)break;} if(!ok)continue;
    FOR(a,m){U M=g[a]&~m; FOR(b,M) if(M&~g[b]&~(1u<<b)){ok=0;break;} if(!ok)break;} if(!ok)continue;
    G h=g;h[n-1]=m;FOR(a,m)h[a]|=1u<<(n-1); if(!cnfree(h,(1u<<n)-1))continue; S.insert(canon(h,n));}}
  L.assign(S.begin(),S.end());
  // PCA: all monotone reach functions
  unordered_set<string> P; vector<int>R(n); long models=0;
  function<void(int)> rec=[&](int i){ if(i==n){ if(R[n-1]>R[0]+n)return; models++; G g{}; for(int a=0;a<n;a++)for(int j=a+1;j<=R[a];j++){int b=j%n; g[a]|=1u<<b;g[b]|=1u<<a;} if(conn(g,(1u<<n)-1))P.insert(canon(g,n)); return;}
   for(int r=max(i,i?R[i-1]:0);r<=i+n-1;r++){ if(i&&r>R[0]+n)break; R[i]=r; rec(i+1);} };
  rec(0);
  U V=(1u<<n)-1; long a4=0,na=0,nb=0,nc=0,mis=0,nd=0,more=0,pairs=0,badG=0,cross=0,pcaCN=0,a3=0,mis3=0;
  for(auto&s:P){G g=dec(s,n); if(alpha(g,V)>=4&&!S.count(s))pcaCN++;}
  for(auto&s:L){G g=dec(s,n); int al=alpha(g,V); if(al<3)continue; bool big=al>=4; if(big)a4++; else a3++;
   bool A=P.count(s); vector<U> K; for(U m=1;m<=V;m++) if((m&(m-1))&&clique(g,m))K.push_back(m);
   vector<pair<U,U>> HP; for(U X:K){ U cx=V,ax=V; FOR(q,X){cx&=g[q];ax&=~g[q];} U mixed=V&~X&~cx&~ax; for(U Y:K) if(Y>X&&!(X&Y)&&!(mixed&~Y)){ U cy=V,ay=V; FOR(q,Y){cy&=g[q];ay&=~g[q];} if(V&~Y&~cy&~ay&~X)continue; HP.push_back({X,Y}); }}
   bool cr=0; for(auto&[X,Y]:HP){ bool any=0; FOR(a1,X)FOR(a2,X&~(1u<<a1)){ U B1=g[a1]&~g[a2]&Y,B2=g[a2]&~g[a1]&Y; if(!B1||!B2)continue; any=1; FOR(b1,B1){cross++; for(int sw=0;sw<2;sw++){ U T=(V&~X&~Y)|1u<<a1|1u<<a2|1u<<b1; if(!conn(g,T)||!cnfree(g,T)||alpha(g,T)!=al)badG++; T=0;}} 
       FOR(b1,B1)FOR(b2,B2){U T=(V&~X&~Y)|1u<<a1|1u<<b2|1u<<b1; if(!conn(g,T)||!cnfree(g,T)||alpha(g,T)!=al)badG++;}} if(any){cr=1;pairs++;}}
   bool dom=1; if(1) FOR(p,V)FOR(q,g[p])FOR(r,g[q]&~g[p]&~(1u<<p))FOR(t,g[r]&g[p]&~g[q]&~(1u<<q)){ U D=g[p]|g[q]|g[r]|g[t]; if(D==V)continue; dom=0; if(!big)continue; nd++; bool f=0; for(auto&[X,Y]:HP){auto in=[&](U a,U b,U c,U d){U x=1u<<a|1u<<b,y=1u<<c|1u<<d;return ((x&~X)==0&&(y&~Y)==0)||((x&~Y)==0&&(y&~X)==0);}; if(in(p,q,r,t)||in(q,r,t,p)){f=1;break;}} if(!f)more++; }
   if(big){na+=A;nb+=!cr;nc+=dom; if(A!=!cr||A!=dom){mis++; if(mis<3){printf("MISMATCH pca%d nocross%d dom%d:",A,!cr,dom);for(int i=0;i<n;i++)FOR(j,g[i])if(j>(U)i)printf(" %d-%d",i,j);puts("");}}}
   else if(A!=!cr||A!=dom)mis3++;
   if(big&&cr&&v[2]){ /* dump */ FILE*f=fopen(v[2],"a");fprintf(f,"%d",n);for(int i=0;i<n;i++)fprintf(f," %u",g[i]);fputs("\n",f);fclose(f);} }
  printf("n=%d CNfree conn=%zu PCAconn=%zu models=%ld | alpha>=4: %ld pca=%ld nocross=%ld alldom=%ld MISMATCH=%ld PCAnotCN=%ld nondomC4=%ld moreoverfail=%ld crossingpairs=%ld cross=%ld badG'=%ld | alpha=3: %ld mism=%ld\n",n,L.size(),P.size(),models,a4,na,nb,nc,mis,pcaCN,nd,more,pairs,cross,badG,a3,mis3); fflush(stdout);
 }}
