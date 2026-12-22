#include "common.h"
int main(){string s; long c=0; while(getline(cin,s)){G g=rd(s); if(clawfree(g)&&netfree(g)&&alpha3(g))c++;} printf("%ld\n",c);}
