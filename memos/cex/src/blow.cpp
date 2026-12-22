// blow core_file(g6 lines) Nmax outfile [minN] : all true-twin blowups w (w_i>=0,total<=Nmax) of alpha<=3 cores, all e-coefficients, exact mod 2^128
#include "ecore.h"
typedef unsigned __int128 W1; typedef __int128 WI;
static map<int,vector<array<vector<W1>,1>>> dummy;
struct TT{vector<array<int,3>> mu;vector<vector<W1>> A;vector<P> lam;}; // same Cauchy table as T3 in 128 bit
static TT& tt(int n){static map<int,TT> S;if(S.count(n))return S[n];TT&t=S[n];map<P,int> li;for(int a=n;a>0;a--)for(int b=min(a,n-a);b>=0;b--){int c=n-a-b;if(c<0||c>b)continue;P p{a};if(b)p.push_back(b);if(c)p.push_back(c);t.lam.push_back(p);}
 typedef map<array<int,3>,WI> Q;auto mul=[](const Q&x,const Q&y){Q z;for(auto&a:x)for(auto&b:y)z[{a.first[0]+b.first[0],a.first[1]+b.first[1],a.first[2]+b.first[2]}]+=a.second*b.second;return z;};auto axpy=[](Q&x,const Q&y,int s){for(auto&b:y)x[b.first]+=s*b.second;};
 vector<Q> p(n+1);p[0][{0,0,0}]=3;Q e1,e2,e3;e1[{1,0,0}]=1;e2[{0,1,0}]=1;e3[{0,0,1}]=1;for(int k=1;k<=n;k++){if(k==1)p[k]=e1;else if(k==2){p[k]=mul(e1,p[1]);axpy(p[k],e2,-2);}else{p[k]=mul(e1,p[k-1]);axpy(p[k],mul(e2,p[k-2]),-1);axpy(p[k],mul(e3,p[k-3]),1);}}
 int J=n/2+1,I3=n/3+1;t.A.assign(J*I3,vector<W1>(t.lam.size(),0));vector<W1> f(40,1);for(int i=1;i<34;i++)f[i]=f[i-1]*i;
 for(size_t l=0;l<t.lam.size();l++){P x=t.lam[l];x.resize(3,0);int c=x[2],a=x[0]-c,b=x[1]-c;Q m;if(b==0){if(a==0)m[{0,0,0}]=1;else m=p[a];}else{m=mul(p[a],p[b]);axpy(m,p[a+b],-1);if(a==b)for(auto&q:m)q.second/=2;}
  for(auto&q:m)if(q.second){int k=q.first[0],j=q.first[1],i=q.first[2]+c;t.A[i*J+j][l]=(W1)q.second*f[k]*f[j]*f[i];}}
 return t;}
static string s128(WI x){if(x<0)return "-"+s128(-x);if(x<10)return string(1,'0'+(int)x);return s128(x/10)+char('0'+(int)(x%10));}
int main(int c,char**v){ifstream f(v[1]);int NM=atoi(v[2]);FILE*o=fopen(v[3],"w");int minN=c>4?atoi(v[4]):1;string s;long tot=0,cores=0,neg=0,coe=0;
 vector<pair<double,string>> sh[4];map<int,long> byN;
 while(f>>s){u32 a[32];int m=ung6(s,a);if(alphaOf(m,a)>3)continue;cores++; // rank of vectors with sum<=NM : combinadic
  // enumerate w in lex order through map to index: use mixed recursion with binomials
  static long long B[64][64];if(!B[0][0])for(int i=0;i<64;i++){B[i][0]=1;for(int j=1;j<=i;j++)B[i][j]=B[i-1][j-1]+(j<=i-1?B[i-1][j]:0);}
  // index(w)=sum_t C( (w_t+...+w_{m-1}) + (m-1-t), m-t ) : colex rank of partial sums
  auto idx=[&](const int*w){long long r=0;int S=0;for(int t=m-1;t>=0;t--){S+=w[t];if(S)r+=B[S+(m-1-t)][m-t];}return r;};
  const int J=NM/2+1,I3=NM/3+1,WW=J*I3;size_t cnt=B[NM+m][m];vector<W1> buf(cnt*WW,0);int w[32]={0};buf[0]=1;vector<double> tmp;
  // iterate totals ascending so dependencies are ready
  vector<W1> co;
  for(int N=1;N<=NM;N++){int Jn=N/2+1;TT&t=tt(N);function<void(int,int)> rec=[&](int i,int left){if(i==m-1||left==0){if(left)w[i]=left;
      { W1*q=&buf[idx(w)*WW];int l=0;while(!w[l])l++;w[l]--;W1*r=&buf[idx(w)*WW];for(int z=0;z<WW;z++)q[z]=r[z];
        for(int x=l+1;x<m;x++)if(w[x]&&!(a[l]>>x&1)){W1 k=w[x];w[x]--;r=&buf[idx(w)*WW];for(int z=0;z+1<WW;z++)q[z+1]+=k*r[z];
           for(int y=x+1;y<m;y++)if(w[y]&&!(a[l]>>y&1)&&!(a[x]>>y&1)){W1 k2=k*w[y];w[y]--;r=&buf[idx(w)*WW];for(int z=0;z+J<WW;z++)q[z+J]+=k2*r[z];w[y]++;}w[x]++;}
        w[l]++;bool full=true;for(int x=0;x<m;x++)full&=w[x]>0;
        if(N>=minN&&full){int L=t.lam.size();co.assign(L,0);for(int i3=0;3*i3<=N;i3++)for(int j=0;3*i3+2*j<=N;j++){W1 n_=q[i3*J+j];if(n_){auto&row=t.A[i3*Jn+j];for(int z=0;z<L;z++)co[z]+=n_*row[z];}}
          double S[4]={0};for(int z=0;z<L;z++)S[t.lam[z].size()]+=(double)(WI)co[z];tot++;byN[N]++;coe+=L;
          for(int z=0;z<L;z++){WI x=(WI)co[z];int le=t.lam[z].size();if(x<0||(x&&le>1&&t.lam[z].back()>1)){double r=(double)x/S[le];auto&h=sh[le];if(x<0||h.size()<40||r<h[39].first){string d=s+" w=";for(int y=0;y<m;y++)d+=to_string(w[y])+(y<m-1?",":"");d+=" "+pstr(t.lam[z])+" c="+s128(x);if(x<0){neg++;if(neg<1000)fprintf(o,"NEGATIVE %s\n",d.c_str());fflush(o);}h.push_back({r,d});if(h.size()>400){sort(h.begin(),h.end());h.resize(40);}}}}}
      } if(left)w[i]=0;return;}
      for(int k=0;k<=left;k++){w[i]=k;rec(i+1,left-k);}w[i]=0;};
    rec(0,N);}
  if(cores%200==0){fprintf(o,"progress cores=%ld blowups=%ld\n",cores,tot);fflush(o);}}
 fprintf(o,"DONE cores=%ld blowups=%ld coeffs=%ld negative=%ld Nmax=%d\n",cores,tot,coe,neg,NM);for(auto&x:byN)fprintf(o," N=%d:%ld",x.first,x.second);fputs("\n",o);
 for(int k=2;k<4;k++){sort(sh[k].begin(),sh[k].end());for(size_t i=0;i<min<size_t>(20,sh[k].size());i++)fprintf(o,"%.3e %s\n",sh[k][i].first,sh[k][i].second.c_str());}}
