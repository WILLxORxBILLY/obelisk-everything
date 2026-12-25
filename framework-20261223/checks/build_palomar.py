# Compiles the four Palomar packages (2-core-and-proofs/20261222-repo-obelisk-palomar) with Lean 4.36.0 and
# Mathlib v4.36.0 from WORK/v6root, in a copy outside the repo, and prints the axioms of every
# Solution theorem. Usage: python3 -I build_palomar.py WORK REPO (after build_v6root.sh).
import os,re,subprocess,glob,sys
S=sys.argv[1]; REPO=sys.argv[2]
LEAN=S+'/lean-4.36.0-linux/bin/lean' if os.path.exists(S+'/lean-4.36.0-linux') else S+'/lean436/lean-4.36.0-linux/bin/lean'
base=subprocess.run(['bash','-c',f'cd {S}/v6root && PATH={os.path.dirname(LEAN)}:$PATH lake env printenv LEAN_PATH'],capture_output=True,text=True).stdout.strip()
for pkg in sorted(glob.glob(REPO+'/2-core-and-proofs/20261222-repo-obelisk-palomar/*/lakefile.toml')):
    d=os.path.dirname(pkg); name=os.path.basename(d)
    out=S+'/palomar_out/'+name; src=S+'/palomar_src/'+name
    subprocess.run(['rm','-rf',out,src]); os.makedirs(out); os.makedirs(os.path.dirname(src),exist_ok=True); subprocess.run(['cp','-r',d,src])
    mods={os.path.relpath(f,src)[:-5].replace('/','.'):f for f in glob.glob(src+'/**/*.lean',recursive=True) if '/.lake/' not in f}
    deps={m:[i for i in re.findall(r'^(?:public\s+|private\s+)?import\s+(?:all\s+)?(\S+)',open(f).read(),re.M) if i in mods] for m,f in mods.items()}
    order=[];seen=set()
    def v(m):
        if m in seen: return
        seen.add(m); [v(x) for x in deps[m]]; order.append(m)
    [v(m) for m in mods]
    print('==',name)
    for m in order:
        f=mods[m]; ol=out+'/'+m.replace('.','/')+'.olean'; os.makedirs(os.path.dirname(ol),exist_ok=True)
        txt=open(f).read()
        p=subprocess.run([LEAN,'-R',src,'-o',ol,f],cwd=src,capture_output=True,text=True,timeout=3000,env=dict(os.environ,LEAN_PATH=base+':'+out))
        o=p.stdout+p.stderr
        err=[l for l in o.splitlines() if 'error' in l]
        print('  ', 'ok' if p.returncode==0 and not err else 'FAIL', m, "(sorry)" if "declaration uses 'sorry'" in o else '', err[0][:160] if err else '')
    # axioms of the theorems in Solution
    sol=mods.get('Solution')
    if sol:
        names=re.findall(r'^\s*(?:@\[[^\]]*\]\s*)?(?:public\s+|private\s+|protected\s+)?(?:theorem|lemma)\s+(\S+)',open(sol).read(),re.M)
        probe=src+'/AxiomProbe.lean'
        ns=re.findall(r'^\s*namespace\s+(\S+)',open(sol).read(),re.M)
        pre=(ns[0]+'.') if ns else ''
        open(probe,'w').write('import Solution\n'+''.join(f'#print axioms {pre}{n}\n' for n in names))
        p=subprocess.run([LEAN,probe],cwd=src,capture_output=True,text=True,timeout=600,env=dict(os.environ,LEAN_PATH=base+':'+out))
        print('   theorems:', len(names), ' axioms:', sorted(set(l.split('axioms:')[-1].strip() if 'axioms:' in l else l.strip() for l in (p.stdout+p.stderr).splitlines() if 'axiom' in l))[:6])
