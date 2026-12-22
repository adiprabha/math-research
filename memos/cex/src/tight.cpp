// tight lev n : two-part (b>=3) coefficients, exact zeros with cancellation and smallest ratio c/positive-part ; same for 3-part with last>=2
#include "ecore.h"
#include "pca.h"
int main(int c,char**v){int n=atoi(v[2]);FILE*f=fopen(v[1],"rb");K k;FA fa;GA ga;vector<U> N,ps;vector<I> x;T3&t=t3(n);map<P,vector<pair<double,string>>> R;map<P,long> Z,Zn;while(fread(&k,16,1,f)==1){u32 a[32];unpack(n,k,a);int al=alphaOf(n,a);const vector<P>*L=&t.lam;if(al==3){fa.counts(n,a,N);fin3(n,N,x,&ps);}else{ga.counts(n,a,N);x=finishA(n,N,&ps);L=&tab(n).L;}
 int pc=-1;for(size_t i=0;i<x.size();i++){const P&l=(*L)[i];if(l.size()<2||l.back()<2||(l.size()==2&&l[1]<3)||l.size()>3||!ps[i])continue;double r=(double)x[i]/ps[i];if(pc<0)pc=isPCA(n,a);if(!x[i]){Z[l]++;Zn[l]+=!pc;}auto&w=R[l];if(w.size()<6||r<w[5].first){w.push_back({r,g6(n,a)+(pc?" PCA":" nonPCA")+" al="+to_string(al)+" c="+to_string(x[i])+" pos="+to_string(ps[i])});sort(w.begin(),w.end());if(w.size()>6)w.resize(6);}}}
 for(auto&q:R){printf("n=%d %s tightzeros=%ld (nonPCA %ld)\n",n,pstr(q.first).c_str(),Z[q.first],Zn[q.first]);for(auto&e:q.second)printf("   %.5f %s\n",e.first,e.second.c_str());}}
