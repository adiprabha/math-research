// ext m cap seed out : tight family F(p), p partition of m-1 (>=2 parts), n=2m: G = 0-1-Q, Q=U Q_i, R=U R_i cliques (|Q_i|=|R_i|=p_i), Q_i~R_j iff i!=j  (c_(m,m)=0 exactly).
// evaluates all CN-free graphs at 1 and 2 vertex extensions (2nd level capped by random sampling) and all <=2-edge edits.
#define MAXN 32
#include "nauty.h"
#include "ecore.h"
static K canonK(int n,const u32*adj){static DEFAULTOPTIONS_GRAPH(opt);statsblk st;graph g[32],c[32];int lab[32],ptn[32],orb[32];opt.getcanon=TRUE;for(int i=0;i<n;i++){g[i]=0;for(int j=0;j<n;j++)if(adj[i]>>j&1)g[i]|=bit[j];}densenauty(g,lab,ptn,orb,&opt,&st,1,n,c);uint64_t h1=1,h2=7;for(int i=0;i<n;i++){h1=(h1^c[i])*0x9E3779B97F4A7C15ull;h1^=h1>>29;h2=(h2+c[i])*0xD6E8FEB86659FD93ull;h2^=h2>>31;}return ((K)h1<<64)|h2;}
#define GENLIB
static int NET=1;struct C{u32 in,out;};
template<class F> void extend(int m,const u32*a,F f){ // m = parent size
  vector<C> cs[32]; auto add=[&](u32 in,u32 out){cs[31-__builtin_clz(in|out)].push_back({in,out});};
  auto A=[&](int i,int j){return a[i]>>j&1;};
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!A(i,j)){for(int k=j+1;k<m;k++)if(!A(i,k)&&!A(j,k))add(1u<<i|1u<<j|1u<<k,0);
     for(int u=0;u<m;u++)if(A(u,i)&&A(u,j))add(1u<<u,1u<<i|1u<<j);}
  if(NET)for(int b=0;b<m;b++)for(int c=b+1;c<m;c++)if(A(b,c))for(int p=0;p<m;p++)if(p!=c&&A(p,b)&&!A(p,c))for(int q=0;q<m;q++)if(q!=b&&A(q,c)&&!A(q,b)&&q!=p&&!A(p,q))
    for(int x=0;x<m;x++){if(x==b||x==c||x==p||x==q||A(x,p)||A(x,q))continue; u32 B=1u<<b|1u<<c,P=1u<<p|1u<<q;
      if(A(x,b)&&A(x,c))add(1u<<x,B|P); else if(!A(x,b)&&!A(x,c))add(B|1u<<x,P);}
  function<void(int,u32)> rec=[&](int i,u32 N){ if(i==m){if(N)f(N);return;}
    for(int v=0;v<2;v++){u32 M=N|(u32)v<<i;bool ok=true;for(auto&c:cs[i])if((M&c.in)==c.in&&!(M&c.out)){ok=false;break;}if(ok)rec(i+1,M);}};
  rec(0,0);}

static bool okCN(int n,const u32*a){for(int v=0;v<n;v++)for(u32 p=a[v];p;p&=p-1){int x=__builtin_ctz(p);for(u32 q=p&(p-1)&~a[x];q;q&=q-1){int y=__builtin_ctz(q);if(q&(q-1)&~a[y])return false;}}
 for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(a[x]>>y&1)for(int z=y+1;z<n;z++)if((a[x]>>z&1)&&(a[y]>>z&1)){u32 X=a[x]&~a[y]&~a[z],Y=a[y]&~a[x]&~a[z],Z=a[z]&~a[x]&~a[y];for(u32 s=X;s;s&=s-1)for(u32 t=Y&~a[__builtin_ctz(s)];t;t&=t-1)if(Z&~a[__builtin_ctz(s)]&~a[__builtin_ctz(t)])return false;}return true;}
