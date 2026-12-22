// cores lev.bin n : print g6 of true-twin-free alpha==3 graphs ; tag P if proper circular-arc unknown
#include "ecore.h"
int main(int c,char**v){int n=atoi(v[2]);FILE*f=fopen(v[1],"rb");K k;while(fread(&k,16,1,f)==1){u32 a[32];unpack(n,k,a);bool tw=false;for(int i=0;i<n&&!tw;i++)for(int j=0;j<i;j++)if((a[i]>>j&1)&&(a[i]|1u<<i)==(a[j]|1u<<j)){tw=true;break;}if(!tw&&alphaOf(n,a)==3)puts(g6(n,a).c_str());}}
