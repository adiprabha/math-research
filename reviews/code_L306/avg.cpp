// stdin g6. mode: "all" = every pair of disjoint nonempty cliques, homogeneous, |A|<=|B|; "nl" only nonlinear; also e-positivity with mode "epos"
#include "com.h"
typedef map<vector<int>,ll> X;
void sp(const G&g,U W,vector<int>&t,X&r,ll m){if(!W){auto s=t;sort(s.rbegin(),s.rend());r[s]+=m;return;}int v=__builtin_ctz(W);U R=W&~(1u<<v)&~g.a[v];
 for(U s=R;;s=(s-1)&R){bool ok=1;FB(x,s)if(g.a[x]&s){ok=0;break;}if(ok){t.push_back(1+pc(s));sp(g,W&~s&~(1u<<v),t,r,m);t.pop_back();}if(!s)break;}}
ll sqs(const G&g){ll c=0;for(int a=0;a<g.n;a++)for(int b=a+1;b<g.n;b++)if(!g.e(a,b)){U N=g.a[a]&g.a[b];FB(x,N)c+=pc(N&~g.a[x]&~((2u<<x)-1));}return c/2;}
map<string,ll> C;map<string,string>ex;string cur;
#define CK(c,k) do{if(c)C["ok   " k]++;else{C["FAIL " k]++;ex.emplace(k,cur);}}while(0)
// 0-1 matrices with row sums l, column sums mu
ll zo(const vector<int>&l,size_t i,vector<int>&mu){if(i==l.size()){for(int x:mu)if(x)return 0;return 1;}ll r=0;int k=mu.size();for(U s=0;s<(1u<<k);s++)if(pc(s)==l[i]){bool ok=1;FB(j,s)if(!mu[j])ok=0;if(!ok)continue;FB(j,s)mu[j]--;r+=zo(l,i+1,mu);FB(j,s)mu[j]++;}return r;}
int main(int c,char**v){string mode=v[1];bool nl=mode!="all";map<pair<vector<int>,vector<int>>,ll> memo;
 while(getline(cin,cur)){G g=rd(cur);int n=g.n;U V=(1u<<n)-1;vector<int>t;
  if(mode=="epos"){X x;sp(g,V,t,x,1);for(auto&q:x){map<int,int>m;for(int y:q.first)m[y]++;for(auto&z:m)for(int i=2;i<=z.second;i++)q.second*=i;}
   bool pos=1;while(!x.empty()){auto it=prev(x.end());auto mu=it->first;ll a=it->second;if(!a){x.erase(it);continue;}if(a<0)pos=0;vector<int> la;for(int j=0;j<mu[0];j++){int k=0;for(int y:mu)k+=y>j;la.push_back(k);}
     // e_la = sum M m_nu
     static map<vector<int>,vector<pair<vector<int>,ll>>> E;if(!E.count(la)){vector<pair<vector<int>,ll>> row;vector<int> p;function<void(int,int)> go=[&](int r,int mx){if(!r){auto q=p;ll z=zo(la,0,q);if(z)row.push_back({p,z});return;}for(int k=min(r,mx);k;k--){p.push_back(k);go(r-k,k);p.pop_back();}};go(n,n);E[la]=row;}
     for(auto&z:E[la]){x[z.first]-=a*z.second;if(!x[z.first])x.erase(z.first);}}
   CK(pos,"e-positive");continue;}
  vector<char> cl(1u<<n,1);for(U S=1;S<=V;S++){int z=__builtin_ctz(S);U R=S&(S-1);cl[S]=cl[R]&&!(R&~g.a[z]);}
  bool inC=!claw(g)&&!net(g);X x0;sp(g,V,t,x0,1);ll s0=sqs(g);
  for(U A=1;A<=V;A++)if(cl[A])for(U R=V&~A,B=R;B;B=(B-1)&R)if(cl[B]&&pc(A)<=pc(B)){
   bool h=1;FB(x,V&~A&~B){U s=g.a[x]&A,q=g.a[x]&B;h&=(!s||s==A)&&(!q||q==B);}if(!h)continue;
   ll cs=0;FB(x,A)FB(y,A&~((2u<<x)-1)){U p=g.a[x]&B&~g.a[y],q=g.a[y]&B&~g.a[x];cs+=pc(p)*pc(q);}
   if(nl&&!cs)continue;bool ed=0,ne=0;FB(x,A){ed|=(g.a[x]&B)!=0;ne|=(g.a[x]&B)!=B;}
   vector<int> a;FB(x,A)a.push_back(x);X sum;ll nf=0,ss=0;bool cls=1,noX=1;G h2=g;
   function<void(size_t,U)> go=[&](size_t i,U left){if(i==a.size()){nf++;sp(h2,V,t,sum,1);ss+=sqs(h2);if(claw(h2)||net(h2))cls=0;FB(x,A)FB(y,A)if((h2.a[x]&B&~h2.a[y])&&(h2.a[y]&B&~h2.a[x]))noX=0;return;}
     FB(b,left){bool e=g.e(a[i],b);FB(y,B)h2.set(a[i],y,e);go(i+1,left&~(1u<<b));}};go(0,B);
   bool eq=sum.size()==x0.size();for(auto&z:x0)eq&=sum[z.first]==z.second*nf;CK(eq,"X_G=E X_Gf");CK(ss==nf*(s0-cs),"E squares = squares - cross squares");CK(noX,"no cross squares after");
   C["injections"]+=nf;if(inC){if(cs)CK(cls,"class preserved (nonlinear)");else if(ed&&ne)CK(cls,"class preserved (linear, edge+nonedge)");else CK(cls,"class preserved (linear, trivial)");}
  }}
 for(auto&x:C)printf("%-50s %lld\n",x.first.c_str(),x.second);for(auto&x:ex)printf("EX %s %s\n",x.first.c_str(),x.second.c_str());}