struct H{size_t operator()(K k)const{return (uint64_t)k;}};static unordered_set<K,H> seen;static FA fa;static map<string,array<long,4>> ST;static map<double,string> best;static FILE*o;
static bool eval(const string&tag,int n,const u32*a){if(!seen.insert(canonK(n,a)).second)return false;auto&s=ST[tag];s[0]++;if(alphaOf(n,a)!=3)return true;s[1]++;vector<U> N,ps;vector<I> x;fa.counts(n,a,N);fin3(n,N,x,&ps);T3&t=t3(n);bool z=false;for(size_t i=0;i<x.size();i++){const P&l=t.lam[i];if(x[i]<0){s[2]++;fprintf(o,"NEGATIVE %s %s %ld\n",g6(n,a).c_str(),pstr(l).c_str(),x[i]);printf("NEGATIVE\n");fflush(0);}
   if(l.size()==2&&l[0]-l[1]<=1&&ps[i]){double r=(double)x[i]/ps[i];if(!x[i])z=true;else if(best.size()<12||r<best.rbegin()->first){best[r]=tag+" "+g6(n,a)+" "+pstr(l)+" c="+to_string(x[i]);if(best.size()>12)best.erase(prev(best.end()));}}}if(z){s[3]++;if(s[3]<=15)fprintf(o,"zero-balanced %s %s\n",tag.c_str(),g6(n,a).c_str());}return true;}
int main(int c,char**v){int m=atoi(v[1]);long cap=atol(v[2]);mt19937_64 R(atol(v[3]));o=fopen(v[4],"w");for(auto&p:parts(m-1)){if(p.size()<2)continue;int n=2*m;u32 a[32]={0};vector<int> cl(n),side(n);int q=2;for(size_t i=0;i<p.size();i++)for(int s=0;s<2;s++)for(int k=0;k<p[i];k++){cl[q]=i;side[q++]=s;}auto e=[&](int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;};e(0,1);for(int i=2;i<n;i++){if(!side[i])e(1,i);for(int j=2;j<i;j++)if(side[i]==side[j]||cl[i]!=cl[j])e(i,j);}
  if(!okCN(n,a)){puts("family member not CN-free?");return 1;}T3&t=t3(n);vector<U> N;vector<I> x;fa.counts(n,a,N);fin3(n,N,x);if(x[t.lidx[m][0]]!=0){puts("not tight?");return 1;}eval("base",n,a);
  for(int i=0;i<n;i++)for(int j=0;j<i;j++){u32 b[32];memcpy(b,a,sizeof b);b[i]^=1u<<j;b[j]^=1u<<i;if(okCN(n,b))eval("edit1",n,b);for(int k=0;k<=i;k++)for(int l=0;l<k;l++){if(k==i&&l>=j)break;u32 d[32];memcpy(d,b,sizeof d);d[k]^=1u<<l;d[l]^=1u<<k;if(okCN(n,d))eval("edit2",n,d);}}
  vector<array<u32,32>> ch;auto run=[&](const u32*g,int k,const char*tag,bool keep){extend(k,g,[&](u32 S){if(!keep&&(long)(R()%1000000)>=cap)return;array<u32,32> b{};for(int i=0;i<k;i++)b[i]=g[i]|((S>>i&1)<<k);b[k]=S;if(eval(tag,k+1,b.data())&&keep)ch.push_back(b);});};
  if(n+2>20)continue;run(a,n,"ext1",true);for(auto&b:ch)run(b.data(),n+1,"ext2",false);}
 fprintf(o,"DONE m=%d\n",m);for(auto&s:ST)fprintf(o,"%s distinct=%ld alpha3=%ld neg=%ld zero_balanced=%ld\n",s.first.c_str(),s.second[0],s.second[1],s.second[2],s.second[3]);for(auto&b:best)fprintf(o,"  %.6f %s\n",b.first,b.second.c_str());}
