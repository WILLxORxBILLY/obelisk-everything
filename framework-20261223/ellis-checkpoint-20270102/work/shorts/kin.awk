# the family table: from class b (columns) to class i (rows), means over the waves; growth = its greatest own value. K classes (6 if not said)
BEGIN{if(!K)K=6}
/^kin/{b=int(K/3*$2); if(b>K-1)b=K-1; n[b]++; o[b]+=$3; for(i=0;i<K;i++) M[i,b]+=$(4+i)}
END{for(b=0;b<K;b++){printf "class %d: %d waves",b,n[b]; if(n[b]){printf ", own %.2f, born",o[b]/n[b]; t=0; for(i=0;i<K;i++){M[i,b]/=n[b]; if(K==6)printf " %.4f",M[i,b]; t+=M[i,b]} printf "  sum %.3f",t} print ""}
for(i=0;i<K;i++)v[i]=1; for(k=0;k<400;k++){s=0;t=0; for(i=0;i<K;i++){w[i]=0; for(b=0;b<K;b++)w[i]+=M[i,b]*v[b]; s+=w[i]; t+=v[i]} l=s/t; for(i=0;i<K;i++)v[i]=w[i]/s} printf "growth %.4f; mix",l; for(i=0;i<K;i++)printf " %.3f",v[i]; print ""}
