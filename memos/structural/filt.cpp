#include "common.h"
int main(int c,char**v){string s;int amin=c>2?atoi(v[2]):0;bool want=atoi(v[1]);while(cin>>s){G g=dec(s);if(alpha(g)>=amin&&pca(g)==want)puts(s.c_str());}}
