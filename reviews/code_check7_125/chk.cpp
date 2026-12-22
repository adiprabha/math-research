// Checker for Lemma 12.5 / Step 2, written from the definitions in fhm-proof.tex.
// usage: chk MODE [drop=claw|net|dom|none]  MODE: g6 (stdin) | ext (circulants/thickenings + all 1- and 2-vertex extensions) | rnd SEED SECS | abs
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; typedef unsigned long long L;
#define P __builtin_popcount
#define FOR(x,M) for(U _##x=(M),x;_##x&&(x=__builtin_ctz(_##x),1);_##x&=_##x-1)
int n; U A[32]; bool dClaw,dNet,dDom; map<string,L> cnt; map<string,string> ex;
bool ad(int a,int b){return A[a]>>b&1;}
string g6(){string s(1,63+n);int k=0,x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){x=2*x+ad(i,j);if(++k==6){s+=char(63+x);k=x=0;}}if(k)s+=char(63+(x<<(6-k)));return s;}
bool claw(){for(int c=0;c<n;c++)FOR(x,A[c]){U r=A[c]&~A[x]&~((2u<<x)-1);FOR(y,r)if(r&~A[y]&~((2u<<y)-1))return 1;}return 0;}
bool net(){for(int p=0;p<n;p++)FOR(q,A[p]&~((2u<<p)-1))FOR(r,A[p]&A[q]&~((2u<<q)-1)){
  U X=A[p]&~A[q]&~A[r]&~(1u<<q|1u<<r),Y=A[q]&~A[p]&~A[r]&~(1u<<p|1u<<r),Z=A[r]&~A[p]&~A[q]&~(1u<<p|1u<<q);
  FOR(x,X)FOR(y,Y&~A[x])if(Z&~A[x]&~A[y])return 1;}return 0;}
bool conn(){U s=1,o=0,all=(n==32?~0u:(1u<<n)-1);while(s!=o){o=s;FOR(v,s)s|=A[v];}return s==all;}
bool ndom(){U all=(1u<<n)-1;for(int a=0;a<n;a++)for(int c=a+1;c<n;c++)if(!ad(a,c)){U M=A[a]&A[c];FOR(b,M)FOR(d,M&~A[b]&~((2u<<b)-1))
  if((A[a]|A[b]|A[c]|A[d])!=all)return 1;}return 0;}
int best;vector<U> MS;
void mis(U cand,U s,int k){if(k>best){best=k;MS.clear();}if(k==best)MS.push_back(s);if(k+P(cand)<best)return;FOR(v,cand)mis(cand&~A[v]&~((2u<<v)-1),s|1u<<v,k+1);}
void rec(string k){if(!cnt[k]++)ex[k]=g6();}
bool induced(vector<int> v,vector<pair<int,int>> E){int k=v.size();for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){if(v[i]==v[j])return 0;
  bool e=0;for(auto&p:E)e|=(p==make_pair(i,j)||p==make_pair(j,i));if(e!=ad(v[i],v[j]))return 0;}return 1;}
