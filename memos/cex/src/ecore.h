// Exact e-expansion, two methods. All arithmetic mod 2^64; since |c_lambda| <= sum c = #acyclic orientations(<=n!) the signed result is exact for n<=20
// (controls: sums compared with acyclic orientation bound).  See REPORT.
#pragma once
#include <bits/stdc++.h>
using namespace std; typedef uint32_t u32; typedef uint64_t U; typedef int64_t I; typedef unsigned __int128 K; typedef vector<int> P;
static void unpack(int n,K k,u32*a){for(int i=0;i<n;i++)a[i]=0;for(int j=n-1;j>=1;j--)for(int i=j-1;i>=0;i--){if(k&1){a[i]|=1u<<j;a[j]|=1u<<i;}k>>=1;}}
static string g6(int n,const u32*a){string s(1,char(63+n));int b=0,x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){x=x*2+(a[i]>>j&1);if(++b==6){s+=char(63+x);b=x=0;}}if(b)s+=char(63+(x<<(6-b)));return s;}
static int ung6(const string&s,u32*a){int n=s[0]-63;for(int i=0;i<n;i++)a[i]=0;int p=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,p++)if((s[1+p/6]-63)>>(5-p%6)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return n;}
static vector<P> parts(int n){vector<P> r;P c;function<void(int,int)> f=[&](int m,int k){if(!m){r.push_back(c);return;}for(int i=min(m,k);i;i--){c.push_back(i);f(m-i,i);c.pop_back();}};f(n,n);return r;} // reverse lex: (n) first
static string pstr(const P&p){string s="(";for(int x:p)s+=(s.size()>1?",":"")+to_string(x);return s+")";}
struct Tab{int n;vector<P> L;map<P,int> id;vector<vector<U>> m2e; /*A: [e_l]m_mu */ vector<vector<U>> p2e; /*B*/};
static Tab& tab(int n){ static map<int,Tab> T;static mutex mu;lock_guard<mutex> lk(mu);if(T.count(n))return T[n];Tab&t=T[n];t.n=n;t.L=parts(n);int N=t.L.size();for(int i=0;i<N;i++)t.id[t.L[i]]=i;
  // A: e_mu=sum M m_l , M via 0/1 matrices
  map<pair<int,P>,U> memo; vector<vector<U>> M(N,vector<U>(N));
  for(int a=0;a<N;a++){ map<P,U> memo; const P&mu_=t.L[a]; // count matrices rows mu_, columns lam, recursing on rows; state = sorted remaining columns
    function<U(int,P)> f=[&](int r,P c)->U{ while(c.size()&&!c.back())c.pop_back(); if(r==(int)mu_.size())return c.empty(); auto it=memo.find(c);if(it!=memo.end())return it->second; if((int)c.size()<mu_[r])return 0;
      U tot=0; // choose per distinct value how many decremented
      vector<pair<int,int>> g;for(int x:c){if(g.size()&&g.back().first==x)g.back().second++;else g.push_back({x,1});}
      function<void(size_t,int,U,P)> h=[&](size_t i,int left,U w,P d){if(i==g.size()){if(!left){sort(d.rbegin(),d.rend());tot+=w*f(r+1,d);}return;}
        U b=1;for(int k=0;k<=g[i].second&&k<=left;k++){P e=d;for(int q=0;q<g[i].second;q++)e.push_back(g[i].first-(q<k));h(i+1,left-k,w*b,e);b=b*(g[i].second-k)/(k+1);}};
      h(0,mu_[r],1,{}); return memo[c]=tot;};
    for(int l=0;l<N;l++)M[a][l]=f(0,t.L[l]);}
  // e_mu = m_{mu'} + lower; solve m_{mu'} : process mu' in increasing dominance: reverse-lex index from last (1^n) to first
  t.m2e.assign(N,vector<U>(N,0)); for(int l=N-1;l>=0;l--){P c;for(int k=1;t.L[l].size()&&k<=t.L[l][0];k++){int z=0;for(int x:t.L[l])z+=x>=k;c.push_back(z);}int a=t.id[c];assert(M[a][l]==1);t.m2e[l][a]+=1;
    for(int q=0;q<N;q++)if(q!=l&&M[a][q]){assert(q>l);for(int z=0;z<N;z++)t.m2e[l][z]-=M[a][q]*t.m2e[q][z];}}
  // B: Newton closed form p_k = sum (-1)^{k-l} k (l-1)!/prod m_i! e_lam
  auto pk=[&](int k){map<P,U> r;for(auto&x:parts(k)){int l=x.size();I v=k;for(int i=1;i<l;i++)v*=i;map<int,int> c;for(int y:x)c[y]++;for(auto&q:c)for(int i=2;i<=q.second;i++)v/=i;r[x]=(k-l)%2?-(U)v:(U)v;}return r;};
  t.p2e.assign(N,vector<U>(N,0));for(int i=0;i<N;i++){map<P,U> r;r[{}]=1;for(int k:t.L[i]){map<P,U> s,q=pk(k);for(auto&x:r)for(auto&y:q){P z=x.first;z.insert(z.end(),y.first.begin(),y.first.end());sort(z.rbegin(),z.rend());s[z]+=x.second*y.second;}r=s;}for(auto&x:r)t.p2e[i][t.id[x.first]]=x.second;}
  return t;}
