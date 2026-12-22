// rev b mode seconds seed: mode 0 = exhaustive forward map vs reverse in-weight, target by target; mode 1 = random starts, full out-weight, reverse in-weight of reached targets
#define NOMAIN
#include "ins.cpp"
int b,d,m;ll SIX;
bool validc(const St&s,U e,U ub){int u=__builtin_ctz(ub);bool vD=s.D.empty(),vM=s.M.empty();for(auto&x:s.D)if(Gadj(u,__builtin_ctz(x.s)))vD=1;P ep{e,0,1,0};for(auto&x:s.M)if(nadj(ep,x,1))vM=1;return vD&&vM;}
ll inw,totp,npaths;int mxp;
void back(const St&s,int r,ll wt,bool ok){ // ok: all choices so far valid
 if(r==m){totp+=wt;bool base= b>d?(s.D.empty()&&nsinks(s.M)==1&&deg(s.M)==b-d): b<d?(s.M.empty()&&nsinks(s.D)==1&&deg(s.D)==d-b):(s.M.empty()&&s.D.empty());if(ok&&base){inw+=wt;npaths++;}return;}
 if(nsinks(s.M)>1||nsinks(s.D)>1)FAIL("removal state not good"); auto q=peel(s);int j=q.size();if(!j)return;if(j>3)FAIL("j>3");for(auto&x:q){St t{removeP(s.M,x.first),removeP(s.D,x.second)};back(t,r+1,wt/j,ok&&validc(t,x.first,x.second));}}
St unkey(const string&k){St s;size_t i=0;H*h=&s.M;for(int c=0;c<2;c++){while(!(i<k.size()&&k[i]=='|'&&(i+1==k.size()||c==0))){U v[3];memcpy(v,&k[i],12);h->push_back({v[0],(int)(v[1]&65535),(int)(v[1]>>16),v[2]});i+=12;}i++;h=&s.D;}return s;}
int main(int c,char**v){b=atoi(v[1]);int mode=atoi(v[2]);double tl=atof(v[3]);rng.seed(atoi(v[4]));string l;auto t0=clock();vector<string> gs;while(getline(cin,l))gs.push_back(l);
 auto el=[&]{return (clock()-t0)/(double)CLOCKS_PER_SEC;};ll tg=0,multi=0,g3=0,gp=0,rp=0;double mxin=0;size_t gi=0;ll one=0;
 for(;gi<gs.size()&&el()<tl;gi++){cur=gs[gi];parse(cur);if(!inClass()){FAIL("class");continue;}d=n-2*b;m=min(b,d);if(d<1)continue;SIX=1;for(int i=0;i<m;i++)SIX*=6;setup();cM.clear();cD.clear();st.graphs++;ll a3=st.kk[3],p3=st.ls[3];
  auto chk=[&](const string&k,ll fw,bool eq){inw=totp=npaths=0;back(unkey(k),0,SIX,1);tg++;rp+=npaths;multi+=npaths>1;one+=inw==SIX;if(inw>SIX||totp>SIX)FAIL("IN reverse %lld/%lld",inw,SIX);if(eq?inw!=fw:inw<fw)FAIL("forward %lld reverse %lld",fw,inw);mxin=max(mxin,(double)inw/SIX);};
  if(mode==0){Run r;r.go(b,d,0);for(auto&x:r.in)chk(x.first,x.second,1);}
  else{ll c=b==d?3:1;double te=el()+tl/gs.size();U all=(1u<<n)-1;int tries=0;while(el()<te&&tries<200000){tries++;Run r;r.b=b;r.d=d;r.m=m;r.SIX=SIX;U rest=all;bool ok=1;for(int i=0;i<m;i++){vector<U> t;for(U x:triples_)if(!(x&~rest))t.push_back(x);if(t.empty()){ok=0;break;}r.T.push_back(t[rng()%t.size()]);rest&=~r.T.back();}if(!ok)continue;
    St s;r.om=1;if(b>d){auto&h=connM(rest);if(h.empty())continue;s.M=h[rng()%h.size()];nsinks(s.M,&r.om);}else if(b<d){auto&h=connD(rest);if(h.empty())continue;s.D=h[rng()%h.size()];}
    r.outw=0;r.dfs(s,0,SIX);st.starts++;st.minout=min(st.minout,(double)r.outw/(SIX*c));if(r.outw<SIX*c)FAIL("OUT");
    for(auto&x:r.in)if(rng()%8==0)chk(x.first,x.second,0);}}
  g3+=st.kk[3]>a3;gp+=st.ls[3]>p3;}
 printf("n=%d b=%d d=%d mode=%d graphs %lld/%zu (k=3 in %lld, p=3 in %lld) starts %lld paths %lld fails %lld\n",n,b,d,mode,st.graphs,gs.size(),g3,gp,st.starts,st.paths,nfail);
 for(int p=0;p<4;p++)if(st.ls[p])printf(" p=%d: localsum tests %lld min %.4f | valid choices by k: %lld %lld %lld\n",p,st.ls[p],st.minls[p],st.pk[p][1],st.pk[p][2],st.pk[p][3]);
 printf(" min out/c %.4f; targets reversed %lld (with >1 incoming path %lld, in-weight exactly 1: %lld), incoming paths %lld, max in %.4f\n",st.minout,tg,multi,one,rp,mxin);}
