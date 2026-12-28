import math
def L3(Ge,Gl): return (Ge-Gl)/(Ge+Gl)   # Ge at t' (earlier), Gl at t (later)
G0,G1,G2=3.0,2.0,2.5
x=L3(G0,G1);y=L3(G1,G2)
print("shrink 3->2:",x,"tanh form",math.tanh(0.5*(math.log(G0)-math.log(G1))))
print("compose",L3(G0,G2),(x+y)/(1+x*y))
G=lambda m: 2+math.exp(-m); dm=1e-4; m=0.3
print("limit L3/dm",L3(G(m),G(m+dm))/dm,"-(1/2)dlnG/dm",-0.5*(-math.exp(-m))/G(m))