// ---- method A: stable partitions by type -> augmented monomials -> e.  N[(i pairs etc)] ; general alpha
static void typeCounts(int n,const u32*a,vector<U>&out){ // out[idx of partition]
  Tab&t=tab(n); out.assign(t.L.size(),0); P c;u32 full=(1u<<n)-1;int cnt[33]={0};
  function<void(u32)> f=[&](u32 R){if(!R){P p;for(int s=n;s;s--)for(int q=0;q<cnt[s];q++)p.push_back(s);out[t.id[p]]++;return;}
    int v=__builtin_ctz(R);R&=R-1; function<void(u32,u32,int)> g=[&](u32 rem,u32 cand,int s){cnt[s]++;f(rem);cnt[s]--;while(cand){int u=__builtin_ctz(cand);cand&=cand-1;g(rem&~(1u<<u),cand&~a[u],s+1);}};g(R,R&~a[v],1);};
  f(full);}
static vector<I> finishA(int n,const vector<U>&N,vector<U>*pos=nullptr){Tab&t=tab(n);int M=t.L.size();vector<U> c(M,0);if(pos)pos->assign(M,0);for(int i=0;i<M;i++)if(N[i]){map<int,int> r;for(int x:t.L[i])r[x]++;U w=N[i];for(auto&q:r)for(int k=2;k<=q.second;k++)w*=k;
   for(int l=0;l<M;l++){U z=w*t.m2e[i][l];c[l]+=z;if(pos&&(I)z>0)(*pos)[l]+=z;}}return vector<I>(c.begin(),c.end());}
static vector<I> methodA(int n,const u32*a,vector<U>*pos=nullptr){vector<U> N;typeCounts(n,a,N);return finishA(n,N,pos);}
// ---- method B: power sums over connected partitions: X = sum_{pi} prod_B w(B) p_{|B|}, w(B)=sum_{connected spanning F of G[B]} (-1)^|F|
static vector<I> wfun(int n,const u32*a){u32 F=1u<<n;vector<char> st(F);vector<I> w(F,0);st[0]=1;vector<u32> S;for(u32 m=1;m<F;m++){int v=__builtin_ctz(m);u32 r=m&(m-1);st[m]=st[r]&&!(a[v]&r);if(st[m])S.push_back(m);}
  for(u32 m=1;m<F;m++){I x=st[m];u32 r=m&(m-1);for(u32 s:S){if(s>r)break;if(!(s&~r))x-=w[m^s];}w[m]=x;}return w;}
