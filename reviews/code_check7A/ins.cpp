// Literal implementation of section "The weighted insertion". Input: graph6 lines of B (= complement of G).
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned U;
#define FAIL(...) do{printf("FAIL %s: ",cur.c_str());printf(__VA_ARGS__);puts("");nfail++;}while(0)
string cur; ll nfail=0; int n; U N_[32]; // N_=B-neighbourhood
bool Bd(int u,int v){return N_[u]>>v&1;}
bool Gadj(int u,int v){return u!=v&&!Bd(u,v);}
bool isTriple(U s){ if(__builtin_popcount(s)!=3)return 0; for(int i=0;i<n;i++)if(s>>i&1)if((s&~(1u<<i))&~N_[i])return 0; return 1;}
bool isPair(U s){ if(__builtin_popcount(s)!=2)return 0; int a=__builtin_ctz(s); return N_[a]>>__builtin_ctz(s&(s-1))&1;}
bool hasTriple(U s){for(U a=s;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1)for(U c=b&(b-1);c;c&=c-1)if(isTriple((a&-a)|(b&-b)|(c&-c)))return 1;return 0;}
bool commPairs(U e,U f){return !(e&f)&&hasTriple(e|f);}
bool inClass(){ // direct: no K4 in B, no claw, no net in G
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(Bd(a,b))for(int c=b+1;c<n;c++)if(Bd(a,c)&&Bd(b,c)){
    U T=1u<<a|1u<<b|1u<<c;
    for(int v=0;v<n;v++)if(!(T>>v&1)){int k=__builtin_popcount(N_[v]&T); if(k==0||k==3)return 0;}
    vector<int> pa,pb,pc; for(int v=0;v<n;v++)if(!(T>>v&1)){U m=N_[v]&T; if(m==(T&~(1u<<a)))pa.push_back(v); if(m==(T&~(1u<<b)))pb.push_back(v); if(m==(T&~(1u<<c)))pc.push_back(v);}
    for(int x:pa)for(int y:pb)if(!Bd(x,y))for(int z:pc)if(!Bd(x,z)&&!Bd(y,z))return 0; }
  return 1;}
struct P{U s;int j;int w;U out; bool operator<(const P&o)const{return s<o.s;} bool operator==(const P&o)const{return s==o.s&&j==o.j&&w==o.w&&out==o.out;}};
typedef vector<P> H; // sorted by support mask; out = union of supports of pieces pointed to
bool nadj(const P&a,const P&b,bool M){ if(!M)return Gadj(__builtin_ctz(a.s),__builtin_ctz(b.s)); if(a.w==3||b.w==3)return 1; return !commPairs(a.s,b.s);}
H put(const H&h,P g,bool M){g.out=0;for(auto&x:h)if(nadj(g,x,M))g.out|=x.s;H r=h;r.push_back(g);sort(r.begin(),r.end());return r;}
bool isSource(const H&h,int i){for(auto&x:h)if(x.out&h[i].s)return 0;return 1;}
int nsinks(const H&h,int*w=0){int k=0;for(auto&x:h)if(!x.out){k++;if(w)*w=x.w;}return k;}
H removeP(const H&h,U s){H r;for(auto&x:h)if(x.s!=s){P y=x;y.out&=~s;r.push_back(y);}return r;}
U supp(const H&h){U s=0;for(auto&x:h)s|=x.s;return s;} int deg(const H&h){int s=0;for(auto&x:h)s+=x.w;return s;}
struct St{H M,D;};
vector<pair<U,U>> peel(const St&s){vector<pair<U,U>> r;for(size_t i=0;i<s.M.size();i++)if(s.M[i].w==1&&isSource(s.M,i))for(size_t j=0;j<s.D.size();j++)if(isSource(s.D,j)&&isTriple(s.M[i].s|s.D[j].s))r.push_back({s.M[i].s,s.D[j].s});return r;}
bool acyc(const H&h){H r=h;while(r.size()){bool f=0;for(size_t i=0;i<r.size();i++)if(isSource(r,i)){r=removeP(r,r[i].s);f=1;break;}if(!f)return 0;}return 1;}
bool consistent(const H&h,bool M){for(size_t i=0;i<h.size();i++)for(size_t j=0;j<h.size();j++)if(i!=j){if(h[i].s&h[j].s)return 0;int a=!!(h[i].out&h[j].s),b=!!(h[j].out&h[i].s);if(a&&(h[i].out&h[j].s)!=h[j].s)return 0;if(a+b!=(nadj(h[i],h[j],M)?1:0))return 0;}return acyc(h);}
string key(const St&s){string k;auto a=[&](const H&h){for(auto&x:h){U v[3]={x.s,(U)x.j|(U)x.w<<16,x.out};k.append((char*)v,12);}k.push_back('|');};a(s.M);a(s.D);return k;}
map<U,int> Dl; vector<U> pairs_,triples_;
void setup(){pairs_.clear();triples_.clear();Dl.clear();U all=(1u<<n)-1;for(U s=1;s<=all;s++){int c=__builtin_popcount(s);if(c==2&&isPair(s))pairs_.push_back(s);if(c==3&&isTriple(s))triples_.push_back(s);}
  map<U,int> s33,i3;for(U a:triples_)for(U b:triples_)if(!(a&b))s33[a|b]++;
  int L=pairs_.size();for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)if(commPairs(pairs_[i],pairs_[j]))for(int k=j+1;k<L;k++)if(commPairs(pairs_[i],pairs_[k])&&commPairs(pairs_[j],pairs_[k]))i3[pairs_[i]|pairs_[j]|pairs_[k]]++;
  for(auto&x:i3)if(s33[x.first]<x.second)FAIL("Delta<0");
  for(auto&x:s33){int d=x.second-(i3.count(x.first)?i3[x.first]:0);if(d>0)Dl[x.first]=d;}}
