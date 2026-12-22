#include "core.h"
int main(){string s;while(cin>>s){Graph g=parse(s);if(hasNet(g)&&!hasClaw(g))puts(s.c_str());}}
