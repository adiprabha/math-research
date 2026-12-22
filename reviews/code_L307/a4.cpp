#include <bits/stdc++.h>
using namespace std;typedef unsigned u;int main(){string s;while(getline(cin,s)){int n=s[0]-63,k=0;vector<u>a(n,0);for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)a[i]|=1u<<j,a[j]|=1u<<i;
bool ok=false;u f=(1u<<n)-1;for(int i=0;i<n&&!ok;i++){u x=f&~a[i]&~((2u<<i)-1);for(u p=x;p&&!ok;p&=p-1){int j=__builtin_ctz(p);u y=x&~a[j]&~((2u<<j)-1);for(u q=y;q&&!ok;q&=q-1){int l=__builtin_ctz(q);if(y&~a[l]&~((2u<<l)-1))ok=true;}}}
if(ok)puts(s.c_str());}}
