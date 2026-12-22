#include "common.h"
int main(int c,char**v){string s;long tot=0,a4=0,np=0,nohp=0,crossings=0,failcl=0,pcafail=0; int amin=atoi(v[1]);
 while(cin>>s){G g=dec(s);tot++;if(alpha(g)<amin)continue;a4++;bool P=pca(g);np+=!P;int n=g.n;bool ok=false,f=false;
  for(int a=0;a<n;a++)for(int x=a+1;x<n;x++)if(g.e(a,x))for(int b=0;b<n;b++)if(b!=x&&b!=a&&g.e(a,b)&&!g.e(b,x))for(int y=0;y<n;y++)if(y!=a&&y!=x&&y!=b&&g.e(b,y)&&g.e(x,y)&&!g.e(a,y)){
   U A=1u<<a|1u<<x,B=1u<<b|1u<<y;crossings++;if(closure(g,A,B))ok=true;else{failcl++;f=true;}}
  if(!P&&!ok){nohp++;if(nohp<4)printf("NOHP %s\n",s.c_str());}
  if(!P&&f){pcafail++;if(pcafail<4)printf("nonPCA with failing closure %s\n",s.c_str());}
  if(!P&&np<4)printf("NONPCA %s\n",s.c_str());
 }
 printf("tot %ld alpha>=%d %ld nonPCA %ld; nonPCA without hompair %ld; nonPCA with a failing crossing %ld\n",tot,amin,a4,np,nohp,pcafail);}
