#include "common.h"
// Exhaustive check of Lemma 2 (dichotomy), Lemma 3 (closure), Theorem 1 (PCA <=> no C4+K1 <=> no crossing homogeneous pair), Lemma 4+5 (explicit round order) for alpha>=4
int main(){string s;long tot=0,a4=0,np=0,c4s=0,I=0,II=0,bad=0,ord=0;auto fail=[&](const char*m){bad++;if(bad<10)printf("FAIL %s %s\n",m,s.c_str());};
 while(cin>>s){G g=dec(s);tot++;int al=alpha(g);if(al<4)continue;a4++;int n=g.n;bool P=pca(g);np+=!P;bool anyI=false,anyC4K1=false,anyHP=false;
  for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(g.e(a,b))for(int c=0;c<n;c++)if(c!=a&&g.e(b,c)&&!g.e(a,c))for(int d=0;d<n;d++)if(d!=b&&g.e(c,d)&&g.e(d,a)&&!g.e(b,d)){
   int v[4]={a,b,c,d};c4s++;U C=1u<<a|1u<<b|1u<<c|1u<<d;U E[4]={0,0,0,0},Z=0,TF=0;
   for(int u=0;u<n;u++)if(!(C>>u&1)){int m=0;for(int i=0;i<4;i++)m|=g.e(u,v[i])<<i;int p=__builtin_popcount(m);
     if(p==0)Z|=1u<<u;else if(p>=3)TF|=1u<<u;else{bool k=false;for(int i=0;i<4;i++)if(m==((1<<i)|(1<<((i+1)%4)))){E[i]|=1u<<u;k=true;}if(!k)fail("type");}}
   bool h=E[0]||E[2],w=E[1]||E[3];if(!h&&!w)fail("E empty");
   if(Z)anyC4K1=true;
   if(h&&w){II++;if(!E[0]||!E[1]||!E[2]||!E[3]||Z||al!=4)fail("typeII");}
   else{I++;anyI=true;if(!Z)fail("typeI Z empty");
     U A,B; // split so that sides E0/E2 are inside parts
     if(h){A=1u<<a|1u<<b;B=1u<<c|1u<<d;}else{A=1u<<b|1u<<c;B=1u<<d|1u<<a;}
     if(!closure(g,A,B))fail("closure");else anyHP=true;}
   U A=1u<<a|1u<<b,B=1u<<c|1u<<d; if(closure(g,A,B))anyHP=true;
  }
  if(P==anyI||P==anyC4K1||P==anyHP)fail("equivalence");
  if(!anyI){ // build the explicit order from a maximum stable set and check the arc model
   // first maximum stable set by brute recursion
   vector<int>S;function<bool(int,U)>r=[&](int i,U av){if((int)S.size()==al)return true;for(int x=i;x<n;x++)if(av>>x&1){S.push_back(x);if(r(x+1,av&~g.a[x]))return true;S.pop_back();}return false;};r(0,full(g));
   int m=al;vector<U>tr(n);for(int x=0;x<n;x++){for(int i=0;i<m;i++)if(S[i]==x||g.e(x,S[i]))tr[x]|=1u<<i;}
   vector<set<int>>H(m);for(int x=0;x<n;x++){vector<int>t;for(int i=0;i<m;i++)if(tr[x]>>i&1)t.push_back(i);if(t.empty()||t.size()>2)fail("trace");if(t.size()==2){H[t[0]].insert(t[1]);H[t[1]].insert(t[0]);}}
   for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(g.e(x,y)&&!(tr[x]&tr[y])){int i=__builtin_ctz(tr[x]),j=__builtin_ctz(tr[y]);H[i].insert(j);H[j].insert(i);}
   int st=0;for(int i=0;i<m;i++){if(H[i].size()>2||H[i].empty())fail("deg");if(H[i].size()==1)st=i;}
   vector<int>o={st};int prev=-1,cur=st;while((int)o.size()<m){int nx=-1;for(int j:H[cur])if(j!=prev&&nx<0)nx=j;if(nx<0){fail("walk");break;}prev=cur;cur=nx;o.push_back(cur);}
   if((int)o.size()<m)continue;vector<int>pos(m);for(int i=0;i<m;i++)pos[o[i]]=i;
   vector<int>cl(n);for(int x=0;x<n;x++){vector<int>t;for(int i=0;i<m;i++)if(tr[x]>>i&1)t.push_back(pos[i]);if(t.size()==1)cl[x]=2*t[0];else{sort(t.begin(),t.end());if(t[1]==t[0]+1)cl[x]=2*t[0]+1;else if(t[0]==0&&t[1]==m-1)cl[x]=2*m-1;else fail("nonconsecutive");}}
   auto out=[&](int x){U r=0;for(int y=0;y<n;y++)if(g.e(x,y)){int k=(cl[y]-cl[x]+2*m)%(2*m);if(k==1||k==2)r|=1u<<y;else if(k&&k<2*m-2)fail("far edge");}return r;};
   vector<U>O(n),N(n);for(int x=0;x<n;x++){O[x]=out(x);for(int y=0;y<n;y++)if(g.e(x,y)&&cl[x]!=cl[y]&&!(O[x]>>y&1))N[x]|=1u<<y;}
   auto le=[&](int u,int v){return !(O[u]&~O[v])&&!(N[v]&~N[u]);};
   for(int x=0;x<n;x++)for(int y=0;y<x;y++)if(cl[x]==cl[y]){if(!g.e(x,y))fail("class not clique");if(!le(x,y)&&!le(y,x))fail("incomparable");}
   vector<int>q(n);iota(q.begin(),q.end(),0);sort(q.begin(),q.end(),[&](int x,int y){if(cl[x]!=cl[y])return cl[x]<cl[y];bool p1=le(x,y),p2=le(y,x);if(p1!=p2)return p1;return x<y;});
   vector<int>R(n);for(int i=0;i<n;i++){R[i]=i;for(int k=1;k<n;k++){int y=q[(i+k)%n];if((O[q[i]]>>y&1)||(cl[y]==cl[q[i]]&&i+k<n))R[i]=i+k;}}
   for(int i=0;i<n;i++)if((i+1<n?R[i+1]:R[0]+n)<R[i])fail("R not monotone");
   G z;memset(&z,0,sizeof z);z.n=n;for(int i=0;i<n;i++)for(int k=i+1;k<=R[i];k++)z.add(q[i],q[k%n]);
   for(int i=0;i<n;i++)if(z.a[i]!=g.a[i]){fail("arc model");break;}ord++;}
 }
 printf("graphs %ld alpha>=4 %ld nonPCA %ld labelled-C4s %ld typeI %ld typeII %ld explicit-arc-models %ld FAILURES %ld\n",tot,a4,np,c4s,I,II,ord,bad);}
