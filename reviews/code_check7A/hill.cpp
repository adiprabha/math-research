// hill b n seconds seed : minimise mean (out/c) over sampled starts, over class graphs on n vertices; also flags any OUT/IN/LOCAL failure
#define NOMAIN
#include "ins.cpp"
struct G{int n;array<U,32> a;};
void load(const G&g){n=g.n;copy(g.a.begin(),g.a.end(),N_);}
G save(){G g;g.n=n;copy(N_,N_+32,g.a.begin());return g;}
string g6(){string s(1,char(n+63));int k=0,x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){x=x*2+Bd(i,j);if(++k==6){s+=char(x+63);k=x=0;}}if(k)s+=char((x<<(6-k))+63);return s;}
bool addrand(){for(int a=0;a<3000;a++){U m;if(rng()%2){int t=rng()%n;m=N_[t];if(rng()%2)m^=1u<<(rng()%n);if(rng()%2)m^=1u<<(rng()%n);}else m=rng()&rng()&((1u<<n)-1);N_[n]=m;for(int x=0;x<n;x++)if(m>>x&1)N_[x]|=1u<<n;n++;if(inClass())return 1;n--;for(int x=0;x<n;x++)N_[x]&=~(1u<<n);N_[n]=0;}return 0;}
void delv(int v){U lo=(1u<<v)-1;for(int x=v;x+1<n;x++)N_[x]=N_[x+1];n--;for(int x=0;x<n;x++)N_[x]=(N_[x]&lo)|((N_[x]>>1)&~lo&((1u<<n)-1));N_[n]=0;}
int main(int c,char**v){int b=atoi(v[1]),nn=atoi(v[2]);double tl=atof(v[3]);rng.seed(atoi(v[4]));int d=nn-2*b,m=min(b,d);ll SIX=1;for(int i=0;i<m;i++)SIX*=6;auto t0=clock();vector<string> seeds;string l;while(getline(cin,l))seeds.push_back(l);
 auto el=[&]{return (clock()-t0)/(double)CLOCKS_PER_SEC;};ll ev=0;double best=1e9,gmin=1e9,gmaxin=0;string bg;int restarts=0;
 auto score=[&]()->double{cur=g6();setup();cM.clear();cD.clear();ev++;double tot=0;int k=0;U all=(1u<<n)-1;for(int tr=0;tr<60&&k<12;tr++){Run r;r.b=b;r.d=d;r.m=m;r.SIX=SIX;U rest=all;bool ok=1;for(int i=0;i<m;i++){vector<U> t;for(U x:triples_)if(!(x&~rest))t.push_back(x);if(t.empty()){ok=0;break;}r.T.push_back(t[rng()%t.size()]);rest&=~r.T.back();}if(!ok)continue;St s;r.om=1;if(b>d){auto&h=connM(rest);if(h.empty())continue;s.M=h[rng()%h.size()];nsinks(s.M,&r.om);}else if(b<d){auto&h=connD(rest);if(h.empty())continue;s.D=h[rng()%h.size()];}
   r.outw=0;r.dfs(s,0,SIX);double q=(double)r.outw/(SIX*(b==d?3:1));if(q<1)FAIL("OUT");gmin=min(gmin,q);st.starts++;tot+=q;k++;for(auto&x:r.in)if(x.second>SIX)FAIL("IN");}
  return k?tot/k:1e6;};
 while(el()<tl){restarts++;do{parse(seeds[rng()%seeds.size()]);bool ok=1;while(n<nn&&ok)ok=addrand();}while(n!=nn);G g=save();double s=score();int stall=0;while(stall<60&&el()<tl){load(g);int r=1+rng()%2;for(int i=0;i<r;i++)delv(rng()%n);bool ok=1;while(n<nn&&ok)ok=addrand();if(!ok){stall++;continue;}double t=score();if(t<=s){if(t<s)stall=0;else stall++;s=t;g=save();}else stall++;if(s<best){best=s;load(g);bg=g6();}}}
 printf("hill n=%d b=%d d=%d: graphs evaluated %lld restarts %d starts %lld, lowest mean out/c %.4f (%s), lowest out/c %.4f, p=3 sums %lld (min %.4f), k=3 choices %lld, fails %lld\n",nn,b,d,ev,restarts,st.starts,best,bg.c_str(),gmin,st.ls[3],st.minls[3],st.kk[3],nfail);}
