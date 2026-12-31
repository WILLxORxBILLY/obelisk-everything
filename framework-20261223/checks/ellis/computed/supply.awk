# The amounts, and not only the shape: at each cut the short news gives M v, and long news (first length L links, three times longer at each cut) adds 0.6 / L^3, spread as in long20. Does the shape still go to the end of ends.awk?
FNR==NR{if(/^kin/){m++; for(i=0;i<12;i++)s[i]+=$(4+i)} next}
/^kin/{b=int(4*$2); if(b>11)b=11; n[b]++; for(i=0;i<12;i++)M[i,b]+=$(4+i)}
END{for(i=0;i<12;i++)S+=s[i]; for(i=0;i<12;i++)s[i]/=S; for(b=0;b<12;b++)for(i=0;i<12;i++)M[i,b]/=n[b]
for(i=0;i<12;i++)e[i]=1; for(k=0;k<500;k++){t=0; for(i=0;i<12;i++){w[i]=0; for(b=0;b<12;b++)w[i]+=M[i,b]*e[b]; t+=w[i]} for(i=0;i<12;i++)e[i]=w[i]/t}
L=20; for(i=0;i<12;i++)v[i]=0; for(k=1;k<=10;k++){t=0; for(i=0;i<12;i++){w[i]=0.6/L^3*s[i]; for(b=0;b<12;b++)w[i]+=M[i,b]*v[b]; t+=w[i]} d=0; for(i=0;i<12;i++){v[i]=w[i]; x=w[i]/t-e[i]; d+=x>0?x:-x} printf "cut %2d: all short news %.3e, times %.3f; share out of place %.3f\n",k,t,o?t/o:0,d/2; o=t; L*=3}}
