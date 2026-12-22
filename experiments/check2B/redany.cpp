// Lemma reduction (a)-(e) on ALL graphs from stdin (no hypotheses), and necessity: non-homogeneous clique pairs with a crossing
#define main main_red
#include "red.cpp"
#undef main
int main(){string s;map<string,pair<u64,u64>>N;map<string,string>w;auto nr=[&](string k,bool ok,string x){auto&y=N[k];y.first++;if(!ok&&!y.second++)w[k]=x;};rng.seed(5);
 while(getline(cin,s)){G g=parse6(s);int al=alphaof(g);bool con=connected(g);for(auto&c:crossings(g)){vector<int>m1(g.n,1);reduce(g,m1,c,true);for(int t=0;t<3;t++){vector<int>mu(g.n);for(int&x:mu)x=rng()%4;while(1){int z=0;for(int x:mu)z+=x;if(z<=11)break;for(int&x:mu)if(x&&z>11){x--;z--;}}reduce(g,mu,c,true);}}
  for(u32 A:cliques(g,g.all()))if(PC(A)>=2)for(u32 B:cliques(g,g.all()&~A))if(PC(B)>=2){bool h=true;FOR(u,g.all()&~(A|B))if(mixed(g,u,A)||mixed(g,u,B))h=false;if(h)continue;
   FOR(a1,A)FOR(a2,A&~(1u<<a1))FOR(b1,B&g.a[a1]&~g.a[a2])FOR(b2,B&g.a[a2]&~g.a[a1]){string x=s+" A="+to_string(A)+" B="+to_string(B);G q=induced(g,(g.all()&~(A|B))|1u<<a1|1u<<a2|1u<<b1);nr("non-homogeneous: alpha preserved",alphaof(q)==al,x);if(con)nr("non-homogeneous: connectivity preserved",connected(q),x);}}}
 for(auto&x:T)printf("%-55s tested %lu fail %lu %s\n",x.first.c_str(),x.second.first,x.second.second,W[x.first].c_str());for(auto&x:N)printf("%-55s tested %lu fail %lu %s\n",x.first.c_str(),x.second.first,x.second.second,w[x.first].c_str());}
