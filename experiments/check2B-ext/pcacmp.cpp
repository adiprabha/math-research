// pcacmp PCALIST < F_n.g6 : compares the independent list of all PCA graphs on n vertices with condition (c) of the structure theorem, on all of F_n
#include "common.h"
int main(int c,char**v){vector<K>P;{ifstream f(v[1]);string s;while(f>>s)P.push_back(keyof(parse6(s)));}sort(P.begin(),P.end());string s;u64 n=0,d=0,p=0,x1=0,x2=0;
 while(getline(cin,s)){G g=parse6(s);n++;bool dom=true;for(auto&C:c4s(g)){u32 Cs=0;for(int i=0;i<4;i++)Cs|=1u<<C.c[i];if(g.all()&~Cs&~nbhd(g,Cs))dom=false;}
  bool a=binary_search(P.begin(),P.end(),keyof(canonG(g)));d+=dom;p+=a;if(a&&!dom){x1++;if(x1<5)printf("a!=>c %s\n",s.c_str());}if(dom&&!a){x2++;if(x2<5)printf("c!=>a %s\n",s.c_str());}}
 u64 q=P.size();
 printf("PCA list %lu, F graphs %lu, all C4 dominating %lu, PCA %lu, violations a=>c %lu, c=>a %lu\n",q,n,d,p,x1,x2);}