static vector<I> methodB(int n,const u32*a){ // full, 3^n
  vector<I> w=wfun(n,a);u32 F=1u<<n;vector<vector<U>> Q(F);Q[0]={1};
  vector<vector<vector<int>>> tr(n+1,vector<vector<int>>(n+1)); for(int m=0;m<=n;m++){Tab&t=tab(m);for(int k=1;k+m<=n;k++){Tab&u=tab(m+k);for(auto&p:t.L){P q=p;q.push_back(k);sort(q.rbegin(),q.rend());tr[m][k].push_back(u.id[q]);}}}
  for(u32 m=1;m<F;m++){if(m!=F-1&&(m&1))continue; int s=__builtin_popcount(m);auto&q=Q[m];q.assign(tab(s).L.size(),0);u32 lo=m&-m,r=m^lo;for(u32 x=r;;x=(x-1)&r){I ww=w[x|lo];if(ww){u32 y=r^x;int sy=__builtin_popcount(y);auto&qq=Q[y];auto&z=tr[sy][s-sy];for(size_t i=0;i<qq.size();i++)if(qq[i])q[z[i]]+=ww*qq[i];}if(!x)break;}}
  Tab&t=tab(n);int M=t.L.size();vector<U> c(M,0);auto&q=Q[F-1];for(int i=0;i<M;i++)if(q[i])for(int l=0;l<M;l++)c[l]+=q[i]*t.p2e[i][l];return vector<I>(c.begin(),c.end());}
static int alphaOf(int n,const u32*a){int best=0;function<void(u32,int)> f=[&](u32 c,int s){best=max(best,s);while(c){int v=__builtin_ctz(c);c&=c-1;f(c&~a[v],s+1);}};f((1u<<n)-1,0);return best;}
// ---- fast versions for alpha==3. Only lambda with <=3 parts can be nonzero (#parts of lambda <= alpha: Cauchy). arrays indexed over partitions with <=3 parts
struct T3{int n;vector<P> lam;vector<int> lid;/*idx in tab*/ vector<P> mu;/*(k,j,i) ones,pairs,triples*/ vector<vector<U>> A; /*mu->lam incl multinomial j! i! k! */ vector<array<int,3>> bl; vector<vector<U>> B; int lidx[33][33];};
static T3& t3(int n){static map<int,T3> S;static mutex mu;lock_guard<mutex> lk(mu);if(S.count(n))return S[n];T3&t=S[n];t.n=n;
  for(int a=n;a>0;a--)for(int b=min(a,n-a);b>=0;b--){int c=n-a-b;if(c>b)continue;if(a+b+c!=n)continue;P p{a};if(b)p.push_back(b);if(c)p.push_back(c);t.lidx[b][c]=t.lam.size();t.lam.push_back(p);}
  // A via Cauchy: [e_lam] m_mu = coefficient of e1^k e2^j e3^i in m_lam(th1,th2,th3)
  typedef map<array<int,3>,I> Q; auto mul=[](const Q&x,const Q&y){Q z;for(auto&a:x)for(auto&b:y)z[{a.first[0]+b.first[0],a.first[1]+b.first[1],a.first[2]+b.first[2]}]+=a.second*b.second;return z;};auto axpy=[](Q&x,const Q&y,I s){for(auto&b:y)x[b.first]+=s*b.second;};
  vector<Q> p(n+1);p[0][{0,0,0}]=3;Q e1,e2,e3;e1[{1,0,0}]=1;e2[{0,1,0}]=1;e3[{0,0,1}]=1;
  for(int k=1;k<=n;k++){if(k==1)p[k]=e1;else if(k==2){p[k]=mul(e1,p[1]);axpy(p[k],e2,-2);}else {p[k]=mul(e1,p[k-1]);axpy(p[k],mul(e2,p[k-2]),-1);axpy(p[k],mul(e3,p[k-3]),1);}}
  t.mu.clear();map<array<int,3>,int> mi;for(int i=0;3*i<=n;i++)for(int j=0;3*i+2*j<=n;j++){mi[{n-3*i-2*j,j,i}]=t.mu.size();t.mu.push_back({n-3*i-2*j,j,i});}
  t.A.assign(t.mu.size(),vector<U>(t.lam.size(),0));vector<U> fac(40,1);for(int i=1;i<40;i++)fac[i]=fac[i-1]*i;
  for(size_t l=0;l<t.lam.size();l++){P x=t.lam[l];x.resize(3,0);int c=x[2],a=x[0]-c,b=x[1]-c;Q m; if(b==0){ if(a==0)m[{0,0,0}]=1;else m=p[a];} else {m=mul(p[a],p[b]);axpy(m,p[a+b],-1);if(a==b)for(auto&q:m){assert(q.second%2==0);q.second/=2;}}
    for(auto&q:m)if(q.second){array<int,3> k=q.first;k[2]+=c;int i=mi.at(k);t.A[i][l]=(U)q.second*fac[k[0]]*fac[k[1]]*fac[k[2]];}}
  // B: p_mu truncated to <=3 e-parts
  int L=t.lam.size();t.B.assign(L,vector<U>(L,0));auto pk=[&](int k){vector<pair<P,I>> r;for(auto&x:parts(k))if(x.size()<=3){int l=x.size();I v=k*(l==3?2:1);map<int,int> c;for(int y:x)c[y]++;for(auto&q:c)for(int i=2;i<=q.second;i++)v/=i;r.push_back({x,(k-l)%2?-v:v});}return r;};
  map<P,int> li;for(int l=0;l<L;l++)li[t.lam[l]]=l;
  for(int i=0;i<L;i++){map<P,I> r;r[{}]=1;for(int k:t.lam[i]){map<P,I> s;for(auto&x:r)for(auto&y:pk(k)){P z=x.first;z.insert(z.end(),y.first.begin(),y.first.end());if(z.size()>3)continue;sort(z.rbegin(),z.rend());s[z]+=x.second*y.second;}r=s;}for(auto&x:r)t.B[i][li[x.first]]=x.second;}
  return t;}
