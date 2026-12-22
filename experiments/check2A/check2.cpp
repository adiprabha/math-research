// usage: check MODE < graphs.g6 ; MODE bits: 1=static lemmas 2=heap props for all S 4=insertion 8=P1-P3 on ALL states with support V
//        16 = P4 on ALL states with support V\T   32 = EK target enumeration
#include "core.h"
#include <unistd.h>
typedef vector<ll> R; int N; u32 FULL;
static R mul(const R&f,const R&g){R h(1u<<N,0);for(u32 S=0;S<=FULL;S++)for(u32 A=S;;A=(A-1)&S){if(f[A])h[S]+=f[A]*g[S&~A];if(!A)break;}return h;}
static R add(const R&f,const R&g,ll c){R h=f;for(u32 S=0;S<=FULL;S++)h[S]+=c*g[S];return h;}
// ---- Lambda_3: straighten a symmetric polynomial in r1,r2,r3 into epsilon monomials (Lemma roots Step 2)
typedef map<array<int,3>,ll> Pol;
static Pol pmul(const Pol&a,const Pol&b){Pol c;for(auto&x:a)for(auto&y:b){auto&z=c[{x.first[0]+y.first[0],x.first[1]+y.first[1],x.first[2]+y.first[2]}];z+=x.second*y.second;}
  for(auto it=c.begin();it!=c.end();)it=it->second?next(it):c.erase(it);return c;}
static Pol ppow(Pol a,int k){Pol r;r[{0,0,0}]=1;while(k--)r=pmul(r,a);return r;}
static const Pol E1={{{1,0,0},1},{{0,1,0},1},{{0,0,1},1}},E2={{{1,1,0},1},{{1,0,1},1},{{0,1,1},1}},E3={{{1,1,1},1}};
static Pol toEps(Pol f){Pol o;while(!f.empty()){auto it=prev(f.end());auto[e,c]=*it;if(!(e[0]>=e[1]&&e[1]>=e[2])){puts("INTERNAL not symmetric");exit(1);}
  array<int,3>k={e[0]-e[1],e[1]-e[2],e[2]};o[k]+=c;Pol t=pmul(pmul(ppow(E1,k[0]),ppow(E2,k[1])),ppow(E3,k[2]));for(auto&x:t){f[x.first]-=c*x.second;if(!f[x.first])f.erase(x.first);}}return o;}
static Pol mlam(P l){while(l.size()<3)l.push_back(0);sort(l.begin(),l.end());Pol r;do r[{l[0],l[1],l[2]}]=1;while(next_permutation(l.begin(),l.end()));return r;}
static Pol pd(int d){Pol r;r[{d,0,0}]+=1;r[{0,d,0}]+=1;r[{0,0,d}]+=1;return r;}
static Pol pbq(int b){Pol r;r[{0,b,b}]+=1;r[{b,0,b}]+=1;r[{b,b,0}]+=1;return r;}
static Pol KK(int b,int d){Pol r;r[{d,b,b}]+=1;r[{b,d,b}]+=1;r[{b,b,d}]+=1;return r;}
static map<Pol,Pol> epsCache; R s[5]; vector<R> pw[4];
static R phi(const Pol&f){auto it=epsCache.find(f);if(it==epsCache.end())it=epsCache.emplace(f,toEps(f)).first;R h(1u<<N,0);
  for(auto&kv:it->second){auto k=kv.first;for(int i=1;i<=3;i++)while((int)pw[i].size()<=k[i-1])pw[i].push_back(mul(pw[i].back(),s[i]));
    h=add(h,mul(mul(pw[1][k[0]],pw[2][k[1]]),pw[3][k[2]]),kv.second);}return h;}
