// reads graph6 connected graphs; exact 64-bit integer two-part coefs F(a,b)=sum_{|S|=a}u(S)u(S^c)-u(G) (=2c if a=b)
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned U;
static ll T[1<<13],A[1<<13];
int main(int argc,char**argv){ int amin=3,amax=3; bool wantnet=false; string mode=argc>1?argv[1]:"cn"; // cn or net
 if(argc>2){amin=amax=atoi(argv[2]);}
 string s; ll cnt=0; map<pair<int,int>,ll> mn,eq,neg; map<pair<int,int>,pair<double,string>> br; map<pair<int,int>,string> mg,ng;
 int n=0; map<pair<int,int>,vector<string>> eqg;
 while(getline(cin,s)){ n=s[0]-63; U adj[13]={0}; int k=0; for(int j=0;j<n;j++)for(int i=0;i<j;i++,k++) if((s[1+k/6]-63)>>(5-k%6)&1){adj[i]|=1u<<j;adj[j]|=1u<<i;}
  U full=(1u<<n)-1; bool ok=true; bool a4=false; int al=1; vector<U> st;
  for(int i=0;i<n;i++){ st.push_back(1u<<i);} 
  vector<array<int,3>> tri;
  for(int i=0;i<n&&ok;i++)for(int j=i+1;j<n&&ok;j++) if(!(adj[i]>>j&1)){ al=max(al,2); st.push_back(1u<<i|1u<<j);
    for(int l=j+1;l<n;l++) if(!((adj[i]|adj[j])>>l&1)){ al=max(al,3); st.push_back(1u<<i|1u<<j|1u<<l); if(adj[i]&adj[j]&adj[l]){ok=false;break;}
      U r=full&~(adj[i]|adj[j]|adj[l]|1u<<i|1u<<j|1u<<l); if(r)a4=true; } }
  if(!ok) continue; if(a4) continue;
  if(al<amin||al>amax) continue;
  bool net=false;
  for(int x=0;x<n&&!net;x++)for(int y=x+1;y<n&&!net;y++)if(adj[x]>>y&1)for(int z=y+1;z<n&&!net;z++)if((adj[x]&adj[y])>>z&1){
    U X=adj[x]&~adj[y]&~adj[z]&~(1u<<y|1u<<z),Y=adj[y]&~adj[x]&~adj[z]&~(1u<<x|1u<<z),Z=adj[z]&~adj[x]&~adj[y]&~(1u<<x|1u<<y);
    for(int p=0;p<n&&!net;p++)if(X>>p&1)for(int q=0;q<n&&!net;q++)if((Y&~adj[p])>>q&1) if(Z&~adj[p]&~adj[q]) net=true; }
  if(!net) continue; cout<<s<<"\n"; continue; 
  if(mode=="list"){}
  if(al>3){ fprintf(stderr,"alpha>3 unsupported\n"); return 1;}
  cnt++;
  // A(S) acyclic orientations, T(S)
  vector<vector<U>> by(n); for(U t:st) by[__builtin_ctz(t)].push_back(t);
  A[0]=1; T[0]=0;
  for(U S=1;S<=full;S++){ ll x=0; for(U t:st) if((t&~S)==0) x+=(__builtin_popcount(t)&1)?A[S^t]:-A[S^t]; A[S]=x;
    ll y=0; for(U t:by[__builtin_ctz(S)]) if((t&~S)==0) y+=(__builtin_popcount(t)&1)?A[S^t]:-A[S^t]; T[S]=y; }
  vector<ll> F(n,0); for(U S=1;S<full;S++) F[__builtin_popcount(S)]+=T[S]*T[full^S];
  ll u=n*T[full]; if(mode=="cn"&&argc>3) cout<<s<<"\n";
  for(int b=1;b<=n/2;b++){ int a=n-b; ll f=a*b*F[a]-u; auto p=make_pair(a,b); if(a==b){ if(f&1) abort(); }
    double r=double(f)/u; if(!br.count(p)||r<br[p].first) br[p]={r,s};
    ll c=a==b?f/2:f; if(!mn.count(p)||c<mn[p]) mn[p]=c,mg[p]=s; if(c==0){eq[p]++; if(eqg[p].size()<6) eqg[p].push_back(s);} if(c<0){neg[p]++; ng[p]=s; if(mode=="net"&&argc>3) cout<<s<<" ("<<a<<","<<b<<") "<<c<<"\n";} }
 }
 fprintf(stderr,"n=%d mode=%s graphs=%lld\n",n,mode.c_str(),cnt);
 for(auto&q:mn){ auto p=q.first; fprintf(stderr," (%d,%d) min c=%lld [%s]  minratio F/u=%.4f [%s]  zero=%lld neg=%lld %s :",p.first,p.second,q.second,mg[p].c_str(),br[p].first,br[p].second.c_str(),eq[p],neg[p],ng[p].c_str()); for(auto&g:eqg[p])fprintf(stderr," %s",g.c_str()); fprintf(stderr,"\n"); }
}
