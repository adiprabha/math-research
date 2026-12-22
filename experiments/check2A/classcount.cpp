#include "core.h"
// filter: prints graphs of class; argv[1]= "in" (class) or "one" (exactly one hypothesis violated,alpha==4 if alpha)
int main(int c,char**v){string s;string m=v[1];while(cin>>s){Graph g=parse(s);
 if(m=="in"){if(hasClaw(g))continue;if(hasNet(g))continue;if(alpha(g)<=3)puts(s.c_str());}
 else{int a=alpha(g);int k=hasClaw(g)+hasNet(g)+(a>3);if(k==1&&a<=4)puts(s.c_str());}}}
