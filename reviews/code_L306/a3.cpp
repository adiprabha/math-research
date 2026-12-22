#include "com.h"
int main(){string s;ll c=0;while(getline(cin,s)){G g=rd(s);c+=alphaS(g,(1u<<g.n)-1)==3;}printf("%lld\n",c);}