// ---- results
struct Res{ll app=0,bad=0,inst=0;string wit;};
map<string,array<Res,8>> RS; map<string,array<ll,8>> CNTR; int key; string cur; set<string> badhere,apphere;
static void T_(const string&id,bool ok,const string&det=""){auto&r=RS[id][key];r.inst++;apphere.insert(id);if(!ok&&badhere.insert(id).second){r.bad++;if(r.wit.empty())r.wit=cur+" "+det;}}
static void cnt(const string&id,ll k){CNTR[id][key]+=k;}
static string ms(u32 S){string r="{";for(;S;S&=S-1)r+=to_string(CT(S))+",";if(r.size()>1)r.pop_back();return r+"}";}
// ---- heaps
struct Heap{int n;uint16_t id[10],out[10];bool operator<(const Heap&o)const{return memcmp(this,&o,sizeof(Heap))<0;}bool operator==(const Heap&o)const{return !memcmp(this,&o,sizeof(Heap));}};
static Heap EMPTY(){Heap h;memset(&h,0,sizeof h);return h;}
static unsigned srcIdx(const Heap&h){u32 in=0;for(int i=0;i<h.n;i++)in|=h.out[i];return ((1u<<h.n)-1)&~in;}
static unsigned snkIdx(const Heap&h){u32 r=0;for(int i=0;i<h.n;i++)if(!h.out[i])r|=1u<<i;return r;}
static bool conn(const Heap&h){return PC(snkIdx(h))==1;}
struct Sys{vector<u32> supp;vector<int> w;vector<vector<char>> adj;}; // adj = edge of N
static u32 hs(const Sys&S,const Heap&h){u32 r=0;for(int i=0;i<h.n;i++)r|=S.supp[h.id[i]];return r;}
static int deg(const Sys&S,const Heap&h){int r=0;for(int i=0;i<h.n;i++)r+=S.w[h.id[i]];return r;}
static Heap put(const Sys&S,const Heap&h,int g){Heap r=EMPTY();r.n=h.n+1;int p=0;while(p<h.n&&h.id[p]<g)p++;u32 lo=(1u<<p)-1;
  for(int i=0;i<h.n;i++){int j=i+(i>=p);r.id[j]=h.id[i];r.out[j]=(h.out[i]&lo)|((h.out[i]&~lo)<<1);}
  r.id[p]=g;for(int j=0;j<r.n;j++)if(j!=p&&S.adj[g][r.id[j]])r.out[p]|=1u<<j;return r;}
static Heap rem(const Heap&h,int p){Heap r=EMPTY();r.n=h.n-1;u32 lo=(1u<<p)-1;for(int i=0;i<h.n;i++)if(i!=p){int j=i-(i>p);r.id[j]=h.id[i];r.out[j]=(h.out[i]&lo)|((h.out[i]>>(p+1))<<p);}return r;}
Sys MS,DS;int nP;vector<int> pidOf; // pair id by mask
vector<u32> trip,prs;
static void literalHeaps(const Sys&S,u32 mask,vector<Heap>&o){ // all sets A of disjoint pieces with union mask, all acyclic orientations (brute force over 2^edges)
  vector<int> cur;function<void(u32)> go=[&](u32 r){if(!r){vector<int>A=cur;sort(A.begin(),A.end());int k=A.size();vector<pair<int,int>>e;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(S.adj[A[i]][A[j]])e.push_back({i,j});
      for(u32 x=0;x<(1u<<e.size());x++){Heap h=EMPTY();h.n=k;for(int i=0;i<k;i++)h.id[i]=A[i];for(size_t q=0;q<e.size();q++){auto[i,j]=e[q];if(x>>q&1)h.out[i]|=1<<j;else h.out[j]|=1<<i;}
        u32 left=(1u<<k)-1;bool ch=true;while(left&&ch){ch=false;for(int i=0;i<k;i++)if((left>>i&1)&&!(h.out[i]&left)){left&=~(1u<<i);ch=true;}}if(!left)o.push_back(h);}return;}
    int v=CT(r);for(size_t g=0;g<S.supp.size();g++)if((S.supp[g]>>v&1)&&!(S.supp[g]&~r)){cur.push_back(g);go(r&~S.supp[g]);cur.pop_back();}};go(mask);}
unordered_map<u32,vector<Heap>> cM[2],cD[2];
static const vector<Heap>& Mh(u32 m,bool c){auto it=cM[c].find(m);if(it!=cM[c].end())return it->second;vector<Heap>o;literalHeaps(MS,m,o);if(c){vector<Heap>q;for(auto&h:o)if(h.n&&conn(h))q.push_back(h);o.swap(q);}return cM[c][m]=move(o);}
static const vector<Heap>& Dh(u32 m,bool c){auto it=cD[c].find(m);if(it!=cD[c].end())return it->second;vector<Heap>o;
  if(PC(m)<=1){if(m||!c)literalHeaps(DS,m,o);}
  else{for(u32 t=m;t;t&=t-1){int v=CT(t);for(auto&h:Dh(m&~(1u<<v),c)){Heap x=put(DS,h,v);if(!c||conn(x))o.push_back(x);}}sort(o.begin(),o.end());o.erase(unique(o.begin(),o.end()),o.end());
    if(PC(m)<=5){vector<Heap>q,z;literalHeaps(DS,m,q);for(auto&h:q)if(!c||conn(h))z.push_back(h);sort(z.begin(),z.end());if(!(z==o)){puts("INTERNAL D-heap enumeration mismatch");exit(1);}}}
  return cD[c][m]=move(o);}
