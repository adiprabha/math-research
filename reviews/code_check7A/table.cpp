#define NOMAIN
#include "ins.cpp"
int main(){string l;map<pair<int,int>,ll> h;ll two=0;while(getline(cin,l)){parse(l);if(!inClass())continue;setup();U A=63;int s=0,i3=0;for(U a:triples_)for(U b:triples_)if((a|b)==A&&!(a&b))s++;for(U p:pairs_)for(U q:pairs_)for(U r:pairs_)if(p<q&&q<r&&(p|q|r)==A&&commPairs(p,q)&&commPairs(p,r)&&commPairs(q,r))i3++;h[{s,i3}]++;}
 for(auto&x:h)printf("(s3^2,i3)=(%d,%d): %lld graphs\n",x.first.first,x.first.second,x.second);}