// all heaps on set of pieces with exactly one sink
void orient(const vector<P>&ps,size_t i,H&h,bool M,vector<H>&out){ // add piece i with any acyclic orientation
  if(i==ps.size()){if(nsinks(h)==1){H r=h;sort(r.begin(),r.end());out.push_back(r);}return;}
  vector<int> nb;for(size_t k=0;k<i;k++)if(nadj(h[k],ps[i],M))nb.push_back(k);
  for(U m=0;m<(1u<<nb.size());m++){H g=h;P p=ps[i];p.out=0;for(size_t t=0;t<nb.size();t++)if(m>>t&1)p.out|=g[nb[t]].s;else g[nb[t]].out|=p.s;g.push_back(p);if(acyc(g))orient(ps,i+1,g,M,out);}}
void decomp(U S,vector<P>&ps,vector<H>&out){if(!S){H h;orient(ps,0,h,1,out);return;}U l=S&-S;
  for(U p:pairs_)if((p&l)&&!(p&~S)){ps.push_back({p,0,1,0});decomp(S&~p,ps,out);ps.pop_back();}
  for(auto&x:Dl)if((x.first&l)&&!(x.first&~S))for(int j=1;j<=x.second;j++){ps.push_back({x.first,j,3,0});decomp(S&~x.first,ps,out);ps.pop_back();}}
unordered_map<U,vector<H>> cM,cD;
vector<H>&connM(U S){auto it=cM.find(S);if(it!=cM.end())return it->second;auto&v=cM[S];vector<P> ps;decomp(S,ps,v);return v;}
vector<H>&connD(U S){auto it=cD.find(S);if(it!=cD.end())return it->second;auto&v=cD[S];vector<P> ps;for(int i=0;i<n;i++)if(S>>i&1)ps.push_back({1u<<i,0,1,0});H h;orient(ps,0,h,0,v);return v;}
// independent coefficients in the square-zero ring by Newton recursions
typedef vector<ll> R;R mul(const R&a,const R&b){R c(a.size(),0);for(U s=0;s<a.size();s++){ll v=0;for(U t=s;;t=(t-1)&s){if(a[t]&&b[s^t])v+=a[t]*b[s^t];if(!t)break;}c[s]=v;}return c;}
R comb(vector<pair<ll,R>> v){R c(1u<<n,0);for(auto&x:v)for(size_t i=0;i<c.size();i++)c[i]+=x.first*x.second[i];return c;}
R S0,S1,S2,S3; vector<R> pr,pq;
void rings(){size_t Z=1u<<n;S0=S1=S2=S3=R(Z,0);S0[0]=1;for(int i=0;i<n;i++)S1[1u<<i]=1;for(U p:pairs_)S2[p]=1;for(U t:triples_)S3[t]=1;
 auto newton=[&](R a,R b,R c,int K){vector<R> p(K+1);p[0]=comb({{3,S0}});for(int k=1;k<=K;k++){if(k==1)p[k]=a;else if(k==2)p[k]=comb({{1,mul(a,p[1])},{-2,b}});else p[k]=comb({{1,mul(a,p[k-1])},{-1,mul(b,p[k-2])},{1,mul(c,p[k-3])}});}return p;};
 pr=newton(S1,S2,S3,n);pq=newton(S2,mul(S1,S3),mul(S3,S3),n/2);}
