# The family table (run 73): where do different starts go, and is the end even or like heat? The number of classes is read off the lines.
/^kin/{C=NF-4; b=int(C/3*$2); if(b>C-1)b=C-1; n[b]++; for(i=0;i<C;i++)M[i,b]+=$(4+i)}
function step(  i,b,s){s=0; for(i=0;i<C;i++){w[i]=0; for(b=0;b<C;b++)w[i]+=M[i,b]*v[b]; s+=w[i]} for(i=0;i<C;i++)v[i]=w[i]/s; return s}
function say(t,  i){printf "%-34s",t; for(i=0;i<C;i++)printf " %.3f",v[i]; print ""}
function far(  i,d){d=0; for(i=0;i<C;i++)d+=(v[i]>e[i]?v[i]-e[i]:e[i]-v[i]); return d/2}
END{for(b=0;b<C;b++)for(i=0;i<C;i++)M[i,b]/=n[b]
for(i=0;i<C;i++)v[i]=1/C; for(k=0;k<500;k++)r=step(); for(i=0;i<C;i++)e[i]=v[i]; printf "growth %.3f\n",r; say("the end")
for(j=1;j<=6;j++)st[j]=int((j-1)*(C-1)/5+.5); for(j=1;j<=6;j++){for(i=0;i<C;i++)v[i]=(i==st[j]); printf "all in class %2d at first; share out of place after 1..8 cuts:",st[j]; for(k=0;k<8;k++){step(); printf " %.3f",far()} print ""}
# the zone: how many waves there are in each class, and their mean 1/beat (tick^2 = 0.0367 of a coarse link^2, before the cut)
N=60; for(x=0;x<N;x++)for(y=0;y<N;y++)for(z=0;z<N;z++){a=sin(3.14159265*(x+.5)/N/2)^2+sin(3.14159265*(y+.5)/N/2)^2+sin(3.14159265*(z+.5)/N/2)^2; b=int(C/3*a); if(b>C-1)b=C-1; Z[b]++; q=sqrt(0.33/9*a); H[b]+=1/(2*atan2(q,sqrt(1-q*q))); t++; h+=1/(2*atan2(q,sqrt(1-q*q)))}
printf "%-34s","even: acts per wave alike"; for(i=0;i<C;i++)printf " %.3f",Z[i]/t; print ""; printf "%-34s","heat: energy per wave alike"; for(i=0;i<C;i++)printf " %.3f",H[i]/h; print ""
printf "%-34s","acts per wave beside even"; for(i=0;i<C;i++)printf " %.3g",e[i]/(Z[i]/t); print ""; d=0;g=0;for(i=0;i<C;i++){x=e[i]-Z[i]/t; d+=x>0?x:-x; x=e[i]-H[i]/h; g+=x>0?x:-x} printf "share out of place: beside even %.2f, beside heat %.2f\n",d/2,g/2
printf "power of the length for old short news: growth %.2f gives %.2f; 0.59 gives %.2f; the worst, 0.73, gives %.2f\n",r,3-log(r)/log(3),3-log(.59)/log(3),3-log(.73)/log(3)}
