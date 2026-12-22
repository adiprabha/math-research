#include "common.h"
int main(){string s;long t=0,np=0,pr=0,tf=0,tfw=0,w5c=0,prw=0,noc4k1=0;map<string,array<long,2>>tab;vector<string>ex,exn;bool viol=false;map<string,long>vv;
 while(cin>>s){G g=dec(s);if(alpha(g)!=3)continue;t++;int n=g.n;
  // class table
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(!g.e(a,b))for(int c=b+1;c<n;c++)if(!g.e(a,c)&&!g.e(b,c)){int S[3]={a,b,c};vector<int>T(n);for(int x=0;x<n;x++){for(int i=0;i<3;i++)if(x==S[i]||g.e(x,S[i]))T[x]|=1<<i;if(x==a||x==b||x==c)T[x]=0;}
    for(int x=0;x<n;x++)if(T[x])for(int y=x+1;y<n;y++)if(T[y]){int p=__builtin_popcount(T[x]),q=__builtin_popcount(T[y]);string k=p==1&&q==1?(T[x]==T[y]?"Vi-Vi":"Vi-Vj"):p==2&&q==2?(T[x]==T[y]?"Wij-Wij":"Wij-Wik"):((T[x]&T[y])?"Vi-Wij":"Vi-Wjk");tab[k][g.e(x,y)]++;}
    for(int x=0;x<n;x++)if(__builtin_popcount(T[x])==1){int h=0;for(int y=0;y<n;y++)if(g.e(x,y)&&__builtin_popcount(T[y])==1&&T[y]!=T[x])h|=T[y];if(__builtin_popcount(h)>1)vv["free vertex in two wings"]++;}
  }
  if(pca(g))continue;np++;
  bool w=false;for(int v=0;v<n&&!w;v++){U N=g.a[v];/*odd cycle in complement of N(v)*/vector<int>col(n,-1);for(int x=0;x<n&&!w;x++)if(N>>x&1&&col[x]<0){vector<int>st={x};col[x]=0;while(!st.empty()&&!w){int y=st.back();st.pop_back();for(int z=0;z<n;z++)if(z!=y&&(N>>z&1)&&!g.e(y,z)){if(col[z]<0)col[z]=!col[y],st.push_back(z);else if(col[z]==col[y])w=true;}}}}
  bool hp=false,dis=false;for(int a=0;a<n&&!hp;a++)for(int x=0;x<n&&!hp;x++)if(g.e(a,x))for(int b=0;b<n&&!hp;b++)if(b!=x&&b!=a&&g.e(a,b)&&!g.e(b,x))for(int y=0;y<n;y++)if(y!=a&&y!=x&&y!=b&&g.e(b,y)&&g.e(x,y)&&!g.e(a,y)){U A=1u<<a|1u<<x,B=1u<<b|1u<<y;if(((g.a[a]|g.a[b]|g.a[x]|g.a[y])!=full(g)))dis=true;if(closure(g,A,B)){hp=true;break;}}
  if(hp)continue;pr++;prw+=w;bool tw=false;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(g.e(a,b)&&(g.a[a]|1u<<a)==(g.a[b]|1u<<b))tw=true;
  if(!dis)noc4k1++;
  if(!tw){tf++;tfw+=w;if(!w&&exn.size()<6)exn.push_back(s);if(ex.size()<6)ex.push_back(s);}}
 printf("alpha3 %ld nonPCA %ld prime(nonPCA,no crossing hompair) %ld (irregular vertex:%ld) twinfree prime %ld (irregular:%ld)\n",t,np,pr,prw,tf,tfw);
 for(auto&k:tab)printf("  %s nonadj %ld adj %ld\n",k.first.c_str(),k.second[0],k.second[1]);for(auto&k:vv)printf("  %s %ld\n",k.first.c_str(),k.second);
 for(auto&x:ex)printf(" ex %s",x.c_str());puts("");for(auto&x:exn)printf(" quasi-line ex %s",x.c_str());puts("");}
