#include "gtools.h"
/* reject if a claw uses the last vertex (class hereditary, geng adds vertices last) */
int clawprune(graph*g,int n,int maxn){int v=n-1,x,y,z,u;graph N=g[v];
 #define A(i,j) ((g[i]&bit[j])!=0)
 for(x=0;x<v;x++)if(A(v,x))for(y=x+1;y<v;y++)if(A(v,y)&&!A(x,y))for(z=y+1;z<v;z++)if(A(v,z)&&!A(x,z)&&!A(y,z))return 1;
 for(u=0;u<v;u++)if(A(v,u))for(x=0;x<v;x++)if(A(u,x)&&!A(v,x))for(y=x+1;y<v;y++)if(A(u,y)&&!A(v,y)&&!A(x,y))return 1;
 return 0;}
