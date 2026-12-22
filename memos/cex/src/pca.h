// connected G is proper circular-arc iff orientable as a local tournament (Skrien 1982): parity constraints on edge orientations
static bool isPCA(int n,const u32*a){int id[32][32],m=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>>j&1)id[i][j]=id[j][i]=m++;vector<int> p(m),d(m,0);iota(p.begin(),p.end(),0);function<int(int)> F=[&](int x){if(p[x]==x)return x;int r=F(p[x]);d[x]^=d[p[x]];p[x]=r;return r;};
 for(int v=0;v<n;v++)for(int u=0;u<n;u++)if(a[v]>>u&1)for(int w=u+1;w<n;w++)if((a[v]>>w&1)&&!(a[u]>>w&1)){int x=id[v][u],y=id[v][w];int par=1^(v<u)^(v<w);/*out(v,u)=o^(v>u)..*/int rx=F(x),ry=F(y);if(rx==ry){if((d[x]^d[y])!=par)return false;}else{p[rx]=ry;d[rx]=d[x]^d[y]^par;}}
 return true;}
