// big n parentfile outfile width [emin emax] : streaming exhaustive level n (alpha>=3 connected CN-free) by edge-count windows: generate, dedupe, evaluate all c_lambda (method A). resumable: windows logged as they finish
#define MAXN 32
#include "nauty.h"
#include "ecore.h"
static int NET=1;struct C{u32 in,out;};
static int LO=1,HI=99;
template<class F> void extend(int m,const u32*a,F f){ // m = parent size
  vector<C> cs[32]; auto add=[&](u32 in,u32 out){cs[31-__builtin_clz(in|out)].push_back({in,out});};
  auto A=[&](int i,int j){return a[i]>>j&1;};
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!A(i,j)){for(int k=j+1;k<m;k++)if(!A(i,k)&&!A(j,k))add(1u<<i|1u<<j|1u<<k,0);
     for(int u=0;u<m;u++)if(A(u,i)&&A(u,j))add(1u<<u,1u<<i|1u<<j);}
  if(NET)for(int b=0;b<m;b++)for(int c=b+1;c<m;c++)if(A(b,c))for(int p=0;p<m;p++)if(p!=c&&A(p,b)&&!A(p,c))for(int q=0;q<m;q++)if(q!=b&&A(q,c)&&!A(q,b)&&q!=p&&!A(p,q))
    for(int x=0;x<m;x++){if(x==b||x==c||x==p||x==q||A(x,p)||A(x,q))continue; u32 B=1u<<b|1u<<c,P=1u<<p|1u<<q;
      if(A(x,b)&&A(x,c))add(1u<<x,B|P); else if(!A(x,b)&&!A(x,c))add(B|1u<<x,P);}
  function<void(int,u32)> rec=[&](int i,u32 N){ int pc=__builtin_popcount(N);if(pc>HI||pc+m-i<LO)return;if(i==m){if(N)f(N);return;}
    for(int v=0;v<2;v++){u32 M=N|(u32)v<<i;bool ok=true;for(auto&c:cs[i])if((M&c.in)==c.in&&!(M&c.out)){ok=false;break;}if(ok)rec(i+1,M);}};
  rec(0,0);}

struct H{size_t operator()(K k)const{uint64_t a=k,b=k>>64;a^=b*0x9E3779B97F4A7C15ull;a^=a>>32;a*=0xD6E8FEB86659FD93ull;a^=a>>32;return a;}};
static K canon(int n,const u32*adj){static DEFAULTOPTIONS_GRAPH(opt);statsblk st;graph g[32],c[32];int lab[32],ptn[32],orb[32];opt.getcanon=TRUE;for(int i=0;i<n;i++){g[i]=0;for(int j=0;j<n;j++)if(adj[i]>>j&1)g[i]|=bit[j];}densenauty(g,lab,ptn,orb,&opt,&st,1,n,c);K k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){k<<=1;if(c[i]&bit[j])k|=1;}return k;}
int main(int c,char**v){int n=atoi(v[1]),W=atoi(v[4]);int lo=c>5?atoi(v[5]):n-1,hi=c>6?atoi(v[6]):n*(n-1)/2;vector<vector<K>> par(n*n);{FILE*f=fopen(v[2],"rb");K b[4096];size_t r;while((r=fread(b,16,4096,f)))for(size_t i=0;i<r;i++)par[__builtin_popcountll((uint64_t)b[i])+__builtin_popcountll((uint64_t)(b[i]>>64))].push_back(b[i]);}
 FILE*o=fopen(v[3],"a");T3&t=t3(n);tab(n);FA fa;GA ga;vector<U> N,ps;vector<I> x;long tot=0,neg=0;
 for(int e0=lo;e0<=hi;e0+=W){int e1=min(hi,e0+W-1);unordered_set<K,H> S;auto ins=[&](const u32*b){S.insert(canon(n,b));};
  for(int s=-1;s<n-3;s++){if(s==0)continue;u32 b[32]={0};auto e=[&](int i,int j){b[i]|=1u<<j;b[j]|=1u<<i;};int ec;if(s<0){for(int i=0;i+1<n;i++)e(i,i+1);ec=n-1;}else{if(s+1>=n-2)continue;for(int i=0;i+1<n-1;i++)e(i,i+1);e(s,n-1);e(s+1,n-1);ec=n;}if(ec>=e0&&ec<=e1)ins(b);}
  for(int pe=max(0,e0-(n-1));pe<=e1-1;pe++)for(K k:par[pe]){u32 a[32];unpack(n-1,k,a);LO=max(1,e0-pe);HI=e1-pe;extend(n-1,a,[&](u32 X){u32 b[32];for(int i=0;i<n-1;i++)b[i]=a[i]|((X>>i&1)<<(n-1));b[n-1]=X;ins(b);});}
  map<int,long> al;long ng=0,tz=0;for(K k:S){u32 a[32];unpack(n,k,a);int A=alphaOf(n,a);al[A]++;if(A==3){fa.counts(n,a,N);fin3(n,N,x);}else{ga.counts(n,a,N);x=finishA(n,N);}bool g=false;for(I z:x)g|=z<0;if(g){ng++;fprintf(o,"NEGATIVE %s\n",g6(n,a).c_str());fflush(o);}}
  tot+=S.size();neg+=ng;fprintf(o,"window edges %d-%d graphs=%zu negative=%ld cum=%ld cumneg=%ld cpu=%.0fs alpha:",e0,e1,S.size(),ng,tot,neg,(double)clock()/CLOCKS_PER_SEC);for(auto&q:al)fprintf(o," %d:%ld",q.first,q.second);fputs("\n",o);fflush(o);}
 fprintf(o,"DONE n=%d edges %d-%d graphs=%ld negative=%ld\n",n,lo,hi,tot,neg);fclose(o);}
