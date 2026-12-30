// Enumerate all labeled F2 tables through seven items. Decide the premise
// by comparing sets of separated probe pairs. No product formula in the test.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
int main(){
 cout << "n,witnessed,closed,closed_distinct_rows,closed_edges,valid_triples_in_closed,local_failure_tables,at_least_one_agreement_cut,antichain,antichain_with_local_failure\n";
 for(int n=2;n<=7;n++){
   int m=n*(n-1)/2;
   array<unsigned,128> sep{};
   for (int w=0; w<(1<<n); ++w){
     int k=0;
     for(int i=0;i<n;++i) for(int j=i+1;j<n;++j,++k)
       if(((w>>i)&1)!=((w>>j)&1))sep[w]|=1u<<k;
   }
   uint64_t closed=0, distinct=0, edges=0, triples=0, local=0, cut=0, antichain=0, both=0;
   for(int g=1; g<(1<<m); ++g){
     int k=0; array<int,7> row{};
     for(int i=0;i<n;++i) for(int j=i+1;j<n;++j,++k)
       if(g>>k&1){ row[i]|=1<<j; row[j]|=1<<i; }
     bool ok=true, bad=false, simple=true, nonconstant=false, allSum=true;
     int terms=0,hit=0;
     for(int i=0;i<n;++i) for(int j=i+1;j<n;++j){
       int x=row[i],y=row[j];
       if(x==y)simple=false;
       if(!(x>>j&1))continue;
       ++hit;
       unsigned X=sep[x],Y=sep[y];
       bool has=false, sumHere=false;
       if (X!=Y) nonconstant=true;
       for(int t=0;t<n;++t){
         int z=row[t]; unsigned Z=sep[z];
         bool joint=!(Z&~(X|Y)) && (Z&~X) && (Z&~Y);
         bool recover=!(Y&~(X|Z)) && !(X&~(Y|Z));
         if(joint){ has=true; ++terms; if(!recover || z!=(x^y))bad=true; }
         if(z==(x^y)){assert(joint && recover);sumHere=true;}
       }
       allSum&=sumHere;ok&=has;
     }
     bool minimal=true;
     for(int i=0;i<n;++i)if(row[i])
       for(int j=0;j<n;++j)
         if(row[i]!=row[j] && !(row[i]&~row[j])) minimal=false;
     antichain+=minimal; both+=(minimal && bad);
     assert(!ok || minimal);
     assert(allSum==ok);
     if (ok){assert(!bad);++closed; distinct+=simple; edges+=hit; triples+=terms;}
     local+=bad; cut+=nonconstant;
   }
   cout<<n<<','<<((1<<m)-1)<<','<<closed<<','<<distinct<<','<<edges<<','<<triples<<','<<local<<','<<cut<<','<<antichain<<','<<both<<'\n';
 }
}
