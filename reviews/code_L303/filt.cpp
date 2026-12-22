#include "common.h"
int main(int c,char**v){string m=v[1];G g;while(rd(g)){bool C=claw(g),N=net(g),K=conn(g);if((m=="clawfree"&&!C&&N)||(m=="netfree"&&C&&!N)||(m=="disc"&&!C&&!N&&!K))puts(wr(g).c_str());}}
