// check3 = check2 plus: (b)<=>(c) tested at every n (not only with a PCA list), literal "crossing pair OR valid model" and instance counters.
// check [opts] < g6 : evaluates every intermediate statement of Part B on each graph and tallies by hypothesis pattern
#include "common.h"
struct St{u64 t[32]={0},f[32]={0};string w[32];};
map<string,St>ST; string cur; int pat; bool allnum=true;
void P(const char*id,bool ok){auto&s=ST[id];s.t[pat]++;if(!ok){if(!s.f[pat]++ )s.w[pat]=cur;}}
// aggregated per graph: record once per graph (ok iff all instances ok)
map<string,u64> CNT; map<string,bool> agg; void A(const string&id,bool ok){auto it=agg.emplace(id,true).first;if(!ok)it->second=false;}
void flushA(){for(auto&x:agg)P(x.first.c_str(),x.second);agg.clear();}
unordered_set<K,KH> PCAs; int pcaN=-1;
bool isPCA(const G&g){return PCAs.count(keyof(canonG(g)));}

void c4lemma(const G&g,const C4&C,const vector<u32>&SS){
 const int*c=C.c;u32 Cs=0;for(int i=0;i<4;i++)Cs|=1u<<c[i];u32 E[4]={0},D=0,Z=0,oth=0;
 for(int u=0;u<g.n;u++)if(!(Cs>>u&1)){int m=0;for(int i=0;i<4;i++)if(g.e(u,c[i]))m|=1<<i;int k=PC(m);
  if(k>=3)D|=1u<<u;else if(!k)Z|=1u<<u;else{int j=-1;for(int i=0;i<4;i++)if(m==(1<<i|1<<((i+1)%4)))j=i;if(j>=0)E[j]|=1u<<u;else oth|=1u<<u;}}
 u32 Es=E[0]|E[1]|E[2]|E[3];
 A("C4.S1 V=C+D+E+Z",!oth);bool q=true;for(int i=0;i<4;i++)q&=isclique(g,E[i]);A("C4.S2 E_i clique",q);
 A("C4.S3 no Z-D edge",!(nbhd(g,Z)&D));
 bool s4=true,s6=true,II=E[0]&&E[1]&&E[2]&&E[3]&&!Z;int al=0;for(u32 p:SS){int k=PC(p);al=max(al,k);if(!(p&~(Cs|D))&&k>2)s4=false;
   if(k>=4){bool one=k==4;for(int i=0;i<4;i++)one&=PC(p&E[i])==1;if(!(p&Z)&&!one)s6=false;if(!one)II=false;}}
 II=II&&al==4;
 A("C4.S4 stable in C+D <=2",s4);A("C4.S5 E*!=0",Es!=0);A("C4.S6 stable P avoiding Z",s6);
 bool I=(((E[0]|E[2])!=0)!=((E[1]|E[3])!=0))&&(nbhd(g,Z)&Es);
 bool a7=true;for(int j=0;j<4;j++)FOR(x,E[j])FOR(z,Z&g.a[x])if((E[(j+1)%4]|E[(j+3)%4])&~g.a[z])a7=false;A("C4.S7a",a7);
 bool cons=false;for(int i=0;i<4;i++)if(E[i]&&E[(i+1)%4])cons=true;
 if(cons){bool b=true,cc=true;FOR(z,Z){if((g.a[z]&Es)&&(Es&~g.a[z]))b=false;if(Es&~g.a[z])cc=false;}A("C4.S7b",b);A("C4.S7c Z complete E*",cc);A("C4.S7d Z clique",isclique(g,Z));A("C4.S7e => II",II);}
 else A("C4.S8 => I",I);
 bool dom=!Z;A("C4.S9/Lemma: exactly one of I,II",I!=II);A("C4.S9 I iff nondominating",I==!dom);A("C4.S9 II iff dominating",II==dom);
}
bool homog(const G&g,u32 A_,u32 B){u32 U=g.all()&~(A_|B);FOR(u,U)if(mixed(g,u,A_)||mixed(g,u,B))return false;return true;}
bool incompConn(const G&g,u32 X,u32 Y){ // connectivity of incomparability graph on X wrt Y
 if(!X)return false;u32 s=X&-X,f=s;while(f){int v=CT(f);f&=f-1;FOR(w,X&~s){u32 p=g.a[v]&Y,q=g.a[w]&Y;if((p&~q)&&(q&~p)){s|=1u<<w;f|=1u<<w;}}}return s==X;}
