# Strings of one kind on the triangle net: N beads, sum of ways P = (a, b), norm a^2 + a b + b^2, M^2 = N^2 - norm. Two strings meet and pass beads: N and P of both together stay.
# How many meetings can end otherwise than they began, with each string of the same M as before?
BEGIN{ for(MM=1;MM<=64;MM++){ delete S; n=0; for(N=1;N<=L;N++)for(a=-N;a<=N;a++)for(b=-N;b<=N;b++){q=a*a+a*b+b*b; if(N*N-q==MM){n++; X[n]=N;A[n]=a;B[n]=b}}
 delete C; tot=0; for(i=1;i<=n;i++)for(j=i+1;j<=n;j++){k=(X[i]+X[j])" "(A[i]+A[j])" "(B[i]+B[j]); C[k]++; tot++; if(MM==64&&C[k]==2&&!(ex))ex=k}
 more=0; for(k in C)if(C[k]>1)more+=C[k]; if(tot&&(MM==1||MM==3||MM==4||MM==9||MM==12||MM==16||MM==25||MM==49||MM==64))printf "M^2=%d: %d strings up to %d beads, %d pairs that meet, %d can end otherwise (%.0f%%)\n",MM,n,L,tot,more,100*more/tot}
 print "an example for M=8, total N, P:",ex; split(ex,e," "); for(i=1;i<=n;i++)for(j=i+1;j<=n;j++)if(X[i]+X[j]==e[1]&&A[i]+A[j]==e[2]&&B[i]+B[j]==e[3])printf "  (%d; %d,%d) + (%d; %d,%d)\n",X[i],A[i],B[i],X[j],A[j],B[j]}
