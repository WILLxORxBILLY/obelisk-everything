import random
random.seed(2);R=random.uniform
X,S=4,3
inS=[[R(0,.3) for s in range(S)] for x in range(X)];outS=[[R(0,.3) for x in range(X)] for s in range(S)]
cast=[R(0,2) for x in range(X)];own=[R(0,1) for s in range(S)];sup=[R(0,1) for x in range(X)]
lp=[R(0,.5) for x in range(X)];ls=[R(0,.5) for s in range(S)]
arr=[sum(inS[x][s]*cast[x] for x in range(X)) for s in range(S)]
rho=[R(0,1) for s in range(S)];back=[rho[s]*arr[s] for s in range(S)];taken=[arr[s]-back[s] for s in range(S)]
ret=[sum(outS[s][x]*(back[s]+own[s]) for s in range(S)) for x in range(X)]
placeRate=[sup[x]-cast[x]+ret[x]-lp[x] for x in range(X)]
lostIn=sum((1-sum(inS[x]))*cast[x] for x in range(X));lostOut=sum((1-sum(outS[s]))*(back[s]+own[s]) for s in range(S))
lhs=-sum(placeRate)
rhs=sum(arr[s]-(back[s]+own[s]) for s in range(S))+lostIn+lostOut+sum(lp)-sum(sup)
print("-dU/dt",lhs,"surface net + medium loss + place loss - supply",rhs)
kap=0.6
tot_book=sum(placeRate)+sum(taken[s]-own[s]-ls[s] for s in range(S))
tot_k=sum(placeRate)+sum(kap*taken[s]-own[s]-ls[s] for s in range(S))
bal=sum(sup)-(lostIn+lostOut+sum(lp)+sum(ls))
print("book total",tot_book,"supply-losses",bal,"with kappa .6",tot_k,"missing",(1-kap)*sum(taken))
