#include "xg.h"
int main(){string s;while(getline(cin,s)){G g=parse6(s);printf("%s",s.c_str());for(auto&p:XG(g))printf(" %lx:%ld",p.first,(long)p.second);puts("");}}