// fast A (alpha<=3): memo DP on remaining mask, polynomial in (pairs j, triples i)
struct FA{vector<U> buf;vector<u32> stamp;u32 cur=0;vector<vector<u32>> byc;int n=0;
  void counts(int n_,const u32*a,vector<U>&N){n=n_;T3&t=t3(n);const int J=n/2+1,Iq=n/3+1,W=J*Iq;if(buf.size()<(size_t)W<<n){buf.assign((size_t)W<<n,0);stamp.assign(1u<<n,0);cur=0;}cur++;
    static thread_local vector<vector<u32>> lay;lay.resize(n+1);for(auto&x:lay)x.clear();u32 full=(1u<<n)-1; // process top-down by number of removed low vertex; layer index = lowest vertex
    auto put=[&](u32 m)->U*{U*q=&buf[(size_t)m*W];if(stamp[m]!=cur){stamp[m]=cur;memset(q,0,8*W);lay[m?__builtin_ctz(m):n].push_back(m);}return q;};
    put(full)[0]=1;
    for(int v=0;v<n;v++){for(size_t x=0;x<lay[v].size();x++){u32 m=lay[v][x];u32 r=m&(m-1);U src[W];memcpy(src,&buf[(size_t)m*W],8*W);U*q=put(r);for(int i=0;i<W;i++)q[i]+=src[i];
       u32 c=r&~a[v];for(u32 d=c;d;d&=d-1){int u=__builtin_ctz(d);u32 r2=r^(1u<<u);q=put(r2);for(int i=0;i<W-1;i++)q[i+1]+=src[i];
         for(u32 e=d&(d-1)&~a[u];e;e&=e-1){q=put(r2^(e&-e));for(int i=0;i+J<W;i++)q[i+J]+=src[i];}}}}
    U*q=put(0);N.assign(t.mu.size(),0);for(size_t k=0;k<t.mu.size();k++)N[k]=q[t.mu[k][2]*J+t.mu[k][1]];}
};
static void fin3(int n,const vector<U>&N,vector<I>&c,vector<U>*pos=nullptr){T3&t=t3(n);int L=t.lam.size();c.assign(L,0);if(pos)pos->assign(L,0);for(size_t i=0;i<N.size();i++)if(N[i])for(int l=0;l<L;l++){U z=N[i]*t.A[i][l];c[l]=(U)c[l]+z;if(pos&&(I)z>0)(*pos)[l]+=z;}}
static void fastB(int n,const u32*a,vector<I>&c){T3&t=t3(n);vector<I> w=wfun(n,a);int L=t.lam.size();vector<U> q(L,0);u32 F=(1u<<n)-1;auto srt=[&](int x,int y,int z){if(x<y)swap(x,y);if(y<z)swap(y,z);if(x<y)swap(x,y);return t.lidx[y][z];};
  q[t.lidx[0][0]]+=w[F];for(u32 A=1;A<F;A+=2){if(!w[A])continue;u32 r=F^A;int sa=__builtin_popcount(A),sr=n-sa;q[srt(sa,sr,0)]+=(U)w[A]*w[r];U tmp[33]={0};u32 lo=r&-r,r2=r^lo;for(u32 x=(r2-1)&r2;r2;x=(x-1)&r2){u32 B=x|lo;tmp[__builtin_popcount(B)]+=(U)w[B]*w[r^B];if(!x)break;}for(int s=1;s<sr;s++)if(tmp[s])q[srt(sa,s,sr-s)]+=w[A]*tmp[s];}
  vector<U> d(L,0);for(int i=0;i<L;i++)if(q[i])for(int l=0;l<L;l++)d[l]+=q[i]*t.B[i][l];c.assign(d.begin(),d.end());}