void closure(const G&g,const C4&C){
 u32 Cs=0;for(int i=0;i<4;i++)Cs|=1u<<C.c[i];if(!(g.all()&~Cs&~nbhd(g,Cs)))return;
 // start: exists z in Z, x in E_j, x~z
 u32 Z=g.all()&~Cs&~nbhd(g,Cs);bool started=false;
 for(int rf=0;rf<2;rf++)for(int j=0;j<4;j++){int c[4];for(int i=0;i<4;i++)c[i]=C.c[((rf?j-i:j+i)%4+4)%4];
  for(int x=0;x<g.n;x++)if(!(Cs>>x&1)&&g.e(x,c[0])&&g.e(x,c[1])&&!g.e(x,c[2])&&!g.e(x,c[3]))FOR(z,g.a[x]&Z){started=true;
   std::set<pair<u32,u32>>vis;vector<pair<u32,u32>>st;st.push_back({1u<<c[0]|1u<<c[1],1u<<c[2]|1u<<c[3]});vis.insert(st[0]);
   while(!st.empty()){auto[Aa,B]=st.back();st.pop_back();
    bool J1=isclique(g,Aa)&&isclique(g,B)&&!(Aa&B)&&!((Aa|B)>>x&1)&&!((Aa|B)>>z&1)&&!(Aa&~g.a[x])&&!(B&g.a[x])&&!((Aa|B)&g.a[z]);
    bool J2=incompConn(g,Aa,B)&&incompConn(g,B,Aa);A("CL.J1 invariant",J1);A("CL.J2 invariant",J2);if(!J1||!J2)continue;
    // key fact (*) for all crossings
    bool star=true;FOR(a,Aa)FOR(a2,Aa&~(1u<<a))FOR(b,B&g.a[a]&~g.a[a2])FOR(b2,B&g.a[a2]&~g.a[a]){u32 Cp=1u<<a|1u<<a2|1u<<b|1u<<b2;
      for(int u=0;u<g.n;u++)if(!(Cp>>u&1)&&(mixed(g,u,1u<<a|1u<<a2)||mixed(g,u,1u<<b|1u<<b2)))if(PC(g.a[u]&Cp)!=3||g.e(u,z))star=false;}
    A("CL.S3 (*)",star);
    bool term=true;for(int u=0;u<g.n;u++)if(!((Aa|B)>>u&1)&&(mixed(g,u,Aa)||mixed(g,u,B))){term=false;A("CL.S4 u!=x,z",u!=x&&u!=(int)z);
      if(mixed(g,u,B)){bool ok=true,ex=false;FOR(b1,B&g.a[u])FOR(b2,B&~g.a[u])FOR(a1,Aa&g.a[b1]&~g.a[b2])FOR(a2,Aa&g.a[b2]&~g.a[b1]){ex=true;if(!g.e(u,a1)||!g.e(u,a2)||g.e(u,z)||!g.e(u,x))ok=false;}A("CL.S4a",ok&&ex);}
      pair<u32,u32>nx;if(mixed(g,u,Aa)){A("CL.S4b u complete to B, u!~x",!(B&~g.a[u])&&!g.e(u,x)&&!g.e(u,z));nx={Aa,B|1u<<u};}
      else{A("CL.S4c u complete to A, u~x",!(Aa&~g.a[u])&&g.e(u,x)&&!g.e(u,z));nx={Aa|1u<<u,B};}
      if(vis.insert(nx).second)st.push_back(nx);}
    if(term)A("CL.S5 terminal crossing homogeneous",homog(g,Aa,B)&&g.e(c[0],c[3])&&g.e(c[1],c[2])&&!g.e(c[0],c[2])&&!g.e(c[1],c[3]));
   }}}
 A("CL.S1 x,z exist",started);
}
bool crossingHom(const G&g,bool testred){ // brute force over all disjoint clique pairs; returns existence of crossing homogeneous pair
 bool ex=false;int al=testred?alphaof(g):0;bool con=connected(g),cf=clawfree(g),nf=netfree(g);
 for(u32 Aa:cliques(g,g.all()))if(PC(Aa)>=2)for(u32 B:cliques(g,g.all()&~Aa))if(PC(B)>=2&&homog(g,Aa,B)){
  FOR(a1,Aa)FOR(a2,Aa&~(1u<<a1))FOR(b1,B&g.a[a1]&~g.a[a2])FOR(b2,B&g.a[a2]&~g.a[a1]){ex=true;if(!testred)return true;CNT["crossings (ordered)"]++;
   u32 U=g.all()&~(Aa|B);for(int s=0;s<2;s++){G h=induced(g,U|(s?(1u<<b1|1u<<b2|1u<<a1):(1u<<a1|1u<<a2|1u<<b1)));
    A("RED.a smaller",h.n<g.n);A("RED.b claw,net inherited",(!cf||clawfree(h))&&(!nf||netfree(h)));A("RED.c alpha equal",alphaof(h)==al);A("RED.d G' connected",connected(h));
    if(con)A("RED.d' G conn => G' conn",connected(h));}}}
 return ex;}
