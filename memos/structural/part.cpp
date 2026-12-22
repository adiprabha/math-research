#include "common.h"
int main(){string s;long t=0,bad=0;while(cin>>s){G g=dec(s);if(alpha(g)<4)continue;t++;int n=g.n;bool ok=false;
 vector<int>o={0};for(int i=0;i<(int)o.size();i++)for(int y=0;y<n;y++)if(g.e(o[i],y)&&find(o.begin(),o.end(),y)==o.end())o.push_back(y);
 for(int m=4;m<=n&&!ok;m++){vector<int>f(n,-1);function<bool(int)>r=[&](int i){if(i==n)return true;int v=o[i];for(int c=0;c<m;c++){if(i==0&&c)break;bool k=true;for(int j=0;j<i&&k;j++){int w=o[j],d=(c-f[w]+m)%m;if(d==0?!g.e(v,w):(d!=1&&d!=m-1&&g.e(v,w)))k=false;}if(k){f[v]=c;if(r(i+1))return true;}}return false;};ok=r(0);}
 if(!ok){bad++;if(bad<4)printf("no cyclic consecutive partition %s\n",s.c_str());}}printf("alpha>=4: %ld, without partition: %ld\n",t,bad);}
