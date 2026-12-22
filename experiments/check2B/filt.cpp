// filt mode: a4 = keep alpha>=4 ; cfnet = connected claw-free, NOT net-free, alpha>=4 ; disc = disconnected claw,net-free alpha>=4
#include "common.h"
int main(int c,char**v){string m=v[1],s;while(getline(cin,s)){G g=parse6(s);bool k=false;if(m=="a4")k=alphaof(g)>=4;if(m=="cfnet")k=clawfree(g)&&!netfree(g)&&alphaof(g)>=4&&connected(g);if(m=="disc")k=clawfree(g)&&netfree(g)&&!connected(g)&&alphaof(g)>=4;if(k)puts(s.c_str());}}
