#include "common.h"
int main(int c,char**v){mt19937 r(atoi(v[1]));vector<string>L;string s;while(getline(cin,s))L.push_back(s);int T=atoi(v[2]);int N=atoi(v[3]);
 for(int t=0;t<T;t++){istringstream is(L[r()%L.size()]+"\n");auto*o=cin.rdbuf(is.rdbuf());cin.clear();G g;rd(g);cin.rdbuf(o);if(alp(g,(1u<<g.n)-1)<4)continue;
 while(g.n<N){int n=g.n;vector<U>ok;int tw=r()%n;for(int k=0;k<3000&&ok.size()<1;k++){U m=(g.a[tw]|1u<<tw);int f=r()%4;for(int i=0;i<f;i++)m^=1u<<(r()%n);if(f==3)m=r()&((1u<<n)-1);if(!m)continue;G h=g;h.n=n+1;h.a[n]=m;FB(x,m)h.a[x]|=1u<<n;if(claw(h)||net(h))continue;ok.push_back(m);g=h;}if(ok.empty())break;}
 if(g.n==N)puts(wr(g).c_str());}}