// Step 2 for a numbering K. returns via counters
void step2(const vector<int>&s,const vector<U>&K,int m){int M=2*m;string t=m==3?" m=3":m==4?" m=4":" m>=5";
 auto Kc=[&](int c){return K[((c%M)+M)%M];};
 for(int c=0;c<M;c++){U F=Kc(c+1)|Kc(c+2),B=Kc(c-1)|Kc(c-2);FOR(u,Kc(c))FOR(v,Kc(c)){ if(u==v)continue;
  U ou=A[u]&F,ov=A[v]&F,iu=A[u]&B,iv=A[v]&B; if(u<v)cnt["class pairs"+t]++;
  bool uv=!(ou&~ov)&&!(iv&~iu),vu=!(ov&~ou)&&!(iu&~iv); if(u<v&&!uv&&!vu)rec("FAIL lemma 12.5"+t);
  U WW=ov&~ou,W2=ou&~ov; if(u<v&&WW&&W2)rec("FAIL step2 claim"+t);
  // indices: K_{2i-1}=V_i, K_{2i}=W_{i,i+1}; here c=2i-1 or 2i mod 2m, s indexed mod m
  bool isV=c&1;int i=isV?(c+1)/2:c/2;auto S=[&](int j){return s[((j%m)+m)%m];};
  FOR(w,WW)FOR(x,W2){ string kind=isV?"V":"W";
   bool pre=ad(u,v)&&ad(v,w)&&ad(u,x)&&!ad(u,w)&&!ad(v,x)&&w!=x; if(!pre)rec("BAD pre"+t);
   if(ad(w,x)){ if(u>v)continue; string k="branch C4 "+kind+t;rec(k);
     U C=1u<<u|1u<<v|1u<<w|1u<<x;int z=S(i+3);U N=A[u]|A[v]|A[w]|A[x];U al=1u<<S(i)|1u<<S(i+1)|(isV?0:1u<<S(i+2));
     U tr=0;for(int j=0;j<m;j++)if((N|C)>>s[j]&1)tr|=1u<<s[j];
     if(!induced({(int)u,(int)v,(int)w,(int)x},{{0,1},{1,2},{2,3},{3,0}}))rec("BAD C4 not induced"+t);
     if(tr&~al)rec("BAD C4 traces"+t);
     if(((C|N)>>z&1)||(al>>z&1))rec("BAD C4 s_{i+3} touches "+kind+t);
   }else{ bool w1=Kc(c+1)>>w&1,x1=Kc(c+1)>>x&1; if(w1==x1)rec("BAD same class"+t);
     if(!w1)continue; // covered by the ordered pair (v,u)
     string k="branch "+string(isV?"C5 V":"net W")+t;rec(k);
     if(isV){int q=S(i+1),z=S(i+2);U H=1u<<u|1u<<v|1u<<w|1u<<q|1u<<x,N=A[u]|A[v]|A[w]|A[q]|A[x];
      if(!induced({(int)u,(int)v,(int)w,q,(int)x},{{0,1},{1,2},{2,3},{3,4},{4,0}}))rec("BAD C5 not induced"+t);
      if((H|N)>>z&1)rec("BAD C5 s_{i+2} touches"+t);
     }else if(!induced({S(i+1),(int)u,(int)x,(int)w,S(i),S(i+2)},{{0,1},{0,2},{1,2},{0,3},{1,4},{2,5}}))rec("BAD net"+t);
   }}}}
}
bool dropping(){return dClaw||dNet||dDom;}
void proc(bool prefiltered=false){ if(!prefiltered){ if(!conn())return; if(!dClaw&&claw())return; best=4;MS.clear();mis((1u<<n)-1,0,0);if(MS.empty())return; if(!dNet&&net())return; if(!dDom&&ndom())return;}
 int m=best; cnt["graphs n="+string(n<10?"0":"")+to_string(n)]++; cnt["graphs alpha="+to_string(m)]++;
 for(U Sm:MS){cnt["(G,S) pairs"]++;vector<int> s;FOR(v,Sm)s.push_back(v);
  map<U,U> cl;bool ok=1;for(int v=0;v<n;v++){U t=(A[v]|1u<<v)&Sm;if(P(t)<1||P(t)>2)ok=0;cl[t]|=1u<<v;}
  if(ok)for(auto&p:cl)FOR(v,p.second)if(p.second&~A[v]&~(1u<<v))ok=0;
  if(!ok){rec("numbering impossible: classes");continue;}
  vector<U> Lk(32,0);for(auto&p:cl)if(P(p.first)==2){int a=__builtin_ctz(p.first),b=31-__builtin_clz(p.first);Lk[a]|=1u<<b;Lk[b]|=1u<<a;}
  for(int a:s)for(int b:s)if(a!=b){U Va=cl[1u<<a],Vb=cl[1u<<b];FOR(v,Va)if(A[v]&Vb)Lk[a]|=1u<<b;}
  int st=s[0];int e=0;for(int a:s){if(P(Lk[a])>2)ok=0;e+=P(Lk[a]);if(P(Lk[a])<=1)st=a;}
  if(!ok){rec("numbering impossible: degree");continue;}
  vector<int> o={st};U seen=1u<<st;while(1){U r=Lk[o.back()]&~seen;if(!r)break;int y=__builtin_ctz(r);o.push_back(y);seen|=1u<<y;}
  if((int)o.size()!=m){rec("numbering impossible: L disconnected");continue;}
  cnt[e==2*m?"L cycle":"L path"]++;
  for(int rf=0;rf<2;rf++){ if(rf)reverse(o.begin(),o.end());
   vector<U> K(2*m,0);U un=0;for(int i=0;i<m;i++){K[(2*i-1+2*m)%(2*m)]=cl[1u<<o[i]];auto it=cl.find(1u<<o[i]|1u<<o[(i+1)%m]);K[2*i]=it==cl.end()?0:it->second;}
   int tot=0;for(U k:K){tot+=P(k);un|=k;}if(tot!=n||un!=(1u<<n)-1){rec("BAD partition");continue;}
   bool dist=1;for(int c=0;c<2*m;c++)for(int d=0;d<2*m;d++){int q=((d-c)%(2*m)+2*m)%(2*m);if(q<=2||q>=2*m-2)continue;FOR(v,K[c])if(A[v]&K[d])dist=0;}
   if(!dist){rec("(12.1) fails, skipped");continue;}
   step2(o,K,m);}
 }}
