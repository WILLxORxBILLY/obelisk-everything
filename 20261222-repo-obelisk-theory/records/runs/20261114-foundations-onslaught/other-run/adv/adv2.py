import math, random
def R(k1,k2,L):
    a=math.pi*L*(k1-k2); b=math.pi*L*(k1+k2)
    if b>600: return math.exp(a-b)*(1-math.exp(-2*a))/(1-math.exp(-2*b))
    return abs(math.sinh(a)/math.sinh(b))
def rho(k1,k2,L): return R(k1,k2,L)**2
# 1 investigate bad
random.seed(1); cats={"fd_noise_rho_tiny":0,"fd_vs_analytic_rel":0,"sign_neg_real":0}; n=0; ex=[]
for _ in range(20000):
    k2=random.uniform(0.01,5); k1=k2+random.uniform(1e-3,5); L=random.uniform(0.005,3)
    if math.pi*L*(k1+k2)>300: continue
    h=1e-6*max(1,k1)
    fd=(rho(k1+h,k2,L)-rho(k1-h,k2,L))/(2*h)
    u=math.pi*L
    s=math.sinh; c=math.cosh
    an=2*(s(u*(k1-k2))/s(u*(k1+k2)))*u*s(2*u*k2)/s(u*(k1+k2))**2
    n+=1
    if an<=0: cats["sign_neg_real"]+=1
    if abs(fd-an)>1e-4*abs(an)+1e-10:
        cats["fd_vs_analytic_rel"]+=1
        if len(ex)<4: ex.append((k1,k2,L,fd,an))
print(n,cats,ex)
