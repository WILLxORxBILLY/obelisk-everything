#define main prior_editor
#include "edit.cpp"
#undef main

// Turn every product into a source, with its two operands required as outputs.
Net open_net(const Net&raw){
 Net g=raw;
 for(int i=0;i<(int)raw.size();++i)if(raw[i].type==3){
  for(int j:raw[i].r)g.push_back({{j},2});
  g[i]={{},0};
 }
 return g;
}
Net transpose(const Net&g){
 Net t(g.size());
 for(int i=0;i<(int)g.size();++i){
  t[i].type=2-g[i].type;
  for(int j:g[i].r)t[j].r.push_back(i);
 }
 return t;
}
Net close_net(const Net&g){
 Row source(15,-1),target;int z=0;
 for(int i=0;i<(int)g.size();i++){
  if(g[i].type==0){if(z<15)source[z]=i;else source.push_back(i);z++;}
  if(g[i].type==2)target.push_back(i);
 }
 assert(target.size()==64+2*(source.size()-15));
 Net out(15,Node{{},0});Row id(g.size(),-1);
 for(int j=0;j<15;++j)id[source[j]]=j;
 bool ok=true;
 function<int(int)> emit=[&](int k){
  if(id[k]!=-1)return id[k];
  if(g[k].type==0||!ok){ok=false;return 0;}
  if(g[k].r.size()==1)return id[k]=emit(g[k].r[0]);
  Row row;
  for(int j:g[k].r)row.push_back(emit(j));
  id[k]=out.size();out.push_back({row,1});return id[k];
 };
 for(int i=15;i<(int)source.size();i++){
  int x=emit(target[64+2*(i-15)]),y=emit(target[65+2*(i-15)]);
  if(!ok)return {};
  id[source[i]]=out.size();out.push_back({{x,y},3});
 }
 for(int j=0;j<64;j++){int x=emit(target[j]);out.push_back({{x},2});}
 return out;
}
int main(int argc,char**argv){
 rng.seed(atoi(argv[1]));Net raw;read(raw);Net g=open_net(raw);
 squeeze(g);
 int init=price(g),best=init;Net record=g;save(close_net(g),argv[3]);
 int rounds=atoi(argv[2]),fails=0;
 for(int r=0;r<rounds;r++){
  bool tr=(r/8)%2;
  Net w=tr?transpose(g):g;
  squeeze(w);
  if(r){
   auto us=users(w);Row ids;
   for(int j=0;j<(int)w.size();j++)if(!marked(w,j,us)&&us[j].size()<=3)ids.push_back(j);
   shuffle(ids.begin(),ids.end(),rng);
   int left=pick(12);Row lock(w.size(),0);
   for(int i:ids){
    if(!left--)break;
    if(lock[i])continue;
    for(int v:w[i].r)lock[v]=1;
    for(int j:us[i])lock[j]=1;
    drop(w,i,us[i]);
   }
  }
  squeeze(w);
  for(int h=0;h<6;h++){
   int step=improve(w,h==0&&r);
   step+=pairup(w);
   squeeze(w);
   if(!step)break;
  }
  if(tr){w=transpose(w);squeeze(w);}
  int v=price(w);
  int d=v-price(g);
  if(d<=0||pick(1000)<(int)(1000*exp(-d/0.5))){
   Net out=close_net(w);
   if(out.empty()){fails++;continue;}
   if(v<best){best=v;record=w;save(out,argv[3]);cerr<<r<<" "<<v<<"\n";}
   g=move(w);
  }
  if(price(g)>best+4)g=record;
 }
 cout<<init<<" "<<best<<" "<<examined<<" "<<fails<<"\n";
}