ll at(const R&a,const R&b){U A=(1u<<n)-1;ll v=0;for(U t=0;t<=A;t++)v+=a[t]*b[A^t];return v;}
bool control=0; ll maxStarts=0; mt19937_64 rng(1);
struct Stat{ll graphs=0,cases=0,starts=0,paths=0,targetsHit=0,targetsAll=0,ls[5]={0},kk[5]={0},pk[5][5]={{0}},badU3=0,peelBase=0;double maxin=0,minout=1e9;double minls[5]={9e9,9e9,9e9,9e9,9e9};}st;
struct Run{int b,d,m;ll SIX;unordered_map<string,ll> in;ll outw;int om;double maxin=0,minout=1e9;
 vector<U> T; 
 void dfs(const St&s,int i,ll wt){ if(i==m){st.paths++;int w=0;if(nsinks(s.M,&w)!=1||nsinks(s.D)!=1||deg(s.M)!=b||deg(s.D)!=d||(supp(s.M)|supp(s.D))!=(1u<<n)-1||w!=om)FAIL("end not a target/weight");
    outw+=wt;in[key(s)]+=wt;return;}
  auto pl=peel(s);int p=pl.size();U Tr=T[i];ll sum=0;
  if(p>3)FAIL("p>3"); if(i>0&&p==0)FAIL("no peelable");
  for(U t=Tr;t;t&=t-1){U ub=t&-t,e=Tr&~ub;int u=__builtin_ctz(ub);
   bool vD=s.D.empty(),vM=s.M.empty();for(auto&x:s.D)if(Gadj(u,__builtin_ctz(x.s)))vD=1;P ep{e,0,1,0},up{ub,0,1,0};for(auto&x:s.M)if(nadj(ep,x,1))vM=1;
   if(!vD||!vM)continue;
   St q{put(s.M,ep,1),put(s.D,up,0)};
   if(!consistent(q.M,1)||!consistent(q.D,0))FAIL("not heap");
   if(nsinks(q.M)!=1||nsinks(q.D)!=1)FAIL("not good");
   int surv=0;for(auto&x:pl)if(commPairs(x.first,e)&&Bd(__builtin_ctz(x.second),u))surv++;
   auto ql=peel(q);int k=ql.size();if(k!=1+surv)FAIL("P4: k mismatch");if(k<1||k>3)FAIL("k range");
   bool has=0;for(auto&x:ql)if(x.first==e&&x.second==ub)has=1;if(!has)FAIL("new pair not peelable");
   if(!(removeP(q.M,e)==s.M&&removeP(q.D,ub)==s.D))FAIL("H3");
   st.kk[k]++;st.pk[p][k]++;sum+=6/k;
   if(control)k=1;
   dfs(q,i+1,wt/k);}
  st.ls[p]++;st.minls[p]=min(st.minls[p],sum/6.0);
  if(sum<((s.M.empty()&&s.D.empty())?18:6))FAIL("LOCAL SUM p=%d sum=%lld/6",p,sum);}
 void go(int b_,int d_,bool full){b=b_;d=d_;m=min(b,d);SIX=1;for(int i=0;i<m;i++)SIX*=6;U all=(1u<<n)-1;ll c=b==d?3:1,Ksum=0;
  if((ll)maxStarts==0||1){}
  vector<vector<U>> lists;vector<U> curT;function<void(U)> rec=[&](U rest){if((int)curT.size()==m){lists.push_back(curT);return;}for(U t:triples_)if(!(t&~rest)){curT.push_back(t);rec(rest&~t);curT.pop_back();}};rec(all);
  bool sampled=maxStarts&&(ll)lists.size()>maxStarts;if(sampled){shuffle(lists.begin(),lists.end(),rng);/* full orbit under permutation not needed: subset only lowers in-weight */}
  ll done=0;
  for(auto&L:lists){if(sampled&&done>=maxStarts)break;U rest=all;for(U t:L)rest&=~t;vector<St> bases;if(b>d)for(auto&h:connM(rest))bases.push_back({h,{}});else if(b<d)for(auto&h:connD(rest))bases.push_back({{},h});else bases.push_back({{},{}});
   if(maxStarts&&bases.size()>40){sampled=1;shuffle(bases.begin(),bases.end(),rng);bases.resize(40);}
   for(auto&s:bases){done++;om=1;if(b>d)nsinks(s.M,&om);Ksum+=om;T=L;outw=0;dfs(s,0,SIX);st.starts++;double r=(double)outw/(SIX*c);minout=min(minout,r);if(outw<SIX*c)FAIL("OUT %lld/%lld",outw,SIX*c);}}
  Ksum*=c;for(auto&x:in){maxin=max(maxin,(double)x.second/SIX);if(x.second>SIX)FAIL("IN %lld/%lld b=%d d=%d",x.second,SIX,b,d);}
  st.targetsHit+=in.size();st.cases++;st.maxin=max(st.maxin,maxin);st.minout=min(st.minout,minout);
  ll E=-1,K=-1;if(full||n<=12){rings();E=at(pq[b],pr[d]);R p3=S0;for(int i=0;i<m;i++)p3=mul(p3,S3);K=b>d?at(p3,pq[b-d]):b<d?at(p3,pr[d-b]):3*p3[all];
   if(!sampled&&K!=Ksum)FAIL("K %lld vs starts %lld",K,Ksum);if(E<K)FAIL("E<K");}
  if(full){ll Es=0;size_t hit=0;U A=all;for(U s=0;s<=A;s++)if(__builtin_popcount(s)==2*b){auto&m1=connM(s);if(m1.empty())continue;auto&d1=connD(A&~s);for(auto&x:m1)for(auto&y:d1){int w=0;nsinks(x,&w);Es+=w;st.targetsAll++;if(in.count(key({x,y})))hit++;}}
   if(Es!=E)FAIL("E %lld vs targets %lld",E,Es);if(hit!=in.size())FAIL("path end not in enumerated targets");}
  if(getenv("COEF"))printf("C %s %d %d %lld\n",cur.c_str(),b,d,E-K);
 }};
