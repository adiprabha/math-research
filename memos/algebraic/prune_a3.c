/* PRUNE for geng: reject if the new last vertex n-1 creates an induced claw or net (hereditary) */
#include "gtools.h"
#define AD(i,j) ((g[i] & bit[j])!=0)
int prune_a3(graph *g,int n,int maxn){
 int v=n-1,i,j,k,p,q,r,x,y,z; 
 if(n<4) return 0;
 /* stable 4-sets containing v */
 for(i=0;i<v;i++)if(!AD(i,v))for(j=i+1;j<v;j++)if(!AD(j,v)&&!AD(i,j))for(k=j+1;k<v;k++)if(!AD(k,v)&&!AD(i,k)&&!AD(j,k)) return 1;
 /* claws containing v */
 for(i=0;i<n;i++)for(j=i+1;j<n;j++)if(!AD(i,j))for(k=j+1;k<n;k++)if(!AD(i,k)&&!AD(j,k)){
   if(k==v){ if(g[i]&g[j]&g[k]) return 1; }
   else if(AD(i,v)&&AD(j,v)&&AD(k,v)) return 1; }
 if(n<6) return 0;
 for(x=0;x<n;x++)for(y=x+1;y<n;y++)if(AD(x,y))for(z=y+1;z<n;z++)if(AD(x,z)&&AD(y,z)){
  setword X=g[x]&~(g[y]|g[z]|bit[y]|bit[z]),Y=g[y]&~(g[x]|g[z]|bit[x]|bit[z]),Z=g[z]&~(g[x]|g[y]|bit[x]|bit[y]);
  if(!X||!Y||!Z) continue;
  for(p=0;p<n;p++)if(X&bit[p])for(q=0;q<n;q++)if((Y&bit[q])&&!AD(p,q)) if(Z&~g[p]&~g[q]) return 1; }
 return 0; }
