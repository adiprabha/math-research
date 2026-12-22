// Lemma localsum(b) with p=3 peelable pairs (needs 12 vertices: v1v2v3, e1,e2,e3, T).  Backtracking over B-graphs, vertex by vertex.
// usage: local3 dropClaw dropNet dropAlpha maxLeaves   (drop* = 1: hypothesis not imposed)
// order: 0,1,2 = v_i ; 3+2i,4+2i = e_i ; 9,10,11 = T.  Checks at leaves: for every u in T: covers >=1; T\u fails to commute with some e_j; sum over valid u of 1/k(u) >= 1
#include "core.h"
int dc,dn,da;ll mx;int inv=0; // inv=1: only configurations where T\{11} commutes with e1,e2,e3 (necessary for sum<1 when alpha<=3)
ll cnt[13],leaves=0,badcov=0,badcom=0,badsum=0,s1=0;bool stopAll=false;Graph g;
static bool B(int x,int y){return g.b[x]>>y&1;}
static bool tri(int a,int b,int c){return B(a,b)&&B(a,c)&&B(b,c);}
static bool com(int a,int b,int c,int d){return tri(a,b,c)||tri(a,b,d)||tri(a,c,d)||tri(b,c,d);}
static bool okv(int x){int n=x; // vertex x just added; check patterns containing x
  if(!da){for(int a=0;a<n;a++)if(B(x,a))for(int b=a+1;b<n;b++)if(B(x,b)&&B(a,b)&&(g.b[x]&g.b[a]&g.b[b]))return false;}
  g.n=n+1;
  if(!dc){for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(B(a,b)){ // claw containing x
        if(!B(x,a)&&!B(x,b)&&(g.b[a]&g.b[b]&~g.b[x]&((1u<<n)-1)))return false;               // x centre
        if(B(x,a)&&B(x,b)&&(((1u<<n)-1)&~g.b[x]&~g.b[a]&~g.b[b]&~(1u<<a)&~(1u<<b)))return false;}} // x leaf
  if(!dn&&n>=5&&hasNet(g))return false;
  return true;}
static void setN(int x,u32 S){g.b[x]=S;for(int i=0;i<x;i++){if(S>>i&1)g.b[i]|=1u<<x;else g.b[i]&=~(1u<<x);}
  for(int i=0;i<=x;i++)g.a[i]=((1u<<(x+1))-1)&~g.b[i]&~(1u<<i);}
static void clr(int x){for(int i=0;i<x;i++){g.b[i]&=~(1u<<x);g.a[i]&=~(1u<<x);}g.b[x]=g.a[x]=0;}
static void leaf(){leaves++;if(getenv("DUMP")){ // print graphs where, for some u in T, e0=T\u is under all e_i (commutes with none) and u is G-adjacent to all v_i
  for(int t=9;t<12;t++){int p=t==9?10:9,q=t==11?10:11;bool ok=true;for(int i=0;i<3;i++)if(com(p,q,3+2*i,4+2*i))ok=false;if(ok){printf("%d ",t);string s(1,char(63+12));int k=0,c=0;for(int j=1;j<12;j++)for(int i=0;i<j;i++){c=c*2+!B(i,j);if(++k%6==0){s+=char(63+c);c=0;}}puts(s.c_str());break;}}}
int sum6=0;bool bc=false,bm=false;
  for(int t=9;t<12;t++){int p=t==9?10:9,q=t==11?10:11;int surv=0;bool allc=true,vd=false;for(int i=0;i<3;i++){bool c=com(p,q,3+2*i,4+2*i);bool nb=B(t,i);if(c&&nb)surv++;if(!c)allc=false;if(!nb)vd=true;}
    if(surv==3)bc=true;if(allc)bm=true;if(vd&&!allc)sum6+=12/(1+surv);} // validity w.r.t. M={e1,e2,e3}, D={v1,v2,v3} 
  badcov+=bc;badcom+=bm;if(sum6<12){if(!badsum++){printf("WITNESS sum=%d/12 B-edges:",sum6);for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)if(B(i,j))printf(" %d-%d",i,j);
      printf("  hasClaw %d hasNet %d alpha %d\n",hasClaw(g),hasNet(g),alpha(g));}if(mx)stopAll=true;}
  if(sum6==12)s1++;}
static void rec(int x){if(stopAll)return;cnt[x]++;if(x==12){leaf();return;}
  u32 must=0;if(x<3)must=(1u<<x)-1;else if(x<9){int i=(x-3)/2;must=1u<<i;if((x-3)&1)must|=1u<<(x-1);}else for(int y=9;y<x;y++)must|=1u<<y;
  u32 fr=((1u<<x)-1)&~must;for(u32 S=fr;;S=(S-1)&fr){u32 nb=S|must;bool ok=true;
    if(x>=3&&x<9&&((x-3)&1)&&(nb&((1u<<(x-1))-1))>(g.b[x-1]&((1u<<(x-1))-1)))ok=false;   // names inside e_i are free
    if((x==10||(x==11&&!inv))&&(nb&511)>(g.b[x-1]&511))ok=false;                                             // names inside T are free
    if(ok){setN(x,nb);if(okv(x)){bool c=true;if(x<9&&x>=5&&((x-3)&1))for(int j=0;j<(x-3)/2;j++)if(!com(x-1,x,3+2*j,4+2*j))c=false;if(inv&&x==10)for(int j=0;j<3;j++)if(!com(9,10,3+2*j,4+2*j))c=false;if(c)rec(x+1);}clr(x);}
    if(!S||stopAll)break;}}
int main(int c,char**v){dc=atoi(v[1]);dn=atoi(v[2]);da=atoi(v[3]);mx=atoi(v[4]);if(c>5)inv=atoi(v[5]);setvbuf(stdout,0,_IOLBF,0);memset(&g,0,sizeof g);rec(0);
 printf("drop claw/net/alpha=%d%d%d nodes per level:",dc,dn,da);for(int i=0;i<13;i++)printf(" %lld",cnt[i]);printf("\nleaves(12-vertex configs) %lld; some u covers nothing %lld; some T\\u commutes with all e_i %lld; sum<1 %lld; sum==1 %lld\n",leaves,badcov,badcom,badsum,s1);}
