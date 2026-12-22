// independent filter: reads g6, own parser, brute force over all 4-/6-/4-subsets by definition; counts connected claw/net-free alpha>=4; prints them
#include <cstdio>
#include <cstring>
#include <algorithm>
int main(){char l[256];while(fgets(l,256,stdin)){int n=l[0]-63,k=0;bool a[16][16]={{0}};for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)a[i][j]=a[j][i]=((l[1+k/6]-63)>>(5-k%6))&1;
 bool ok=false;auto deg=[&](int*S,int m,int*d){int e=0;for(int i=0;i<m;i++){d[i]=0;for(int j=0;j<m;j++)d[i]+=a[S[i]][S[j]];e+=d[i];}return e/2;};
 bool al=false,bad=false;for(int p=0;p<n&&!bad;p++)for(int q=p+1;q<n&&!bad;q++)for(int r=q+1;r<n&&!bad;r++)for(int s=r+1;s<n;s++){int S[4]={p,q,r,s},d[4];int e=deg(S,4,d);if(!e)al=true;if(e==3&&*std::max_element(d,d+4)==3){bad=true;break;}}
 if(bad||!al)continue;
 int S[6],d[6];for(int m=0;m<(1<<n)&&!bad;m++)if(__builtin_popcount(m)==6){int t=0;for(int i=0;i<n;i++)if(m>>i&1)S[t++]=i;if(deg(S,6,d)!=6)continue;int c1=0,c3=0;for(int i=0;i<6;i++){c1+=d[i]==1;c3+=d[i]==3;}if(c1!=3||c3!=3)continue;
  // degree sequence 3,3,3,1,1,1 with 6 edges: net iff the three degree-3 vertices are pairwise adjacent
  int T[3],q=0;for(int i=0;i<6;i++)if(d[i]==3)T[q++]=S[i];if(a[T[0]][T[1]]&&a[T[0]][T[2]]&&a[T[1]][T[2]])bad=true;}
 if(bad)continue;fputs(l,stdout);}}
