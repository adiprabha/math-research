#define NOMAIN
#include "ins.cpp"
int main(){string l;ll g=0,q=0,b4=0,ch=0,cb=0;while(getline(cin,l)){parse(l);if(n==8&&!inClass())continue;g++;setup();
 if(n==8){int L=pairs_.size();for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)if(!(pairs_[i]&pairs_[j]))for(int k=j+1;k<L;k++)if(!((pairs_[i]|pairs_[j])&pairs_[k])){U w=255&~(pairs_[i]|pairs_[j]|pairs_[k]);if(!isPair(w)||w<pairs_[k])continue;q++;if(commPairs(pairs_[i],pairs_[j])&&commPairs(pairs_[i],pairs_[k])&&commPairs(pairs_[j],pairs_[k])&&commPairs(pairs_[i],w)&&commPairs(pairs_[j],w)&&commPairs(pairs_[k],w))b4++;}}
 else for(U T:triples_)for(U f:pairs_)if(!(T&f)){ch++;bool ok=0;for(U t=T;t;t&=t-1)if(!commPairs(T&~(t&-t),f))ok=1;cb+=!ok; for(int x=0;x<n;x++)if(!((T|f)>>x&1)&&isTriple(f|1u<<x)){ch++;ok=0;for(U t=T;t;t&=t-1)if(!commPairs(T&~(t&-t),f)&&Gadj(__builtin_ctz(t),x))ok=1;cb+=!ok;}}}
 printf("graphs %lld perfect matchings %lld all-commuting %lld | choose tests %lld bad %lld\n",g,q,b4,ch,cb);}
