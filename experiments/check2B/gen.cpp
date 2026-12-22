// gen fam N : connected claw-free net-free graphs n<=N (vertex extension) -> fam_n.g6 ; gen pca N : all PCA graphs via endpoint words -> pca_n.g6
#include "common.h"
int main(int c,char**v){string m=v[1];int N=atoi(v[2]);
 if(m=="fam"){vector<G>cur;G g;g.n=1;cur={g};for(int n=1;;n++){ofstream f("fam_"+to_string(n)+".g6");size_t a4=0;for(auto&h:cur){f<<to6(h)<<"\n";a4+=alphaof(h)>=4;}printf("fam n=%d total=%zu alpha>=4: %zu\n",n,cur.size(),a4);fflush(stdout);if(n==N)break;
  unordered_set<K,KH>S;vector<G>nx;for(auto&h:cur)for(u32 s=1;s<(1u<<n);s++){
   // quick claw test at new vertex and at its neighbours
   bool ok=true;FOR(x,s){u32 M=s&~h.a[x]&~(1u<<x);FOR(y,M)if(M&~h.a[y]&~(1u<<y)){ok=false;break;}if(!ok)break;u32 Q=h.a[x]&~s;FOR(y,Q)if(Q&~h.a[y]&~(1u<<y)){ok=false;break;}if(!ok)break;}if(!ok)continue;
   G k=h;k.n=n+1;FOR(x,s)k.add(x,n);if(!netfree(k))continue;G q=canonG(k);if(S.insert(keyof(q)).second)nx.push_back(q);}
  cur.swap(nx);}}
 else for(int n=0;n<=N;n++){unordered_set<K,KH>S;ofstream f("pca_"+to_string(n)+".g6");if(n==0){f<<"?\n";continue;}
  u64 models=0;int W=2*n;for(u32 w=1;w<(1u<<W);w+=2)if(PC(w)==n){vector<int>L,R;for(int i=0;i<W;i++)(w>>i&1?L:R).push_back(i);
   for(int k=0;k<2*n;k++){ // r_i = (i+k)-th right endpoint in the lifted order
     vector<int>r(n);bool ok=true;for(int i=0;i<n&&ok;i++){r[i]=R[(i+k)%n]+W*((i+k)/n);if(!(r[i]>L[i]&&r[i]<L[i]+W))ok=false;}if(!ok)continue;models++;
     vector<u64>B(n,0);for(int i=0;i<n;i++)for(int p=2*L[i];p<=2*r[i];p++)B[i]|=1ull<<(p%(2*W));
     G g;g.n=n;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){if(!(B[i]&~B[j])){puts("CONTAINMENT");return 1;}if(B[i]&B[j])g.a[i]|=1u<<j;}
     G q=canonG(g);if(S.insert(keyof(q)).second)f<<to6(q)<<"\n";}}
  printf("pca n=%d models=%lu graphs=%zu\n",n,models,S.size());fflush(stdout);}
}
