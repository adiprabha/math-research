// det: n=13 graphs; print those having a good state with M={e0;e1,e2,e3}, D={x->y; v1,v2,v3} (3 peelable pairs), i.e. k=3 reachable with (b,d)=(4,5)
#define NOMAIN
#include "ins.cpp"
int main(){string l;ll tot=0,hit=0,cand=0,mfail=0,dfail=0;while(getline(cin,l)){parse(l);tot++;setup();bool ok=0;U all=(1u<<n)-1;int L=triples_.size();
 for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)if(!(triples_[i]&triples_[j]))for(int k=j+1;k<L;k++)if(!((triples_[i]|triples_[j])&triples_[k])){U t[3]={triples_[i],triples_[j],triples_[k]};
  for(U a=t[0];a;a&=a-1)for(U b=t[1];b;b&=b-1)for(U c=t[2];c;c&=c-1){U v=(a&-a)|(b&-b)|(c&-c);if(!isTriple(v))continue;U e[3]={t[0]&~v,t[1]&~v,t[2]&~v};if(!commPairs(e[0],e[1])||!commPairs(e[0],e[2])||!commPairs(e[1],e[2]))continue;cand++;
   U R4=all&~(t[0]|t[1]|t[2]);for(U e0:pairs_)if(!(e0&~R4)){U xy=R4&~e0;int x=__builtin_ctz(xy),y=__builtin_ctz(xy&(xy-1));bool m=1,d=Gadj(x,y);for(int q=0;q<3;q++)m&=!commPairs(e0,e[q]);for(int q=0;q<n;q++)if(v>>q&1)d&=Gadj(q,x)||Gadj(q,y);bool T=isTriple(e0|1u<<x)||isTriple(e0|1u<<y);if(!T)continue;mfail+=!m;dfail+=!d;if(m&&d)ok=1;}}}
 if(ok){hit++;puts(l.c_str());}}
 fprintf(stderr,"graphs %lld hits %lld (3-peelable candidates %lld, M-connectivity fails %lld, D fails %lld)\n",tot,hit,cand,mfail,dfail);}
