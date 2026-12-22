#include "common.h"
int main(){string s;while(getline(cin,s)){G g=parse6(s);if(clawfree(g)&&netfree(g))puts(s.c_str());}}