void fromg6(const string&l){n=l[0]-63;memset(A,0,sizeof A);int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((l[1+k/6]-63)>>(5-k%6)&1){A[i]|=1u<<j;A[j]|=1u<<i;}}
void addv(U N){A[n]=N;FOR(v,N)A[v]|=1u<<n;n++;}
void delv(){n--;for(int i=0;i<n;i++)A[i]&=~(1u<<n);A[n]=0;}
mt19937 R;
bool good(){if(!conn()||claw())return 0;best=4;MS.clear();mis((1u<<n)-1,0,0);return !MS.empty()&&!net()&&!ndom();}
// all neighbourhoods giving a claw-free extension; keep the qualifying ones
void ext(int depth){U lim=1u<<n;vector<U> acc;for(U N=1;N<lim;N++){addv(N);if(!claw()&&good()){proc(true);acc.push_back(N);}delv();}
 cnt["ext accepted depth "+to_string(depth)]+=acc.size();
 if(depth>1){shuffle(acc.begin(),acc.end(),R);if(acc.size()>40)acc.resize(40);for(U N:acc){addv(N);ext(depth-1);delv();}}}
int main(int c,char**v){string mode=v[1];string dr=v[c-1];dClaw=dr=="claw";dNet=dr=="net";dDom=dr=="dom";
 if(mode=="g6"){string l;while(getline(cin,l)){cnt["read"]++;fromg6(l);proc();}}
 if(mode=="ext"){for(int N=8;N<=16;N++)for(int k=1;k<=4;k++){ if(2*k+1>=N)continue; n=N;memset(A,0,sizeof A);for(int i=0;i<N;i++)for(int d=1;d<=k;d++){int j=(i+d)%N;A[i]|=1u<<j;A[j]|=1u<<i;}
   if(!good()){printf("C_%d^%d not in class\n",N,k);continue;} proc(true);printf("C_%d^%d in class, alpha %d\n",N,k,best);ext(N<=12?2:1);}}
 if(mode=="rnd"){R.seed(atoi(v[2]));auto t0=time(0);int T=atoi(v[3]);L tries=0;unordered_set<string> seen;
  while(time(0)-t0<T){ // random proper circular arc graph: points on a circle, monotone reach
   n=9+R()%12;memset(A,0,sizeof A);vector<double>p(n);for(auto&x:p)x=R()/4294967296.0;sort(p.begin(),p.end());double r=0.08+0.17*(R()/4294967296.0),j=(R()%2)*0.9;
   vector<double> f(n);double prev=-1;for(int i=0;i<n;i++){f[i]=max(prev,p[i]+r*(1-j*(R()/4294967296.0)));prev=f[i];}
   for(int i=0;i<n;i++)for(int k=1;k<n;k++){int q=(i+k)%n;double y=p[q]+(q<i);if(y<=f[i]){A[i]|=1u<<q;A[q]|=1u<<i;}else break;}
   if(R()%3==0)for(int i=0;i+1<n;i+=1+R()%2){ // twin-ize some
     }
   if(!good())continue;
   for(int st=0;st<400;st++){tries++;U B[32];int n0=n;memcpy(B,A,sizeof A);int q=R()%6;
     if(q<4){int f2=1+R()%3;while(f2--){int a=R()%n,b=R()%n;if(a!=b){A[a]^=1u<<b;A[b]^=1u<<a;}}}
     else if(q==4&&n<21){int t=R()%n;U N=A[t]|(R()%4?1u<<t:0);if(R()%2)N^=1u<<(R()%n);addv(N);}
     else if(n>9){int t=R()%n;int z=n-1;for(int a=0;a<n;a++){A[a]&=~(1u<<t);}A[t]=0;if(t!=z){U Z=A[z];for(int a=0;a<n;a++)A[a]&=~(1u<<z);A[z]=0;A[t]=Z&~(1u<<t);FOR(a,A[t])A[a]|=1u<<t;}n--;}
     if(good()){if(seen.insert(g6()).second)proc(true);}else{n=n0;memcpy(A,B,sizeof A);}}
   if(seen.size()>3000000)seen.clear();}
  cnt["rnd tries"]=tries;}
 if(mode=="abs"){ // all local configurations on S + {u,v,w,x}: exhaustive over class positions, coincidences with S, and adjacency
  for(int m=3;m<=8;m++)for(int cc=0;cc<2*m;cc++)for(int dw=1;dw<=2;dw++)for(int dx=1;dx<=2;dx++)for(int co=0;co<16;co++)for(int e=0;e<4;e++){
   // co: which of u,v,w,x is the element of S (V-classes only). base u~v, v~w, u~x forced by the supposition; e bit0: w~x
   int M=2*m;int cl[4]={cc,cc,(cc+dw)%M,(cc+dx)%M};bool ok=!(co&1&&co&2)&&e<2;int id[4];n=m;memset(A,0,sizeof A);
   for(int t=0;t<4&&ok;t++){bool V=cl[t]&1;int i=V?((cl[t]+1)/2)%m:cl[t]/2;if(co>>t&1){if(!V)ok=0;id[t]=i;}else{addv(V?1u<<i:1u<<i|1u<<((i+1)%m));id[t]=n-1;}}
   if(!ok||id[2]==id[3])continue;
   int E[6][2]={{0,1},{1,2},{0,3},{0,2},{1,3},{2,3}};int want[6]={1,1,1,0,0,e&1};
   for(int k=0;k<6;k++){int a=id[E[k][0]],b=id[E[k][1]];bool sa=a<m,sb=b<m;if(sa||sb){if((int)ad(a,b)!=want[k])ok=0;}else if(want[k]){A[a]|=1u<<b;A[b]|=1u<<a;}}
   if(!ok)continue; if(cl[2]==cl[3]&&!want[5]){cnt["abs excluded: same class nonadjacent"]++;continue;}
   cnt["abs configurations m="+to_string(m)]++;
   vector<int> s(m);iota(s.begin(),s.end(),0);vector<U> K(M,0);for(int i=0;i<m;i++)K[(2*i-1+M)%M]|=1u<<i;for(int t=0;t<4;t++)K[cl[t]]|=1u<<id[t];step2(s,K,m);}
 }
 for(auto&p:cnt){printf("%-45s %llu",p.first.c_str(),p.second);if(ex.count(p.first)&&p.first[0]!='b')printf("   first: %s",ex[p.first].c_str());puts("");}
}
