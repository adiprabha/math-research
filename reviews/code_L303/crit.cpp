#include "common.h"
// connected graphs from stdin: PCA by orientation vs (6)-freeness; prints PCA graphs to stderr file for cross-check
bool sub(const G&g,const G&h,int k,int*m,U used){if(k==h.n)return true;for(int v=0;v<g.n;v++)if(!(used>>v&1)){bool ok=true;for(int i=0;i<k&&ok;i++)ok=g.e(m[i],v)==h.e(i,k);if(ok){m[k]=v;if(sub(g,h,k+1,m,used|1u<<v))return true;}}return false;}
G mk(int n,vector<pair<int,int>>e){G g;g.n=n;memset(g.a,0,sizeof g.a);for(auto[i,j]:e){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}return g;}
bool has(const G&g,const G&h){int m[16];return sub(g,h,0,m,0);}
int main(int c,char**v){ofstream o(v[1]);G S3=mk(6,{{0,1},{1,2},{0,2},{3,1},{3,2},{4,0},{4,2},{5,0},{5,1}}),W4=mk(5,{{0,1},{1,2},{2,3},{3,0},{4,0},{4,1},{4,2},{4,3}}),W5=mk(6,{{0,1},{1,2},{2,3},{3,4},{4,0},{5,0},{5,1},{5,2},{5,3},{5,4}}),PR=mk(6,{{0,1},{1,2},{0,2},{3,4},{4,5},{3,5},{0,3},{1,4},{2,5}}),C4K=mk(5,{{0,1},{1,2},{2,3},{3,0}});
 long n=0,fr=0,p=0,b=0;G g;while(rd(g)){n++;bool P=pca(g);if(P){p++;o<<wr(g)<<"\n";}
 if(claw(g)||net(g)||has(g,S3)||has(g,W4)||has(g,W5)||has(g,PR)||has(g,C4K))continue;fr++;if(!P){b++;puts(wr(g).c_str());}}
 printf("connected %ld, (6)-free %ld, PCA %ld, (6)-free-not-PCA %ld\n",n,fr,p,b);}
