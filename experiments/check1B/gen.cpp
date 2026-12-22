// vertex-extension generation up to iso. usage: gen N mode(0=all,1=claw-free,2=claw&net-free,3=net-free) ; prints all n: adjacency masks
#include <bits/stdc++.h>
using namespace std; typedef vector<int> G; typedef vector<int> P;
static void refine(const G&a,vector<int>&col){int n=a.size();while(1){vector<pair<vector<int>,int>>k(n);for(int v=0;v<n;v++){vector<int>s;for(int u=0;u<n;u++)if(a[v]>>u&1)s.push_back(col[u]);sort(s.begin(),s.end());s.insert(s.begin(),col[v]);k[v]={s,v};}
 auto t=k;sort(t.begin(),t.end());vector<int>nc(n);int c=-1;for(int i=0;i<n;i++){if(!i||t[i].first!=t[i-1].first)c=i;nc[t[i].second]=c;}
 if(nc==col)return;col=nc;}}
static void srch(const G&a,vector<int>col,G&best){refine(a,col);int n=a.size();vector<int>cnt(n,0);for(int c:col)cnt[c]++;int t=-1;for(int c=0;c<n;c++)if(cnt[c]>1){t=c;break;}
 if(t<0){G b(n,0);for(int v=0;v<n;v++)for(int u=0;u<n;u++)if(a[v]>>u&1)b[col[v]]|=1<<col[u];if(best.empty()||b<best)best=b;return;}
 vector<int>cell;for(int v=0;v<n;v++)if(col[v]==t)cell.push_back(v);
 vector<int>reps;for(int v:cell){bool tw=false;for(int u:reps)if((a[u]&~(1<<v))==(a[v]&~(1<<u)))tw=true;if(tw)continue;reps.push_back(v);auto c2=col;for(int u:cell)if(u!=v)c2[u]=t+1;srch(a,c2,best);}}
static G canon(const G&a){G b;srch(a,vector<int>(a.size(),0),b);return b;}
#define A(u,v) (a[u]>>(v)&1)
static bool clawv(const G&a){int n=a.size(),w=n-1;for(int c=0;c<n;c++){if(c!=w&&!A(c,w))continue;vector<int>N;for(int u=0;u<n;u++)if(A(c,u))N.push_back(u);int k=N.size();for(int i=0;i<k;i++)for(int j=0;j<i;j++)if(!A(N[i],N[j]))for(int l=0;l<j;l++)if(!A(N[i],N[l])&&!A(N[j],N[l]))return true;}return false;}
static bool netf(const G&a){int n=a.size();for(int p=0;p<n;p++)for(int q=0;q<p;q++)if(A(p,q))for(int r=0;r<q;r++)if(A(p,r)&&A(q,r))for(int x=0;x<n;x++)if(x!=q&&x!=r&&A(p,x)&&!A(q,x)&&!A(r,x))for(int y=0;y<n;y++)if(y!=p&&y!=r&&A(q,y)&&!A(p,y)&&!A(r,y)&&!A(x,y))for(int z=0;z<n;z++)if(z!=p&&z!=q&&A(r,z)&&!A(p,z)&&!A(q,z)&&!A(x,z)&&!A(y,z))return true;return false;}
int main(int c,char**v){int N=atoi(v[1]),m=atoi(v[2]);set<G>cur={G{0}};for(int n=1;;n++){for(auto&g:cur){printf("%d",n);for(int x:g)printf(" %d",x);puts("");}fprintf(stderr,"%d %zu\n",n,cur.size());if(n==N)break;set<G>nx;for(auto&g:cur)for(int s=0;s<(1<<n);s++){G h=g;h.push_back(s);for(int u=0;u<n;u++)if(s>>u&1)h[u]|=1<<n;if((m==1||m==2)&&clawv(h))continue;if((m==2||m==3)&&netf(h))continue;nx.insert(canon(h));}cur.swap(nx);}}
