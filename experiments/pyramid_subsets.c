// Exact pyramid numbers U(S) = |S|*T(G[S]) for ALL vertex subsets S of a graph with n <= 30 vertices,
// and exact two-part sums N_b(S) = sum_{S' subset S, |S'|=b} U(S') U(S \ S')   (L3/L4):
//     (1+[a=b]) c_(a,b)(G[S]) = N_b(S) - U(S),  a = |S|-b.
// Usage: pyramid_subsets edges.txt mode seed maxsamples      (mode: full | sample)
// Output lines: "S <hexmask> k U_hi U_lo" then "b <b> hh mid lo_hi lo_lo" (128-bit accumulators as hi:lo uint64 pairs);
// exact value = hh*2^128 + mid*2^64 + lo_hi*2^64 + lo_lo  where each printed accumulator is a 128-bit integer.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128;
static void p128(u128 x){ printf(" %llu %llu", (unsigned long long)(x>>64), (unsigned long long)x); }
int n; uint32_t adj[32]; uint32_t st[100000]; int ssz[100000]; int ns=0;
static void rec(int start, uint32_t mask, int size, uint32_t forb){
  for(int v=start; v<n; v++) if(!((forb>>v)&1)){ uint32_t m = mask|(1u<<v); st[ns]=m; ssz[ns]=size+1; ns++; rec(v+1,m,size+1,forb|adj[v]); } }
static u128 *U;
static uint64_t rs;
static uint64_t rnd(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }
static void twopart(uint32_t S){
  int k = __builtin_popcount(S);
  static u128 hh[32], mid[32], loh[32], lol[32];
  for(int b=0;b<=k;b++) hh[b]=mid[b]=loh[b]=lol[b]=0;
  printf("S %x %d", S, k); p128(U[S]); printf("\n");
  for(uint32_t sub=(S-1)&S; sub; sub=(sub-1)&S){
    int b = __builtin_popcount(sub); if(2*b>k) continue;
    u128 x=U[sub], y=U[S^sub];
    uint64_t x1=(uint64_t)(x>>64), x0=(uint64_t)x, y1=(uint64_t)(y>>64), y0=(uint64_t)y;
    hh[b] += (u128)x1*y1; mid[b] += (u128)x1*y0; mid[b] += (u128)x0*y1;
    u128 l=(u128)x0*y0; loh[b] += (uint64_t)(l>>64); lol[b] += (uint64_t)l;
  }
  for(int b=1;2*b<=k;b++){ printf("b %d", b); p128(hh[b]); p128(mid[b]); p128(loh[b]); p128(lol[b]); printf("\n"); }
}
int main(int argc, char**argv){
  FILE*f=fopen(argv[1],"r"); int m; if(fscanf(f,"%d %d",&n,&m)!=2) return 1;
  for(int i=0;i<m;i++){ int u,v; if(fscanf(f,"%d %d",&u,&v)!=2) return 1; adj[u]|=1u<<v; adj[v]|=1u<<u; }
  rec(0,0,0,0);
  fprintf(stderr,"n=%d stable sets=%d\n",n,ns);
  size_t N=(size_t)1<<n; U=malloc(N*sizeof(u128)); if(!U){fprintf(stderr,"oom\n");return 1;}
  U[0]=0;
  for(size_t S=1;S<N;S++){
    i128 tot=0;
    for(int j=0;j<ns;j++){ uint32_t t=st[j]; if((t&S)==t){ i128 val = (t==S)? (i128)ssz[j] : (i128)U[S^t]; if(ssz[j]&1) tot+=val; else tot-=val; } }
    if(tot<0){fprintf(stderr,"negative U at %zx\n",S);return 2;}
    U[S]=(u128)tot;
  }
  fprintf(stderr,"table done\n");
  uint32_t full=(uint32_t)(N-1);
  if(argv[2][0]=='f'){ twopart(full); return 0; }
  rs = strtoull(argv[3],0,10)*0x9E3779B97F4A7C15ULL+1; long maxs=atol(argv[4]);
  for(int k=n;k>=4;k--){
    long cnt = (k>=29)?1: (1L<<(29-k)); if(cnt>maxs) cnt=maxs; if(k==n) cnt=1;
    for(long c=0;c<cnt;c++){
      uint32_t S=full; int sz=n;
      while(sz>k){ int v=rnd()%n; if((S>>v)&1){ S^=1u<<v; sz--; } }
      twopart(S);
    }
  }
  return 0;
}