// general alpha method A by memo DP over remaining set (same quantity as typeCounts, faster)
struct GA{int n=0;vector<vector<vector<int>>> tr;vector<U> buf;vector<int> off;vector<u32> st;u32 cur=0;vector<vector<u32>> lay;int W=0;
 void counts(int n_,const u32*a,vector<U>&N){if(n!=n_){n=n_;W=tab(n).L.size();tr.assign(n+1,{});for(int m=0;m<n;m++){Tab&t=tab(m);tr[m].assign(n+1,{});for(int k=1;k+m<=n;k++){Tab&u=tab(m+k);for(auto&p:t.L){P q=p;q.push_back(k);sort(q.rbegin(),q.rend());tr[m][k].push_back(u.id[q]);}}}
    sz.clear();for(int m=0;m<=n;m++)sz.push_back(tab(m).L.size());buf.assign((size_t)W<<n,0);st.assign(1u<<n,0);cur=0;lay.assign(n+1,{});}
  cur++;for(auto&x:lay)x.clear();u32 F=(1u<<n)-1;auto put=[&](u32 m){U*q=&buf[(size_t)m*W];if(st[m]!=cur){st[m]=cur;memset(q,0,8*sz[n-__builtin_popcount(m)]);lay[m?__builtin_ctz(m):n].push_back(m);}return q;};put(F)[0]=1;
  vector<pair<int,U>> nz;for(int v=0;v<n;v++)for(size_t x=0;x<lay[v].size();x++){u32 m=lay[v][x],r=m&(m-1);int cov=n-__builtin_popcount(m);U*src=&buf[(size_t)m*W];nz.clear();for(int i=0;i<sz[cov];i++)if(src[i])nz.push_back({i,src[i]});
    auto rec=[&](auto&self,u32 rem,u32 cand,int s)->void{U*q=put(rem);auto&z=tr[cov][s];for(auto&e:nz)q[z[e.first]]+=e.second;while(cand){int u=__builtin_ctz(cand);cand&=cand-1;self(self,rem&~(1u<<u),cand&~a[u],s+1);}};rec(rec,r,r&~a[v],1);}
  U*q=put(0);N.assign(q,q+W);}
 vector<int> sz;};
