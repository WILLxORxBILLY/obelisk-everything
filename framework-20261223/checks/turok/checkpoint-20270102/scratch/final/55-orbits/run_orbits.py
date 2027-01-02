"""Builds orbits.c (needs the nauty library: apt package libnauty-dev) and checks it on every pattern with a complete list:
the sum over symmetry classes of |G| / |Aut| must equal the number of labelled codes (enum.c / enum3.c / classify3.py)."""
import subprocess, sys, json
subprocess.run(['gcc','-O2','-o','orbits','orbits.c','-lnauty'],check=True,capture_output=True)
known={'d4+d4+e8+d10+d10+d10':576,'d4+d6+d6+d6+d12+d14':1152,'d4+d4+d8+e7+e7+e7+e7':10368,'d6+d6+d6+d12+d14':18432,
       'd6+d6+d10+d10+d10':1416960,'d6+d6+d6+d6+d6+e7+e7':2749440}
for p,n in known.items():
    subprocess.run([sys.executable,'frame.py',p,p+'.frame'],check=True,capture_output=True)
    subprocess.run([sys.executable,'prep.py',p,p+'.bin'],check=True,capture_output=True)
    j=json.loads(subprocess.run(['./orbits',p+'.frame',p+'.bin'],check=True,capture_output=True,text=True).stdout)
    print('%-26s symmetry classes %3d; labelled codes %9d; complete list %9d; equal: %s'%(p,j['classes'],j['labelled_codes'],n,j['labelled_codes']==n),flush=True)
