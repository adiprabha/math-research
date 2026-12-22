#pragma once
#include "common.h"
typedef __int128 I; typedef map<u64,I> X; // key: sum 16^(block size-1); value: number of partitions of V into stable blocks of that type
struct XC{const G&g;unordered_map<u32,vector<pair<u64,u64>>> memo;XC(const G&g):g(g){}
 const vector<pair<u64,u64>>& f(u32 S){auto it=memo.find(S);if(it!=memo.end())return it->second;vector<pair<u64,u64>>r;if(!S)r={{0,1}};else{int v=CT(S);vector<u32>st;stabrec(g,1u<<v,S&~(1u<<v)&~g.a[v],st);unordered_map<u64,u64>m;for(u32 s:st){u64 k=1ull<<(4*(PC(s)-1));for(auto&x:f(S&~s))m[x.first+k]+=x.second;}r.assign(m.begin(),m.end());}
  return memo[S]=r;}};
inline X XG(const G&g){XC c(g);X r;for(auto&p:c.f(g.all()))r[p.first]=p.second;return r;}
// hit counts of injections A->B : cnt[k]
inline void hits(const G&g,const vector<int>&A,const vector<int>&B,vector<u64>&cnt){cnt.assign(A.size()+1,0);vector<int>us(B.size(),0);function<void(size_t,int)>rec=[&](size_t i,int h){if(i==A.size()){cnt[h]++;return;}for(size_t j=0;j<B.size();j++)if(!us[j]){us[j]=1;rec(i+1,h+!g.e(A[i],B[j]));us[j]=0;}};rec(0,0);}
inline vector<int> vec(u32 S){vector<int>r;FOR(v,S)r.push_back(v);return r;}
// G_K : vertices of K (subset of A) anticomplete to B, rest of A complete to B
inline G Gsplit(const G&g,u32 A,u32 B,u32 Kk){G r=g;FOR(a,A)FOR(b,B){bool e=!(Kk>>a&1);r.a[a]=e?r.a[a]|1u<<b:r.a[a]&~(1u<<b);r.a[b]=e?r.a[b]|1u<<a:r.a[b]&~(1u<<a);}return r;}