Graph G;
static bool isT(u32 S){return PC(S)==3&&stab(G,S);} static bool isP(u32 S){return PC(S)==2&&stab(G,S);}
static bool commute(u32 e,u32 f){u32 A=e|f;for(u32 t=A;t;t&=t-1)if(isT(A&~(t&-t)))return true;return false;}
static bool over(int x,u32 f){return (G.b[x]&f)==f;}
static vector<pair<int,int>> peel(const Heap&M,const Heap&D){vector<pair<int,int>>r;u32 a=srcIdx(M),b=srcIdx(D);for(u32 i=a;i;i&=i-1){int e=M.id[CT(i)];if(e>=nP)continue;for(u32 j=b;j;j&=j-1){int v=D.id[CT(j)];if(isT(MS.supp[e]|1u<<v))r.push_back({e,v});}}sort(r.begin(),r.end());return r;}
static void P123(const Heap&M,const Heap&D){auto p=peel(M,D);bool p1=true,p2=true,p3=p.size()<=3;
  for(size_t i=0;i<p.size();i++)for(size_t j=i+1;j<p.size();j++){if(p[i].second==p[j].second)p1=false;if(p[i].first==p[j].first)p2=false;
    if(p[i].first==p[j].first||(MS.supp[p[i].first]&MS.supp[p[j].first])||MS.adj[p[i].first][p[j].first])p3=false;if(p[i].second==p[j].second||!(G.b[p[i].second]>>p[j].second&1))p3=false;}
  T_("lem:peel P1",p1);T_("lem:peel P2",p2);T_("lem:peel P3",p3);auto&m=CNTR["max #peelable"][key];m=max<ll>(m,p.size());cnt("states with p="+to_string(p.size()),1);}
struct Ch{bool valid;Heap M,D;int k;};
static Ch choice(const Heap&M,const Heap&D,u32 T,int u,bool checks){Ch c;u32 e=T&~(1u<<u);int pe=pidOf[e];c.M=put(MS,M,pe);c.D=put(DS,D,u);
  bool vd=D.n==0,vm=M.n==0;for(int i=0;i<D.n;i++)if(G.a[u]>>D.id[i]&1)vd=true;for(int i=0;i<M.n;i++)if(MS.adj[pe][M.id[i]])vm=true;c.valid=vd&&vm;
  auto o=peel(M,D),nw=peel(c.M,c.D);int sv=0;for(auto&x:o)sv+=binary_search(nw.begin(),nw.end(),x);c.k=1+sv;
  if(checks){vector<pair<int,int>>ex;ex.push_back({pe,u});for(auto&x:o)if(!MS.adj[x.first][pe]&&(G.b[u]>>x.second&1))ex.push_back(x);sort(ex.begin(),ex.end());
    T_("lem:peel P4",ex==nw,"T="+ms(T)+" u="+to_string(u));T_("def:cover k(u)=#peelable of new state",c.k==(int)nw.size());
    // H1-H3
    int p=0;while(c.M.id[p]!=pe)p++;int q=0;while(c.D.id[q]!=u)q++;
    T_("H1",(srcIdx(c.M)>>p&1)&&(srcIdx(c.D)>>q&1));
    {bool ok=true;for(int i=0;i<M.n;i++){int j=i+(i>=p);if(bool(srcIdx(c.M)>>j&1)!=((srcIdx(M)>>i&1)&&!MS.adj[pe][M.id[i]]))ok=false;}for(int i=0;i<D.n;i++){int j=i+(i>=q);if(bool(srcIdx(c.D)>>j&1)!=((srcIdx(D)>>i&1)&&!DS.adj[u][D.id[i]]))ok=false;}T_("H1",ok);}
    {bool ok=true;bool all=true;for(int i=0;i<M.n;i++){int j=i+(i>=p);if((snkIdx(c.M)>>j&1)!=(snkIdx(M)>>i&1))ok=false;if(MS.adj[pe][M.id[i]])all=false;}if(bool(snkIdx(c.M)>>p&1)!=all)ok=false;T_("H2",ok);}
    T_("H3",rem(c.M,p)==M&&rem(c.D,q)==D);}
  return c;}
