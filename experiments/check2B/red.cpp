// reduction lemma (e) and full recursion of Theorem B, exact integers. usage: red N maxTotal nvec seed  (bases famNa4.g6 that are not PCA)
#include "xg.h"
unordered_set<K,KH> P_;bool pca(const G&g){return P_.count(keyof(canonG(g)));}
G blow(const G&g,const vector<int>&mu){vector<int>o;for(int v=0;v<g.n;v++)for(int i=0;i<mu[v];i++)o.push_back(v);G r;r.n=o.size();for(int i=0;i<r.n;i++)for(int j=0;j<r.n;j++)if(i!=j&&(o[i]==o[j]||g.e(o[i],o[j])))r.a[i]|=1u<<j;return r;}
struct Cr{u32 A,B;int a1,a2,b1,b2;};
vector<Cr> crossings(const G&g){vector<Cr>o;for(u32 A:cliques(g,g.all()))if(PC(A)>=2)for(u32 B:cliques(g,g.all()&~A))if(PC(B)>=2){bool h=true;FOR(u,g.all()&~(A|B))if(mixed(g,u,A)||mixed(g,u,B)){h=false;break;}if(!h)continue;
 FOR(a1,A)FOR(a2,A&~(1u<<a1))FOR(b1,B&g.a[a1]&~g.a[a2])FOR(b2,B&g.a[a2]&~g.a[a1])o.push_back({A,B,(int)a1,(int)a2,(int)b1,(int)b2});}return o;}
map<string,pair<u64,u64>>T;map<string,string>W;void rep(string k,bool ok,const string&w=""){auto&x=T[k];x.first++;if(!ok&&!x.second++)W[k]=w;}
mt19937 rng;int maxdepth=0;u64 leaves=0,nodes=0;map<pair<K,vector<int>>,X> memo;
string desc(const G&g,const vector<int>&mu){string s=to6(g)+" mu=";for(int x:mu)s+=to_string(x)+",";return s;}
// one reduction step: returns H and list (count, nu)
struct StepR{G H;vector<pair<u64,vector<int>>>t;I F;};
StepR reduce(const G&g,const vector<int>&mu,Cr c,bool check){int p=0,q=0;FOR(a,c.A)p+=mu[a];FOR(b,c.B)q+=mu[b];rep(p<q?"case p<q":p==q?"case p=q":"case p>q",true);if(p>q){swap(c.A,c.B);swap(c.a1,c.b1);swap(c.a2,c.b2);swap(p,q);}
 u32 U=g.all()&~(c.A|c.B),S=U|1u<<c.a1|1u<<c.a2|1u<<c.b1;StepR r;r.H=induced(g,S);auto id=[&](int v){return PC(S&((1u<<v)-1));};
 // blown-up pair in J
 vector<int>o;for(int v=0;v<g.n;v++)for(int i=0;i<mu[v];i++)o.push_back(v);G J=blow(g,mu);u32 At=0,Bt=0;for(size_t i=0;i<o.size();i++){if(c.A>>o[i]&1)At|=1u<<i;if(c.B>>o[i]&1)Bt|=1u<<i;}
 bool hp=isclique(J,At)&&isclique(J,Bt)&&PC(At)==p&&PC(Bt)==q;FOR(u,J.all()&~(At|Bt))if(mixed(J,u,At)||mixed(J,u,Bt))hp=false;rep("(e) S6 blown-up pair homogeneous cliques",hp,desc(g,mu));
 vector<u64>cnt;hits(J,vec(At),vec(Bt),cnt);r.F=1;for(int i=0;i<p;i++)r.F*=q-i;I tot=0;for(u64 x:cnt)tot+=x;rep("(e) weights sum 1",tot==r.F);
 auto Av=vec(At);X sum;for(int k=0;k<=p;k++){vector<int>nu(r.H.n,0);FOR(u,U)nu[id(u)]=mu[u];nu[id(c.a1)]=p-k;nu[id(c.a2)]=k;nu[id(c.b1)]=q;int s1=0,s2=0;for(int x:nu)s1+=x;for(int x:mu)s2+=x;rep("Remark: total multiplicity preserved",s1==s2);
  if(check){u32 Kk=0;for(int i=0;i<k;i++)Kk|=1u<<Av[i];G Jk=Gsplit(J,At,Bt,Kk),HB=blow(r.H,nu);rep("(e) S7 J_k isomorphic to G'^(nu_k)",keyof(canonG(Jk))==keyof(canonG(HB)),desc(g,mu));if(cnt[k])for(auto&z:XG(HB))sum[z.first]+=z.second*(I)cnt[k];}
  if(cnt[k])r.t.push_back({cnt[k],nu});}
 if(check){X x=XG(J);for(auto&z:x)z.second*=r.F;rep("(e) X_{G^mu} = sum w_k X_{G'^nu_k}",x==sum,desc(g,mu));}
 return r;}
