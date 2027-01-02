#define main exchangeMain
#include "exchange.cpp"
#undef main
int extra[12096][4];
int multiple(int a,int n){
    if(n==1)return a;
    int b=multiple(a,n/2);int z=op(b,b,-1);return n%2?op(a,z,-1):z;
}
// Full signed chart revelation at every stop. After the horizon we
// retain only compulsory motion and the need to reach a candidate exit.
int lower(S s,H h,int f,int t){
    if(h.count()==16)return extra[f][0];
    U k=key(s,h,f,t);auto i=built.find(k);if(i!=built.end())return i->second;
    for(int x:chart[f].v)if(!h[x]){
        S p=s&hits[x];if(!p.any())continue;
        int a=lower(p,grow(h,x),f,t);
        if(s!=p)a=op(a,lower(s^p,h,f,t),-1);
        return built[k]=a;
    }
    if(t==0){
        int need=h.count()==1?3:h.count()==2?2:1;
        return built[k]=multiple(extra[f][need],s.count());
    }
    int a=0;
    for(int g:chart[f].to)a=op(a,lower(s,h,g,t-1),0);
    return built[k]=op(a,0,s.count());
}
int main(int argc,char**argv){
    load("possible.ids");limit=atoi(argv[1]);assert(limit>0&&limit<10);
    graph.resize(N+1);
    for(int d=0;d<=10;d++)for(int f=0;f<12096;f++){
        int a=label[f]+1;
        if(d)for(int g:chart[f].to)a=op(a,op(park[g][d-1],0,1),0);
        park[f][d]=a;
        if(d==10){assert(a);extra[f][0]=a;}
    }
    for(int d=1;d<=3;d++)for(int f=0;f<12096;f++){
        int a=0;for(int g:chart[f].to)a=op(a,extra[g][d-1],0);
        extra[f][d]=op(a,0,1);
    }
    for(int f:roots){
        startNode.push_back(lower(full,zero,f,limit));
        if(startNode.size()%10==0)cerr<<startNode.size()<<" roots "<<built.size()<<" states "<<graph.size()<<" expressions"<<endl;
    }
    cerr<<"full "<<N<<" roots "<<built.size()<<" states "<<graph.size()<<" expressions"<<endl;
    Q gain=optimum();
    // Closure of the parking relaxation proves optimality for unbounded transfers.
    for(int f=0;f<12096;f++)for(int g:chart[f].to)
        assert(val[extra[f][0]]<=unit+val[extra[g][0]]);
    cout<<gain<<" "<<unit<<"\n";
    for(int f:roots)cout<<f<<" "<<val[label[f]+1]<<"\n";
}
