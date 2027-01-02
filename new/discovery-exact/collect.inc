unordered_map<Key,vector<Cost>,Hash> tables;
Cost freeValue(S s,H h,int f);
void collect(S s,H h,vector<Cost>&v){
 const int n=s.count();
 v.assign(12096,{0,INF});
 vector<int> q[128];bitset<12096> fixed;
 for(int f=0;f<12096;f++){
   int x=0;for(int a:chart[f].v)if(!h[a]&&(s&hits[a]).any()){x=a;break;}
   if(!x)continue;
   fixed.set(f);S p=s&hits[x];
   Cost a=freeValue(p,grow(h,x),f);
   if(p!=s)a=add(a,freeValue(s^p,h,f));
   v[f]=a;assert(a.c<128);q[a.c].push_back(f);
 }
 for(int d=0;d<128;d++)for(int f:q[d])if(v[f].c==d){
   for(int g:chart[f].to)if(!fixed[g]&&v[g].c>d+n){
     assert(d+n<128);v[g].c=d+n;q[d+n].push_back(g);
   }
 }
 for(int d=0;d<128;d++)for(int f:q[d])if(!fixed[f]&&v[f].c==d){
   int a=0;
   for(int g:chart[f].to)if(v[g].c<d)a=op(a,v[g].e,0);
   assert(a);v[f].e=op(a,0,n);
 }
 for(auto a:v)assert(a.e);
}
