// averaging identity on every graph from stdin and every ordered pair of disjoint vertex sets with |A|<=|B|
#include "xg.h"
struct Sx{u64 t=0,f=0;string w;};
int main(int c,char**v){int minp=c>1?atoi(v[1]):0;map<string,Sx>T;string s;u64 gr=0;
 auto rep=[&](string k,bool ok,string w){auto&x=T[k];x.t++;if(!ok&&!x.f++)x.w=w;};
 while(getline(cin,s)){G g=parse6(s);gr++;X xg=XG(g);map<K,X>cache;auto gx=[&](const G&h)->X&{K k=keyof(h);auto it=cache.find(k);if(it==cache.end())it=cache.emplace(k,XG(h)).first;return it->second;};
  u32 V=g.all();for(u32 A=0;;A=(A-V)&V){bool ca=isclique(g,A);u32 R=V&~A;
   for(u32 B=0;;B=(B-R)&R){int p=PC(A),q=PC(B);if(p<=q&&p>=minp){bool cb=isclique(g,B),hom=true;FOR(u,V&~(A|B))if(mixed(g,u,A)||mixed(g,u,B))hom=false;
     string k;if(ca&&cb&&hom)k="hypotheses hold";else if(ca&&cb)k="cliques, not homogeneous";else if(hom&&ca+cb==1)k="homogeneous, exactly one not a clique";
     if(k!=""){auto Av=vec(A),Bv=vec(B);vector<u64>cnt;hits(g,Av,Bv,cnt);I tot=0,F=1;for(u64 x:cnt)tot+=x;for(int i=0;i<p;i++)F*=q-i;
      string w=s+" A="+to_string(A)+" B="+to_string(B);
      if(k=="hypotheses hold"){rep("weights sum to 1",tot==F,w);rep(p==0?"  with p=0":p==1?"  with p=1":"  with p>=2",true,"");if(p==q)rep("  with p=q",true,"");}
      vector<X*>xk(p+1,nullptr);bool same=true;for(u32 Kk=0;;Kk=(Kk-A)&A){int kk=PC(Kk);X&y=gx(Gsplit(g,A,B,Kk));if(!xk[kk])xk[kk]=&y;else if(*xk[kk]!=y)same=false;if(Kk==A)break;}
      X sum;for(int i=0;i<=p;i++)if(cnt[i])for(auto&z:*xk[i])sum[z.first]+=z.second*(I)cnt[i];X rhs;for(auto&z:xg)rhs[z.first]=z.second*F;
      for(auto it=sum.begin();it!=sum.end();)it=it->second==0?sum.erase(it):next(it);
      rep("identity | "+k,sum==rhs,w);if(k=="hypotheses hold")rep("G_k class independent of enumeration",same,w);}}
    if(B==R)break;}if(A==V)break;}}
 printf("graphs %lu\n",gr);for(auto&x:T)printf("%-50s tested %lu fail %lu %s\n",x.first.c_str(),x.second.t,x.second.f,x.second.w.c_str());}
