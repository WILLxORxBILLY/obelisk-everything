# mean of all that comes from one short wave, generation by generation
{g=$2; R=$NF; if(g==0)w=1; w*=R; s[g]+=w; n[g]++} END{for(g=0;g<4;g++)if(n[g])printf "after %d births: %.3f (%d)  ",g+1,s[g]/n[g],n[g]; print ""}
