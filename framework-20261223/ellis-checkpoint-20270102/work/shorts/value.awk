# what a wave of each class will make later, to scale: the left own vector of the family table (for the choice that looks ahead)
/^kin/{b=int(2*$2); n[b]++; for(i=0;i<6;i++) M[i,b]+=$(4+i)}
END{for(b=0;b<6;b++)for(i=0;i<6;i++)M[i,b]/=n[b]; for(i=0;i<6;i++)v[i]=1; for(k=0;k<300;k++){s=0;t=0; for(b=0;b<6;b++){w[b]=0; for(i=0;i<6;i++)w[b]+=M[i,b]*v[i]; s+=w[b]; t+=v[b]} for(i=0;i<6;i++)v[i]=w[i]/s*1000000} for(i=0;i<6;i++){x=int(v[i])+1; printf "%s%d",(i?",":"far:"),x} print ""; print "growth",s/t*1 > "/dev/stderr"}
