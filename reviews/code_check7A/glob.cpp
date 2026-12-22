// glob b coefcheck < graphs : full start/path bookkeeping for one b, per-graph output
#define NOMAIN
#include "ins.cpp"
int main(int c,char**v){int b=atoi(v[1]);bool cf=atoi(v[2]);maxStarts=c>3?atoll(v[3]):0;double tl=c>4?atof(v[4]):500;bool pr1=c>5;string l;auto t0=clock();ll g3=0,gp=0;
 while(getline(cin,l)){if((clock()-t0)/(double)CLOCKS_PER_SEC>tl){puts("time limit");break;}cur=l;parse(l);if(!inClass()){FAIL("not in class");continue;}int d=n-2*b;if(d<1)continue;st.graphs++;setup();cM.clear();cD.clear();ll k3=st.kk[3],p3=st.ls[3];
  Run r;r.go(b,d,0);
  if(cf&&n>12){rings();U A=(1u<<n)-1;ll E=at(pq[b],pr[d]);R p3_=S0;for(int i=0;i<min(b,d);i++)p3_=mul(p3_,S3);ll K=b>d?at(p3_,pq[b-d]):b<d?at(p3_,pr[d-b]):3*p3_[A];ll o=0;(void)o;if(E<K)FAIL("E<K");}
  if(st.kk[3]>k3)g3++;if(st.ls[3]>p3)gp++;if(pr1&&st.kk[3]>k3)printf("K3 %s %lld %lld %.4f %.4f\n",l.c_str(),st.kk[3]-k3,st.ls[3]-p3,r.minout,r.maxin);}
 printf("b=%d graphs %lld (with k=3: %lld, with p=3 local sums: %lld) starts %lld paths %lld targetsHit %lld fails %lld\n",b,st.graphs,g3,gp,st.starts,st.paths,st.targetsHit,nfail);
 for(int p=0;p<4;p++)if(st.ls[p])printf(" p=%d: localsum tests %lld min %.4f | valid choices by k: %lld %lld %lld\n",p,st.ls[p],st.minls[p],st.pk[p][1],st.pk[p][2],st.pk[p][3]);
 printf(" min out/c %.4f max in %.4f\n",st.minout,st.maxin);}
