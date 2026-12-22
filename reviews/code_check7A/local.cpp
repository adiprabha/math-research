// Exhaustive local test of lem:localsum: labelled B-graphs on (e_i,v_i), i<=p, plus T; only the P_i are assumed to exist as pieces.
#define NOMAIN
#include "ins.cpp"
void E_(int a,int b){N_[a]|=1u<<b;N_[b]|=1u<<a;}
void showg(FILE*f){string s(1,char(n+63));int k=0,x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){x=x*2+Bd(i,j);if(++k==6){s+=char(x+63);k=x=0;}}if(k)s+=char((x<<(6-k))+63);fprintf(f,"%s\n",s.c_str());}
int main(int c,char**v){int p=atoi(v[1]);FILE*f=fopen(v[2],"w");int q=3*p; // v_i=3i, e_i={3i+1,3i+2}
 vector<array<U,32>> base;vector<pair<int,int>> fr;
 n=q;memset(N_,0,sizeof N_);for(int i=0;i<p;i++){E_(3*i,3*i+1);E_(3*i,3*i+2);E_(3*i+1,3*i+2);for(int j=0;j<i;j++)E_(3*i,3*j);}
 // extend block by block: free edges between blocks i<j other than v_iv_j
 array<U,32> z;copy(N_,N_+32,z.begin());vector<array<U,32>> cur_{array<U,32>(z)};
 vector<vector<pair<int,int>>> blocks;
 for(int j=1;j<p;j++)for(int i=0;i<j;i++){vector<pair<int,int>> b;for(int a=0;a<3;a++)for(int d=0;d<3;d++)if(a||d)b.push_back({3*i+a,3*j+d});blocks.push_back(b);}
 set<pair<int,int>> donepairs;int bi=0;
 for(int j=1;j<p;j++)for(int i=0;i<j;i++,bi++){vector<array<U,32>> nx;for(auto&g:cur_)for(int m=0;m<256;m++){copy(g.begin(),g.end(),N_);for(int t=0;t<8;t++)if(m>>t&1)E_(blocks[bi][t].first,blocks[bi][t].second);
    // check the 6-vertex piece and commuting
    if(!commPairs(6u<<(3*i),6u<<(3*j)))continue; bool ok=1;U W=(7u<<3*i)|(7u<<3*j);for(int x=0;x<q&&ok;x++)if(W>>x&1){U Tt=(x/3==i)?7u<<3*j:7u<<3*i;int k=__builtin_popcount(N_[x]&Tt);if(k<1||k>2)ok=0;}if(!ok)continue;
    if(i==j-1){n=3*(j+1);if(!inClass())continue;}
    copy(N_,N_+32,z.begin());nx.push_back(z);}
   cur_=nx;}
 printf("p=%d: labelled configurations of the P_i: %zu\n",p,cur_.size());
 ll cfg=0,bad=0,types[4][4][4]={{{0}}},cover[4]={0};double mn=9;ll eq=0;
 for(auto&g:cur_){vector<U> nb;for(U m=0;m<(1u<<q);m++){n=q+1;copy(g.begin(),g.end(),N_);N_[q]=0;for(int x=0;x<q;x++){N_[x]&=(1u<<q)-1;if(m>>x&1)E_(x,q);}if(inClass())nb.push_back(m);}
  for(U a:nb)for(U b:nb)if(b>=a){for(U d:nb)if(d>=b&&!(a&b&d)){n=q+3;copy(g.begin(),g.end(),N_);U t[3]={a,b,d};for(int i=0;i<3;i++){N_[q+i]=0;}for(int i=0;i<3;i++)for(int x=0;x<q;x++)if(t[i]>>x&1)E_(x,q+i);E_(q,q+1);E_(q,q+2);E_(q+1,q+2);
    if(!inClass())continue;cfg++;int sum=0;int ks[3];
    for(int i=0;i<3;i++){U e=(7u<<q)&~(1u<<(q+i));int cv=0;bool vM=0,vD=0;for(int r=0;r<p;r++){bool A=!commPairs(e,6u<<3*r),B=Gadj(q+i,3*r);vM|=A;vD|=B;cv+=(A||B);}cover[cv]++;ks[i]=(vM&&vD)?1+p-cv:0;if(vM&&vD)sum+=6/(1+p-cv);if(p==3&&(!vM||!vD||cv<1))bad++;}
    sort(ks,ks+3);types[ks[0]][ks[1]][ks[2]]++;if(sum<6)bad++;if(sum==6)eq++;mn=min(mn,sum/6.);showg(f);}}}
 printf(" labelled configurations with T (unordered T): %lld  violations %lld  min sum %.4f  equality %lld\n",cfg,bad,mn,eq);
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)if(types[i][j][k])printf("  k-values (0=not valid) {%d,%d,%d}: %lld\n",i,j,k,types[i][j][k]);}