const ll L=27720;
static int sinkW(const Heap&M){return MS.w[M.id[CT(snkIdx(M))]];}
static void insertion(int b,int d,const R&pb,const R&pdr,bool enumTargets){
  int m=min(b,d),c=b==d?3:1;string tag=" (b,d)=("+to_string(b)+","+to_string(d)+")";LL den=1;for(int i=0;i<m;i++)den*=L;
  ll EKe=0;R E=mul(pb,pdr);R K=phi(KK(b,d));EKe=E[FULL];ll KKv=K[FULL];
  ll tg=0,tgw=0;if(enumTargets){for(u32 S=0;S<=FULL;S++)if(PC(S)==2*b){auto&A=Mh(S,true);if(A.empty())continue;auto&B=Dh(FULL&~S,true);ll w=0;for(auto&h:A){if(deg(MS,h)!=b){puts("INTERNAL deg");exit(1);}w+=sinkW(h);}tg+=(ll)A.size()*B.size();tgw+=w*(ll)B.size();}
    T_("lem:EK E",tgw==EKe,tag+" targets "+to_string(tgw)+" E "+to_string(EKe));cnt("targets",tg);}
  struct St{Heap M,D;bool operator<(const St&o)const{return M==o.M?D<o.D:M<o.M;}};
  map<St,pair<LL,set<vector<int>>>> tgt; ll starts=0,sw=0,paths=0;LL Phi=0;
  vector<u32> Ts;
  auto runStart=[&](const Heap&M0,const Heap&D0,int om){starts++;sw+=om;LL tot=0;vector<int> us;vector<int> ks;
    function<void(int,const Heap&,const Heap&,LL)> go=[&](int i,const Heap&M,const Heap&D,LL wt){
      if(i==m){paths++;tot+=wt;Phi+=wt*om;bool ok=M.n&&D.n&&conn(M)&&conn(D)&&hs(MS,M)==(FULL&~hs(DS,D))&&deg(MS,M)==b&&deg(DS,D)==d&&hs(DS,D)!=0&&(hs(MS,M)|hs(DS,D))==FULL;
        T_("lem:paths target",ok,tag);T_("lem:paths sink weight",ok&&sinkW(M)==om,tag);
        vector<int> rho;for(int j=m-1;j>=0;j--){rho.push_back(pidOf[Ts[j]&~(1u<<us[j])]);rho.push_back(us[j]);}
        auto&x=tgt[{M,D}];x.first+=wt;bool fresh=x.second.insert(rho).second;T_("lem:in injectivity",fresh,tag);
        // reverse simulation of the process, literally from tau
        Heap a=M,bb=D;LL pr=1;bool good=true;for(int j=0;j<m&&good;j++){auto pl=peel(a,bb);pair<int,int> t={rho[2*j],rho[2*j+1]};if(!binary_search(pl.begin(),pl.end(),t)){good=false;break;}
          if(L%(int)pl.size()){puts("INTERNAL L");exit(1);}pr*=L/(int)pl.size();int p=0;while(a.id[p]!=t.first)p++;a=rem(a,p);p=0;while(bb.id[p]!=t.second)p++;bb=rem(bb,p);}
        T_("lem:in Pr(rho)=wt and base recovered",good&&pr==wt&&a==M0&&bb==D0,tag);return;}
      for(u32 t=Ts[i];t;t&=t-1){int u=CT(t);Ch ch=choice(M,D,Ts[i],u,false);if(!ch.valid)continue;
        T_("lem:good/paths states good",ch.M.n&&ch.D.n&&conn(ch.M)&&conn(ch.D),tag);T_("lem:paths has peelable",!peel(ch.M,ch.D).empty(),tag);
        if(L%ch.k){puts("INTERNAL L2");exit(1);}cnt("path steps with k="+to_string(ch.k),1);us.push_back(u);go(i+1,ch.M,ch.D,wt*(L/ch.k));us.pop_back();}};
    go(0,M0,D0,1);T_("lem:out",tot>=den*c,tag);};
  function<void(int,u32)> lists=[&](int i,u32 rest){if(i==m){Heap e=EMPTY();if(b>d){for(auto h:Mh(rest,true)){if(deg(MS,h)!=b-d){puts("INTERNAL deg2");exit(1);}runStart(h,e,sinkW(h));}}else if(b<d){for(auto h:Dh(rest,true))runStart(e,h,1);}else runStart(e,e,1);return;}
    for(u32 T:trip)if(!(T&~rest)){Ts.push_back(T);lists(i+1,rest&~T);Ts.pop_back();}};
  lists(0,FULL);
  T_("lem:EK K",c*sw==KKv,tag+" starts "+to_string(c*sw)+" K "+to_string(KKv));cnt("starts",starts);cnt("paths",paths);cnt("targets hit",tgt.size());
  for(auto&kv:tgt)T_("lem:in weight<=1",kv.second.first<=den,tag);
  T_("thm:EK E>=K",EKe>=KKv,tag+" E "+to_string(EKe)+" K "+to_string(KKv));T_("thm:EK Phi>=K",Phi>=den*KKv,tag);T_("thm:EK Phi<=E",Phi<=den*EKe,tag);
}
// sampled insertion check for large n, b<d or b=d with small base: random starts (full outgoing sum), then for each reached target the full incoming sum by exhaustive reverse search
static mt19937 rng(12345);
static void sampled(int b,int d,int nst){int m=min(b,d),c=b==d?3:1;LL den=1;for(int i=0;i<m;i++)den*=L;
  for(int it=0,tries=0;it<nst&&tries<nst*50;tries++){vector<u32> Ts;u32 rest=FULL;bool ok=true;for(int i=0;i<m&&ok;i++){vector<u32>c2;for(u32 T:trip)if(!(T&~rest))c2.push_back(T);if(c2.empty()){ok=false;break;}Ts.push_back(c2[rng()%c2.size()]);rest&=~Ts.back();}
    if(!ok)continue;Heap M0=EMPTY(),D0=EMPTY();if(b>d){auto&v=Mh(rest,true);if(v.empty())continue;M0=v[rng()%v.size()];}else if(d>b){auto&v=Dh(rest,true);if(v.empty())continue;D0=v[rng()%v.size()];}
    it++;cnt("sampled starts",1);LL tot=0;set<pair<Heap,Heap>> ends;
    function<void(int,const Heap&,const Heap&,LL)> go=[&](int i,const Heap&M,const Heap&D,LL wt){if(i==m){tot+=wt;ends.insert({M,D});T_("sampled lem:paths target",conn(M)&&conn(D)&&deg(MS,M)==b&&deg(DS,D)==d&&(hs(MS,M)|hs(DS,D))==FULL);return;}
      for(u32 t=Ts[i];t;t&=t-1){Ch ch=choice(M,D,Ts[i],CT(t),true);if(!ch.valid)continue;cnt("sampled steps k="+to_string(ch.k),1);go(i+1,ch.M,ch.D,wt*(L/ch.k));}};
    go(0,M0,D0,1);T_("sampled lem:out",tot>=den*c);
    int q=0;for(auto&e:ends){if(q++>=3)break;LL in=0;ll np=0; // all paths into this target: reverse search over every (source pair, source vertex) forming a triple, replayed forward literally
      vector<pair<u32,int>> seq;function<void(const Heap&,const Heap&)> back=[&](const Heap&M,const Heap&D){if((int)seq.size()==m){bool good=b>d?(D.n==0&&M.n&&conn(M)):b<d?(M.n==0&&D.n&&conn(D)):(!M.n&&!D.n);if(!good)return;
          Heap a=M,x=D;LL w=1;for(int j=m-1;j>=0;j--){Ch ch=choice(a,x,seq[j].first,seq[j].second,false);if(!ch.valid)return;w*=L/ch.k;a=ch.M;x=ch.D;}
          if(!(a==e.first&&x==e.second)){puts("INTERNAL replay");exit(1);}in+=w;np++;return;}
        for(auto&p:peel(M,D)){int i=0,j=0;while(M.id[i]!=p.first)i++;while(D.id[j]!=p.second)j++;seq.push_back({MS.supp[p.first]|1u<<p.second,p.second});back(rem(M,i),rem(D,j));seq.pop_back();}};
      back(e.first,e.second);T_("sampled lem:in weight<=1",in<=den);cnt("sampled targets",1);cnt("sampled incoming paths",np);if(in==den)cnt("sampled targets with in=1",1);}
  }}
