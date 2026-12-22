#include "common.h"
int main(){string s;map<int,array<int,3>>m;while(getline(cin,s)){G g=parse6(s);auto&x=m[g.n];x[0]++;if(clawfree(g)&&netfree(g)){x[1]++;x[2]+=alphaof(g)>=4;}}for(auto&x:m)printf("n=%d connected %d, claw&net-free %d, alpha>=4 %d\n",x.first,x.second[0],x.second[1],x.second[2]);}
