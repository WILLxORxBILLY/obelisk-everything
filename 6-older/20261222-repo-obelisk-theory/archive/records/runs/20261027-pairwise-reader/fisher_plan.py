# SPDX-License-Identifier: MIT
"""tracker #50. Planning arithmetic for predictions.md, written and run by quintus-prime BEFORE
pairwise_sim.py existed. m = 64 and 128 (N = 200) added before the extension ran. No comparison is simulated here: it evaluates the Fisher information of one
probit (Thurstone case V) comparison and the two approximations used in predictions.md. Standard library.
"""
import math
def phi(u): return math.exp(-u*u/2)/math.sqrt(2*math.pi)
def Phi(u): return 0.5*math.erfc(-u/math.sqrt(2))
def J(u):
    p=Phi(u); return phi(u)**2/(p*(1-p)) if 0<p<1 else 0.0
du=1e-3
C=2*sum(J(i*du)*du for i in range(1,12000))+J(0)*du
D=sum(i*du*J(i*du)*du for i in range(1,12000))
print("J(0)=%.4f C=int J=%.4f D=int_0^inf uJ=%.4f"%(J(0),C,D))
for u in (0.25,0.5,1,1.5,2,3,4): print(" J(%.2f)=%.3f"%(u,J(u)))
print("\nRANDOM pairing (noise-limited local + global drift; bracket regime 0.58/(m+1))")
for N in (60,200):
  for s in (0.05,0.1,0.2):
    row=[]
    for m in ((2,4,8,16,32) if N==60 else (2,4,8,16,32,64,128)):
      loc=s/(C*m); glob=1/(6*N*m*D); br=(0.577/(m+1))**2
      tot=math.sqrt(min(loc,0.083)+glob) ; tb=math.sqrt(min(br,0.083)+glob)
      row.append("m=%d fisher %.3f bracket %.3f glob %.3f"%(m,math.sqrt(loc),math.sqrt(br),math.sqrt(glob)))
    print(N,s); [print("   ",r) for r in row]
print("\nADAPTIVE (ideal sorted band, m/2 unique neighbours per side)")
for N in (60,200):
  for s in (0.05,0.1,0.2):
    for m in ((2,4,8,16,32) if N==60 else (2,4,8,16,32,64,128)):
      ks=range(1,m//2+1)
      info=2*sum(J(k/(N*s)) for k in ks)/s**2   # own info, partners known
      G=sum(k*J(k/(N*s)) for k in ks)/s**2
      R=(N-1)/G
      loc=1/info; glob=R/6
      print(" N=%d s=%.2f m=%2d local %.4f glob(trans) %.4f total %.4f  span sd %.3f"%(N,s,m,math.sqrt(loc),math.sqrt(glob),math.sqrt(loc+glob),math.sqrt(R)))