X rec(const G&g,const vector<int>&mu,int d){maxdepth=max(maxdepth,d);nodes++;if(pca(g)){leaves++;G b=blow(g,mu);if(b.n<=11)rep("blow-up of PCA base is PCA (membership)",pca(b),desc(g,mu));return XG(b);}
 rep("non-PCA node in class C",clawfree(g)&&netfree(g)&&connected(g)&&alphaof(g)>=4,to6(g));auto cs=crossings(g);rep("non-PCA node has crossing pair",!cs.empty(),to6(g));if(cs.empty())abort();
 StepR r=reduce(g,mu,cs[rng()%cs.size()],false);rep("child smaller, in class C",r.H.n<g.n&&clawfree(r.H)&&netfree(r.H)&&connected(r.H)&&alphaof(r.H)>=4,to6(g));
 X s;for(auto&t:r.t)for(auto&z:rec(r.H,t.second,d+1))s[z.first]+=z.second*(I)t.first;bool dv=true;for(auto&z:s){if(z.second%r.F)dv=false;z.second/=r.F;}rep("recursion: weighted sum divisible",dv,desc(g,mu));return s;}
int main(int c,char**v){int N=atoi(v[1]),M=atoi(v[2]),nv=atoi(v[3]);rng.seed(atoi(v[4]));for(int n=0;n<=11;n++){ifstream f("pca_"+to_string(n)+".g6");string s;while(f>>s)P_.insert(keyof(parse6(s)));}
 ifstream f("fam"+to_string(N)+"a4.g6");string s;u64 bases=0;while(f>>s){G g=parse6(s);if(pca(g))continue;bases++;auto cs=crossings(g);
  for(int t=0;t<nv;t++){vector<int>mu(N,1);if(t){int tot;do{tot=0;for(int&x:mu){int r=rng()%10;x=r<3?0:r<7?1:r<9?2:3;}
     // force unequal sides / zero sides regularly
     auto&cr=cs[rng()%cs.size()];if(t%4==1)FOR(a,cr.A)mu[a]=1+rng()%2;if(t%4==2)FOR(b,cr.B)mu[b]=0;if(t%4==3){FOR(a,cr.A)mu[a]=2;FOR(b,cr.B)mu[b]=rng()%2;}
     for(int x:mu)tot+=x;}while(tot>M);}
   // direct step test for one random crossing (all crossings for mu=1 and N<=9)
   if(t==0&&N<=9){for(auto&cr:cs)reduce(g,mu,cr,true);}else reduce(g,mu,cs[rng()%cs.size()],true);
   X x=rec(g,mu,0);rep("Theorem B recursion total = X_{G^mu}",x==XG(blow(g,mu)),desc(g,mu));}}
 printf("N=%d non-PCA bases=%lu leaves=%lu nodes=%lu maxdepth=%d\n",N,bases,leaves,nodes,maxdepth);for(auto&x:T)printf("  %-55s tested %lu fail %lu %s\n",x.first.c_str(),x.second.first,x.second.second,W[x.first].c_str());}