bool parse(const string&l){n=l[0]-63;memset(N_,0,sizeof N_);int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((l[1+k/6]-63)>>(5-k%6)&1){N_[i]|=1u<<j;N_[j]|=1u<<i;}return 1;}
#ifndef NOMAIN
int main(int c,char**v){ // args: full(0/1) maxStarts control minm
 bool full=atoi(v[1]);maxStarts=atoll(v[2]);control=atoi(v[3]);int minm=c>4?atoi(v[4]):1;string l;
 while(getline(cin,l)){if(l.empty())continue;cur=l;parse(l);if(!inClass())continue;st.graphs++;setup();cM.clear();cD.clear();
  for(int b=1;2*b<n;b++){int d=n-2*b;if(min(b,d)<minm)continue;Run r;r.go(b,d,full);}}
 printf("graphs %lld cases(b,d) %lld starts %lld paths %lld targetsHit %lld targetsAll %lld fails %lld\n",st.graphs,st.cases,st.starts,st.paths,st.targetsHit,st.targetsAll,nfail);
 for(int p=0;p<4;p++)printf(" p=%d: localsum tests %lld min %.4f | valid choices by k: %lld %lld %lld\n",p,st.ls[p],st.minls[p],st.pk[p][1],st.pk[p][2],st.pk[p][3]);
 printf(" choices with k=1,2,3: %lld %lld %lld; min out/c %.4f max in %.4f\n",st.kk[1],st.kk[2],st.kk[3],st.minout,st.maxin);}
#endif
