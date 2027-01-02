# mean of what is born in each of 12 classes, as shares, and in all
/^kin/{n++; for(i=0;i<12;i++){m[i]+=$(4+i); t+=$(4+i)}} END{printf "%d waves, born in all %.3e; shares",n,t/n; for(i=0;i<12;i++)printf " %.3f",m[i]/t; print ""}
