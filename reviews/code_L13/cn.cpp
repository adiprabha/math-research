// stdin graph6 -> stdout CN-free ones, appended " alpha"
#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
int main(){string s;while(getline(cin,s)){int n=s[0]-63;U a[16]={0};int k=0;
 for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1){a[i]|=1u<<j;a[j]|=1u<<i;}
 bool ok=true;
 for(int c=0;c<n&&ok;c++)for(int x=0;x<n&&ok;x++)if(a[c]>>x&1)for(int y=x+1;y<n&&ok;y++)if((a[c]>>y&1)&&!(a[x]>>y&1))
   if((a[c]&~a[x]&~a[y])>>(y+1))ok=false;
 for(int p=0;p<n&&ok;p++)for(int q=p+1;q<n&&ok;q++)if(a[p]>>q&1)for(int r=q+1;r<n&&ok;r++)if((a[p]&a[q])>>r&1){
  U T=1u<<p|1u<<q|1u<<r;U X=a[p]&~a[q]&~a[r]&~T,Y=a[q]&~a[p]&~a[r]&~T,Z=a[r]&~a[p]&~a[q]&~T;
  for(int x=0;x<n&&ok;x++)if(X>>x&1)for(int y=0;y<n&&ok;y++)if((Y&~a[x])>>y&1)if(Z&~a[x]&~a[y])ok=false;}
 if(!ok)continue;
 int al=0;for(U S=0;S<(1u<<n);S++){if(__builtin_popcount(S)<=al)continue;bool st=true;for(int i=0;i<n&&st;i++)if((S>>i&1)&&(a[i]&S))st=false;if(st)al=__builtin_popcount(S);}
 cout<<s<<" "<<al<<"\n";}}