int main(int argc,char**argv){int mode=atoi(argv[1]);string line;ll ng=0;
while(cin>>line){G=parse(line);cur=line;N=G.n;FULL=(1u<<N)-1;ng++;int al=alpha(G);bool cl=hasClaw(G),ne=hasNet(G);key=cl+2*ne+4*(al>3);badhere.clear();apphere.clear();cnt("graphs",1);
  if(getenv("PROG")&&ng%200==0)fprintf(stderr,"%lld\n",ng);
  trip.clear();prs.clear();for(u32 S=0;S<=FULL;S++){if(isT(S))trip.push_back(S);if(isP(S))prs.push_back(S);}
  for(auto&x:s)x.assign(1u<<N,0);for(u32 S=0;S<=FULL;S++)if(PC(S)<=3&&stab(G,S))s[PC(S)][S]=1;for(int i=1;i<=3;i++){pw[i].clear();pw[i].push_back(s[0]);}
  map<P,ll> cdir; if(!getenv("NODIRECT"))cdir=directE(G,FULL); // direct
  {bool ok=true;string w;for(auto&kv:cdir)if(kv.second<0){ok=false;w="";for(int x:kv.first)w+=to_string(x)+" ";w+="-> "+to_string(kv.second);}T_("thm:A e-positive",ok,w);}
  nP=prs.size();
  // i_k, Delta
  vector<R> ik(6,R(1u<<N,0));{vector<u32>c;function<void(int,u32)>go=[&](int st,u32 U){ik[c.size()][U]++;for(int i=st;i<nP;i++)if(!(prs[i]&U)){bool ok=true;for(u32 e:c)if(!commute(e,prs[i]))ok=false;if(ok){c.push_back(prs[i]);go(i+1,U|prs[i]);c.pop_back();}}};go(0,0);}
  R s33=mul(s[3],s[3]);R Dl=add(s33,ik[3],-1);bool dpos=true;for(ll x:Dl)if(x<0)dpos=false;
  if(mode&1){
    // translate
    for(u32 T:trip)for(int v=0;v<N;v++)if(!(T>>v&1)){int k=PC(G.b[v]&T);T_("lem:translate a",k<=2);T_("lem:translate b",k>=1);}
    {bool sun=false;for(u32 T:trip){int x[3],i=0;for(u32 t=T;t;t&=t-1)x[i++]=CT(t);u32 Y[3];for(int j=0;j<3;j++){Y[j]=0;for(int v=0;v<N;v++)if(!(T>>v&1)&&(G.b[v]&T)==(T&~(1u<<x[j])))Y[j]|=1u<<v;}
      for(u32 a=Y[0];a;a&=a-1)for(u32 b=Y[1]&G.a[CT(a)];b;b&=b-1)if(Y[2]&G.a[CT(a)]&G.a[CT(b)])sun=true;}T_("lem:translate c (no sun)",!sun);}
    T_("s_i=0 for i>=4",al<=3);
    for(auto&la:parts(N)){if(la.size()>3)T_("lem:coeff (>3 parts)",cdir[la]==0);else{ll x=phi(mlam(la))[FULL];T_("lem:coeff (<=3 parts)",x==cdir[la]);}
      if(la.size()==3){P mu;for(int x:la)if(x>1)mu.push_back(x-1);ll t=0;for(u32 T:trip)t+=directE(G,FULL&~T)[mu];T_("lem:threeparts",t==cdir[la]);}}
    if(N%2==0&&N)T_("lem:twoparts a",phi(pbq(N/2))[FULL]==cdir[P{N/2,N/2}]);
    for(int b=1;2*b<N;b++){int d=N-2*b;T_("lem:twoparts b",mul(phi(pbq(b)),phi(pd(d)))[FULL]-phi(KK(b,d))[FULL]==cdir[P{b+d,b}]);
      R k;if(b>d)k=mul(phi(ppow(E3,d)),phi(pbq(b-d)));else if(b<d)k=mul(phi(ppow(E3,b)),phi(pd(d-b)));else{k=phi(ppow(E3,b));for(auto&x:k)x*=3;}T_("lem:twoparts c (after phi)",k==phi(KK(b,d)));}
    // arrows
    for(u32 e:prs)for(u32 f:prs)if(!(e&f)){bool ef=false,fe=false;for(u32 t=e;t;t&=t-1)ef|=over(CT(t),f);for(u32 t=f;t;t&=t-1)fe|=over(CT(t),e);T_("lem:arrows a",commute(e,f)==(ef||fe));
      if(e<f&&commute(e,f)){for(int x=0;x<N;x++)if(!((e|f)>>x&1))T_("lem:arrows b",!(over(x,e)&&over(x,f)));
        for(u32 h:prs)if(!(h&(e|f))){int a=CT(h),b=31-__builtin_clz(h);if((over(a,e)||over(b,e))&&(over(a,f)||over(b,f)))T_("lem:arrows c",(over(a,e)&&over(b,f))||(over(b,e)&&over(a,f)));}}}
    T_("i0=1,i1=s2",ik[0]==s[0]&&ik[1]==s[2]);
    T_("lem:i2 i2=s1s3",ik[2]==mul(s[1],s[3]));T_("lem:i3 i3<=s3^2",dpos);{bool z=true;for(int k=4;k<=5;k++)for(ll x:ik[k])if(x)z=false;if(N>=8)T_("lem:i4 (n>=8)",z);}
    for(u32 A=0;A<=FULL;A++)if(PC(A)==6){if(ik[3][A])T_("lem:split",s33[A]>0,ms(A));
      for(u32 S:trip)if(!(S&~A)&&isT(A&~S)){u32 S2=A&~S;int a[3],b[3],i=0;for(u32 t=S;t;t&=t-1)a[i++]=CT(t);i=0;for(u32 t=S2;t;t&=t-1)b[i++]=CT(t);
        static const vector<vector<pair<int,int>>> TY={{{0,0},{1,1},{2,2}},{{0,0},{1,0},{1,1},{2,2}},{{0,0},{1,0},{2,1},{2,2}},{{0,0},{1,0},{1,1},{2,1},{2,2}},{{0,0},{1,0},{1,1},{2,1},{2,2},{0,2}}};
        static const int rs[5]={2,2,4,4,8},ri[5]={0,1,4,4,8};static const char*nm[5]={"3K2","P4+K2","P3+P3","P6","C6"};
        int found=-1,nf=0;for(int ty=0;ty<5;ty++){int p[3]={0,1,2};bool any=false;do{int q[3]={0,1,2};do{bool M[3][3]={};for(auto[x,y]:TY[ty])M[x][y]=1;bool ok=true;for(int x=0;x<3;x++)for(int y=0;y<3;y++)if(bool(G.b[a[p[x]]]>>b[q[y]]&1)!=M[x][y])ok=false;any|=ok;}while(next_permutation(q,q+3));}while(next_permutation(p,p+3));if(any){found=ty;nf++;}}
        T_("lem:types",nf==1,ms(S)+ms(S2));if(nf==1){cnt(string("type ")+nm[found],1);T_("lem:table s3^2 row",s33[A]==rs[found]);T_("lem:table i3 row",ik[3][A]==ri[found]);}}}
    // choose
    for(u32 T:trip)for(u32 f:prs)if(!(T&f)){bool any=false;u32 good=0;for(u32 t=T;t;t&=t-1)if(!commute(T&~(t&-t),f)){any=true;good|=t&-t;}T_("lem:choose i",any,ms(T)+ms(f));
      for(int x=0;x<N;x++)if(!((T|f)>>x&1)&&isT(f|1u<<x))T_("lem:choose ii",(good&G.a[x])!=0,ms(T)+ms(f)+to_string(x));}
  }
  // piece systems
  MS=Sys();DS=Sys();cM[0].clear();cM[1].clear();cD[0].clear();cD[1].clear();
  for(int v=0;v<N;v++){DS.supp.push_back(1u<<v);DS.w.push_back(1);DS.adj.push_back(vector<char>(N));for(int u=0;u<N;u++)DS.adj[v][u]=G.a[v]>>u&1;}
  pidOf.assign(1u<<N,-1);for(int i=0;i<nP;i++){pidOf[prs[i]]=i;MS.supp.push_back(prs[i]);MS.w.push_back(1);}
  if(!dpos&&getenv("NOBIG")){for(auto&x:Dl)x=max<ll>(x,0);dpos=true;}
  if(!dpos){T_("def:Mheap defined (Delta>=0)",false);}
  else{T_("def:Mheap defined (Delta>=0)",true);for(u32 A=0;A<=FULL;A++)for(int j=0;j<Dl[A];j++){if(PC(A)!=6){puts("INTERNAL Delta");exit(1);}MS.supp.push_back(A);MS.w.push_back(3);}
    int np=MS.supp.size();MS.adj.assign(np,vector<char>(np,1));for(int i=0;i<np;i++)for(int j=0;j<np;j++)if(i==j||(i<nP&&j<nP&&!(prs[i]&prs[j])&&commute(prs[i],prs[j])))MS.adj[i][j]=0;}
  if(mode&2){
    for(int d=1;d<=N;d++){R p=phi(pd(d));bool ok=true;for(u32 S=0;S<=FULL;S++){ll c=0;if(PC(S)==d)c=Dh(S,true).size();if(p[S]!=c)ok=false;}T_("lem:Dheaps",ok,"d="+to_string(d));}
    if(N)T_("lem:Dheaps c_(n)>=0",cdir[P{N}]==(ll)Dh(FULL,true).size());
    for(int b=1;b<=N/2;b++){if(!dpos)break;R p=phi(pbq(b));bool ok=true;string w;for(u32 S=0;S<=FULL;S++){ll c=0;if(PC(S)==2*b)for(auto&h:Mh(S,true)){c+=sinkW(h);if(deg(MS,h)!=b)ok=false;}if(p[S]!=c){ok=false;if(w.empty())w="b="+to_string(b)+" S="+ms(S)+" alg "+to_string(p[S])+" heaps "+to_string(c);}}T_("prop:Mheaps",ok,w);}
    if(N%2==0&&N)T_("prop:Mheaps c_(b,b)>=0",cdir[P{N/2,N/2}]>=0);
  }
  if(!dpos)goto done;
  if(mode&8)for(u32 S=0;S<=FULL;S++)if(PC(S)%2==0){auto&A=Mh(S,false);if(A.empty())continue;auto&B=Dh(FULL&~S,false);cnt("all states supp V",(ll)A.size()*B.size());for(auto&M:A)for(auto&D:B)P123(M,D);}
  if(mode&16)for(u32 T:trip){u32 RR=FULL&~T;for(u32 S=RR;;S=(S-1)&RR){if(PC(S)%2==0){auto&A=Mh(S,false);if(!A.empty()){auto&B=Dh(RR&~S,false);for(auto&M:A)for(auto&D:B){cnt("all (state,T) pairs",1);ll su=0;for(u32 t=T;t;t&=t-1){Ch c=choice(M,D,T,CT(t),false);if(c.valid)su+=L/c.k;}if(!peel(M,D).empty())T_("[extra] localsum b, ANY state with peelable pair",su>=L);else if(!M.n!=!D.n)T_("[extra] localsum b, ANY state, one heap empty",su>=L);}}}if(!S)break;}}
  if(mode&64){int bb=atoi(getenv("ONLYB"));insertion(bb,N-2*bb,phi(pbq(bb)),phi(pd(N-2*bb)),mode&32);}
  if(mode&128){int bb=atoi(getenv("ONLYB"));sampled(bb,N-2*bb,atoi(getenv("NST")));}
  if(mode&4){
    for(u32 T:trip){u32 RR=FULL&~T;for(u32 S=RR;;S=(S-1)&RR){if(PC(S)%2==0){const vector<Heap>&A=Mh(S,S!=0);if(!A.empty()){const vector<Heap>&B=Dh(RR&~S,(RR&~S)!=0);for(auto&M:A)for(auto&D:B){cnt("good (state,T) pairs",1);
        P123(M,D);auto pl=peel(M,D);ll sum=0;int nv=0;bool allk1=true;for(u32 t=T;t;t&=t-1){int u=CT(t);Ch c=choice(M,D,T,u,true);if(L%c.k){puts("INTERNAL L3");exit(1);}if(c.k!=1)allk1=false;if(c.valid){nv++;sum+=L/c.k;
            bool ok=c.M.n&&c.D.n&&conn(c.M)&&conn(c.D);if(ok){int a=c.M.id[CT(snkIdx(c.M))];ok=M.n?a==M.id[CT(snkIdx(M))]:(a==pidOf[T&~(1u<<u)]&&MS.w[a]==1);}T_("lem:good",ok);}}
        if(!M.n&&!D.n)T_("lem:localsum a",nv==3&&allk1&&sum==3*L);
        else if(!M.n||!D.n)T_("lem:localsum b (one empty)",sum>=L,"T="+ms(T));
        else if(!pl.empty()){T_("lem:localsum b (peelable, p="+to_string(pl.size())+")",sum>=L,"T="+ms(T));if(sum==L)cnt("localsum tight",1);}
        else T_("[extra, not claimed] localsum without peelable pair",sum>=L,"T="+ms(T));}}}if(!S)break;}}
    for(int b=1;2*b<N;b++){int d=N-2*b;insertion(b,d,phi(pbq(b)),phi(pd(d)),mode&32);}
  }
  done:for(auto&x:apphere)RS[x][key].app++;
 }
 const char*kn[8]={"class","claw","net","claw+net","a>=4","claw,a>=4","net,a>=4","all3"};
 printf("graphs read %lld mode %d\n",ng,mode);
 for(auto&kv:RS)for(int k=0;k<8;k++){auto&r=kv.second[k];if(r.inst)printf("%-55s | %-9s | graphs %lld inst %lld BADgraphs %lld %s\n",kv.first.c_str(),kn[k],r.app,r.inst,r.bad,r.wit.c_str());}
 for(auto&kv:CNTR)for(int k=0;k<8;k++)if(kv.second[k])printf("COUNT %-45s | %-9s | %lld\n",kv.first.c_str(),kn[k],kv.second[k]);
}
