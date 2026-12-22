#include "ecore.h"
#include "pca.h"
int main(int c,char**v){int n=atoi(v[2]);FILE*f=fopen(v[1],"rb"),*o=fopen(v[3],"w");K k;map<int,array<long,3>> C;while(fread(&k,16,1,f)==1){u32 a[32];unpack(n,k,a);int al=alphaOf(n,a);auto&x=C[al];x[0]++;if(isPCA(n,a))continue;x[1]++;bool tw=false;for(int i=0;i<n&&!tw;i++)for(int j=0;j<i;j++)if((a[i]>>j&1)&&(a[i]|1u<<i)==(a[j]|1u<<j)){tw=true;break;}if(!tw){x[2]++;fprintf(o,"%s\n",g6(n,a).c_str());}}
 for(auto&x:C)printf("n=%d alpha=%d total=%ld nonPCA=%ld nonPCA_twinfree=%ld\n",n,x.first,x.second[0],x.second[1],x.second[2]);}
