from hp import *
lab,x,q=pickle.load(open('cross_1.pkl','rb')); f,r,_,l=pickle.load(open('best_quad36_1.pkl','rb')); x1=np.maximum(r[4],1e-13); x1=x1/x1.max()
def solve_hp(xi):
    z,A,v=F.solve(np.array(xi,float)/max(xi)); return z,A,v
def neg_hp(xi):
    # refine (z,A,v) to 40 digits on orbits is not needed: v from floats is good to 1e-15; count negatives with 50 digits and report the size of the smallest eigenvalue
    z,A,v=solve_hp(xi); E,_=mp.eigsy(Kmat([mp.mpf(float(t)) for t in v])); ev=[E[i] for i in range(n)]; return sum(1 for e in ev if e<0),min(ev,key=abs)
for t in (0,.1,.2,.3,.34,.36,.4,.6):
    xi=[int(round(float(u)**(1-t)*10**9)) for u in x1]; xi=[max(1,u) for u in xi]; g,e=neg_hp(xi); print('t',t,'whole-number start: largest',max(xi),'smallest',min(xi),'| negatives',g,'| smallest eigenvalue',mp.nstr(e,4))
t=.2; m=lab.max()+1; xi=[max(1,int(round(float(u)**(1-t)*10**9))) for u in x1]; print([ (int((lab==o).sum()),format(F.S[int(np.where(lab==o)[0][0])],'06b'),xi[int(np.where(lab==o)[0][0])]) for o in range(m)])