void arcs(const G&g,const vector<u32>&SS,const vector<C4>&CC){
 int m=0;for(u32 s:SS)m=max(m,PC(s));
 // T2
 bool T2=true,c5=false;{int h[5];auto full=g.all();for(h[0]=0;h[0]<g.n;h[0]++)FOR(b,g.a[h[0]])if((int)b>h[0])FOR(e,g.a[h[0]]&~g.a[b])if(e>b)FOR(c,g.a[b]&~g.a[h[0]]&~g.a[e]&~(1u<<h[0]|1u<<e))if((int)c>h[0])FOR(d,g.a[c]&g.a[e]&~g.a[h[0]]&~g.a[b])if((int)d>h[0]){c5=true;u32 H=1u<<h[0]|1u<<b|1u<<c|1u<<d|1u<<e;if(full&~H&~nbhd(g,H))T2=false;}}
 if(c5)A("ARC.T2 C5 dominating",T2);
 for(u32 S:SS)if(PC(S)==m){CNT["maximum stable sets"]++;
  for(auto&C:CC){u32 Cs=0;for(int i=0;i<4;i++)Cs|=1u<<C.c[i];A("ARC.T1",!(Cs&S)&&!(S&~nbhd(g,Cs)));}
  vector<u32>tr(g.n);bool ok=true;for(int v=0;v<g.n;v++){tr[v]=(g.a[v]|1u<<v)&S;int k=PC(tr[v]);if(k<1||k>2)ok=false;}A("ARC.classes(a)",ok);
  map<u32,u32>cl;for(int v=0;v<g.n;v++)cl[tr[v]]|=1u<<v;bool b1=true,b2=true;for(auto&x:cl){if(PC(x.first)==1)b1&=isclique(g,x.second);if(PC(x.first)==2)b2&=isclique(g,x.second);}
  A("ARC.classes(b)V",b1);A("ARC.classes(b)W",b2);bool cc=true;for(int v=0;v<g.n;v++)FOR(w,g.a[v])if(!(tr[v]&tr[w])&&(PC(tr[v])!=1||PC(tr[w])!=1))cc=false;A("ARC.classes(c)",cc);
  // linking graph
  u32 L[20]={0};FOR(s,S)FOR(t,S&~(1u<<s))if(cl.count(1u<<s|1u<<t)||(cl.count(1u<<s)&&cl.count(1u<<t)&&(nbhd(g,cl[1u<<s])&cl[1u<<t])))L[s]|=1u<<t;
  bool s2=true;FOR(s,S)FOR(v,cl[1u<<s]){int k=0;FOR(t,S&~(1u<<s))if(cl.count(1u<<t)&&(g.a[v]&cl[1u<<t]))k++;if(k>1)s2=false;}A("ARC.link S2",s2);
  u32 vis=S&-S,f=vis;while(f){int v=CT(f);f&=f-1;u32 x=L[v]&~vis;vis|=x;f|=x;}bool lc=vis==S;A("ARC.L connected",lc);bool deg=true;FOR(s,S)if(PC(L[s])>2)deg=false;A("ARC.L deg<=2",deg);
  bool pre=ok&&b1&&b2&&cc&&lc&&deg;
  if(!pre){A("ARC.construction gives model",false);continue;}
  if(m<3){A("ARC.defined (m>=3)",false);A("ARC.construction gives model",false);continue;}
  // a base numbering along path/cycle
  vector<int>o;int s0=CT(S);FOR(s,S)if(PC(L[s])==1){s0=s;break;}o.push_back(s0);u32 us=1u<<s0;while(1){u32 x=L[o.back()]&~us;if(!x)break;int t=CT(x);o.push_back(t);us|=1u<<t;}
  bool good=(int)o.size()==m;A("ARC.L path or cycle",good);if(!good)continue;
  for(int rot=0;rot<(allnum?m:1);rot++)for(int rfl=0;rfl<2;rfl++)for(int tie=0;tie<2;tie++){
   vector<int>s(m+1);for(int i=1;i<=m;i++)s[i]=o[(((rfl?-i:i)+rot)%m+2*m)%m];auto si=[&](int i){return s[((i-1)%m+m)%m+1];};
   vector<u32>Kc(2*m+1,0);vector<int>co(g.n,0);u32 un=0;int tot=0;for(int i=1;i<=m;i++){u32 a=1u<<si(i),b=a|1u<<si(i+1);Kc[2*i-1]=cl.count(a)?cl[a]:0;Kc[2*i]=cl.count(b)?cl[b]:0;}
   for(int c=1;c<=2*m;c++){un|=Kc[c];tot+=PC(Kc[c]);FOR(v,Kc[c])co[v]=c;}bool part=un==g.all()&&tot==g.n;A("ARC.V=disjoint union K_c",part);if(!part){A("ARC.construction gives model",false);continue;}
   auto md=[&](int x){return ((x%(2*m))+2*m)%(2*m);};bool dist=true;for(int v=0;v<g.n;v++)FOR(w,g.a[v]){int d=md(co[w]-co[v]);if(!(d<=2||d>=2*m-2))dist=false;}A("ARC.dist<=2",dist);
   auto cls=[&](int c){return Kc[md(c-1)+1];};vector<u32>No(g.n),Ni(g.n);bool oi=true;for(int v=0;v<g.n;v++){int c=co[v];No[v]=g.a[v]&(cls(c+1)|cls(c+2));Ni[v]=g.a[v]&(cls(c-1)|cls(c-2));if((No[v]&Ni[v])||((g.a[v]&~cls(c))!=(No[v]|Ni[v])))oi=false;}
   for(int v=0;v<g.n;v++)for(int w=0;w<g.n;w++)if((No[v]>>w&1)!=(Ni[w]>>v&1))oi=false;A("ARC.Nout/Nin disjoint,dual",oi);
   {bool a3=true,b3=true,ta=false,tb=false;for(int v=0;v<g.n;v++)FOR(t,cls(co[v]+1))FOR(y,cls(co[v]+2)&g.a[v]){bool k=g.e(v,t)&&g.e(t,y);if(co[v]&1){ta=true;a3&=k;}else{tb=true;b3&=k;}}if(ta)A("ARC.interval S3a (ungated)",a3);if(tb)A("ARC.interval S3b (ungated)",b3);}
   auto le=[&](int u,int v){return !(No[u]&~No[v])&&!(Ni[v]&~Ni[u]);};bool c1=true,c2=true,c3=true,c4=true;
   for(int c=1;c<=2*m;c++)FOR(u,Kc[c])FOR(v,Kc[c])if(u!=v){if((No[v]&~g.a[u])&&(Ni[v]&~g.a[u]))c1=false;if((No[u]&~No[v])&&(No[v]&~No[u]))c2=false;if((Ni[u]&~Ni[v])&&(Ni[v]&~Ni[u]))c3=false;if(!le(u,v)&&!le(v,u))c4=false;}
   A("ARC.compare S1",c1);A("ARC.compare S2 Nout",c2);A("ARC.compare S3 Nin",c3);A("ARC.compare",c4);if(!c4){A("ARC.construction gives model",false);continue;}
   vector<int>ord;vector<int>gam;for(int c=1;c<=2*m;c++){vector<int>l;FOR(v,Kc[c])l.push_back(v);if(tie)reverse(l.begin(),l.end());
     // insertion by strict part of the preorder
     vector<int>r;while(!l.empty()){size_t p=0;for(;p<l.size();p++){bool mn=true;for(int y:l)if(!le(l[p],y)){mn=false;break;}if(mn)break;}if(p==l.size()){A("ARC.list exists",false);p=0;}r.push_back(l[p]);l.erase(l.begin()+p);}
     for(int x:r){ord.push_back(x);gam.push_back(c);}}
   int n=g.n;auto fl=[&](int i){return i>=1?(i-1)/n:-((n-i)/n);};auto V=[&](int i){return ord[i-1-n*fl(i)];};auto Ga=[&](int i){return gam[i-1-n*fl(i)]+2*m*fl(i);};
   bool nd=true;for(int i=-n;i<2*n;i++)nd&=Ga(i)<=Ga(i+1);A("ARC.gamma nondecreasing",nd);
   auto to=[&](int i,int j){return i<j&&Ga(j)-Ga(i)<=2&&g.e(V(i),V(j));};
   bool ib=true;for(int i=1;i<=n;i++)for(int j=i+1;j<=i+3*n;j++)if(to(i,j)&&j>=i+n)ib=false;A("ARC.i->j implies j<i+n",ib);
   vector<u32>rel(n,0);for(int i=1;i<=n;i++)for(int j=i+1;j<i+3*n;j++)if(to(i,j)){rel[V(i)]|=1u<<V(j);rel[V(j)]|=1u<<V(i);}bool ed=true;for(int v=0;v<n;v++)ed&=rel[v]==g.a[v];A("ARC.edges lemma",ed);
   bool iv=true;for(int i=1;i<=n;i++)for(int j=i+2;j<i+2*n;j++)if(to(i,j))for(int t=i+1;t<j;t++)if(!to(i,t)||!to(t,j))iv=false;A("ARC.interval lemma",iv);
   auto R=[&](int i){int r=i;for(int j=i+1;j<=i+3*n;j++)if(to(i,j))r=j;return r;};
   bool r1=true,r2=true,r3=true,gm=true;vector<int>RR(5*n+2);auto Rx=[&](int i){return RR[i+2*n];};for(int i=-2*n;i<=3*n;i++)RR[i+2*n]=R(i);
   for(int i=1;i<=n;i++){if(!(Rx(i)>=i&&Rx(i)<=i+n-1&&Rx(i+n)==Rx(i)+n))r1=false;for(int j=i+1;j<=i+2*n;j++)if(to(i,j)!=(j<=Rx(i)))r2=false;if(Rx(i)>Rx(i+1))r3=false;}
   A("ARC.R1",r1);A("ARC.R2",r2);A("ARC.R3",r3);if(!(r1&&r3)){A("ARC.construction gives model",false);continue;}
   // g in units 1/(n+1)
   auto gg=[&](int i){int f=i;while(f-1>=-2*n&&Rx(f-1)==Rx(i))f--;return Rx(i)*(n+1)+(i-f);};
   for(int i=1;i<=n;i++){int d=gg(i)-Rx(i)*(n+1);if(d<0||d>n-1||gg(i)>=gg(i+1)||gg(i+n)!=gg(i)+n*(n+1)||gg(i)>=(i+n)*(n+1))gm=false;}A("ARC.g increasing,<i+n",gm);
   // literal PCA test, integers in units 1/(n(n+1)); circumference M
   int M=n*(n+1);bool i1=true,i2=true;vector<int>sv(n),lv(n);for(int i=1;i<=n;i++){sv[V(i)]=i*(n+1);lv[V(i)]=gg(i)-i*(n+1);}
   for(int u=0;u<n;u++){if(lv[u]<0||lv[u]>=M)i1=false;for(int v=0;v<n;v++)if(u!=v){bool sub=false,meet=false;for(int k=-2;k<=2;k++){int a=sv[u]+k*M,b=a+lv[u];if(a>=sv[v]&&b<=sv[v]+lv[v])sub=true;if(a<=sv[v]+lv[v]&&b>=sv[v])meet=true;}if(sub)i1=false;if(meet!=g.e(u,v))i2=false;}}
   A("ARC.model cond (i)+l in[0,1)",i1);A("ARC.model cond (ii)",i2);A("ARC.construction gives model",i1&&i2);
  }}
}
int main(int c,char**v){int minpat=0;int maxal=99;bool red=false;string need="";
 for(int i=1;i<c;i++){string a=v[i];if(a=="-pca"){int N=atoi(v[++i]);for(int n=0;n<=N;n++){ifstream f("pca_"+to_string(n)+".g6");string s;while(f>>s)PCAs.insert(keyof(parse6(s)));}pcaN=N;}
  if(a=="-red")red=true;if(a=="-atleast3")minpat=3;if(a=="-one")allnum=false;}
 string s;u64 cnt=0;while(getline(cin,s)){G g=parse6(s);cur=s;int p=(clawfree(g)?1:0)|(netfree(g)?2:0)|(connected(g)?8:0);
  if(minpat==3&&PC(p)<2)continue;
  auto SS=stables(g);int al=0;for(u32 x:SS)al=max(al,PC(x));if(al>=4)p|=4;if(minpat==3&&PC(p)<3)continue;
  auto CC=c4s(g);bool dom=true;for(auto&C:CC){u32 Cs=0;for(int i=0;i<4;i++)Cs|=1u<<C.c[i];if(g.all()&~Cs&~nbhd(g,Cs))dom=false;}
  pat=p|(dom?16:0);cnt++;ST["GRAPHS"].t[pat]++;
  for(auto&C:CC){c4lemma(g,C,SS);closure(g,C);}
  arcs(g,SS,CC);
  bool cons=true;{for(auto&x:agg)if(x.first.rfind("ARC.construction",0)==0)cons=x.second;}
  CNT["induced C4"]+=CC.size();
  bool ch=CC.empty()?false:crossingHom(g,red);bool a=false;A("X.crossing pair OR construction valid for every S",ch||cons);A("X.not both",!(ch&&cons));
  if(!ch)A("X.b=>c",dom);if(dom)A("X.c=>b",!ch);if(dom)CNT["graphs(dom)"]++;if(g.n<=pcaN){a=isPCA(g);
   if(!ch)A("ST.b=>c",dom);if(dom)A("ST.c=>a (Prop arc)",a);if(!ch)A("ST.b=>a",a);if(a)A("ST.a=>c",dom);if(dom)A("ST.c=>b",!ch);if(a)A("ST.a=>b",!ch);}
  if(!dom)A("CL.Lemma: nondominating => crossing hom pair",ch);
  flushA();}
 for(auto&x:ST)for(int p=0;p<32;p++)if(x.second.t[p])printf("%s\t%d\t%lu\t%lu\t%s\n",x.first.c_str(),p,x.second.t[p],x.second.f[p],x.second.w[p].c_str());
 for(auto&x:CNT)printf("#count\t%s\t%lu\n",x.first.c_str(),x.second);printf("#done graphs=%lu\n",cnt);
}
