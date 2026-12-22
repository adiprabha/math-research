// ext k perGraph seed : random (perGraph>0) or all (0, k=1) class-preserving extensions by k vertices; tri=1: the k=3 new vertices form a triple
#define NOMAIN
#include "ins.cpp"
void showg(){string s(1,char(n+63));int k=0,x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){x=x*2+Bd(i,j);if(++k==6){s+=char(x+63);k=x=0;}}if(k)s+=char((x<<(6-k))+63);puts(s.c_str());}
int main(int c,char**v){int k=atoi(v[1]),per=atoi(v[2]);mt19937 r(atoi(v[3]));bool tri=atoi(v[4]);string l;
 while(getline(cin,l)){parse(l);int n0=n;U sv[32];memcpy(sv,N_,sizeof N_);auto addv=[&](U m){N_[n]=0;for(int x=0;x<n;x++)if(m>>x&1){N_[x]|=1u<<n;N_[n]|=1u<<x;}n++;};auto pop=[&](){n--;for(int x=0;x<n;x++)N_[x]&=~(1u<<n);};
  vector<U> nb;// incremental
  vector<U> cand={0};{ // valid nbhds: use triples to prune, then test
   setup();for(U m=0;m<(1u<<n0);m++){bool ok=1;for(U t:triples_){int q=__builtin_popcount(m&t);if(q==0||q==3){ok=0;break;}}if(!ok)continue;addv(m);if(inClass())nb.push_back(m);pop();}}
  if(k==1&&!per){for(U m:nb){addv(m);showg();pop();}continue;}
  if(nb.empty())continue;
  int got=0;for(int tr=0;tr<per*60&&got<per;tr++){n=n0;memcpy(N_,sv,sizeof N_);bool ok=1;for(int i=0;i<k&&ok;i++){bool f=0;for(int a=0;a<40&&!f;a++){U m=nb[r()%nb.size()];U hi=tri?((1u<<i)-1):(r()&((1u<<i)-1));addv(m|hi<<n0);if(inClass())f=1;else pop();}ok=f;}if(ok){showg();got++;}}
 }}
