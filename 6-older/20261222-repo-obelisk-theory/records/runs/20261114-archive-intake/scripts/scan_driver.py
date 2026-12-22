import sys,subprocess
S=sys.argv[1]; status=sys.argv[2]; out=sys.argv[3]
args=[]
for l in open(S+'/compare.tsv').read().splitlines()[1:]:
    z,p,n,h,st=l.split('\t')[:5]
    if st==status: args.append(f'{z}/{p}={S}/x/{z}/{p}')
subprocess.run([sys.executable,'-I',S+'/scripts/scan.py',S+'/handle.txt',out]+args,check=True)
