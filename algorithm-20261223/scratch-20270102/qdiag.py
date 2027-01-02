import re,os,subprocess,zipfile,unicodedata
os.chdir('/home/user/obelisk-everything')
frags={
"proof_or_collision":"synthesizes folded",
"least pair":"the least pair of",
"reuse":"even reduces the entire issue to",
"preserving comparison":"preserving comparison is insufficient",
"ForcedFalse(0)":"iff `UNSAT`",
"side 2":"side 2 stays as it was",
"Force decides":"Force decides which one a meeting is",
"Forgetting":"Forgetting is the only step here",
"selector":"No selector is needed above the expressions",
"never forced":"What is never forced, at any step",
"coloring":"alphabet = coloring number",
"Equal records":"Equal records never need different answers",
"nonuniform":"nonuniform_zero_gate",
"directly using":"directly using the existing",
"original binary":"Using the original binary expression operations",
"budget-capped":"budget-capped or open asymptotic queries",
"larger reversible":"larger reversible record cannot choose",
"framework":"read at a different level",
}
zips=[os.path.join(r,f) for r,_,fs in os.walk('5-conversations') for f in fs if f.endswith('.zip')]
for k,f in frags.items():
    r=subprocess.run(['rg','-lF','-g','!algorithm-20261223/**','-g','!*.zip',f,'.'],capture_output=True,text=True).stdout.split('\n')[:2]
    z=[]
    for zp in zips:
        try:
            with zipfile.ZipFile(zp) as zf:
                for n in zf.namelist():
                    if n.endswith(('.md','.txt','.tex','.lean','.obl','.json')):
                        if f in zf.read(n).decode('utf-8','ignore'): z.append(zp.split('/')[-1][:40]+'!'+n[-60:]); break
        except Exception as e: pass
        if z: break
    br=[]
    for b in ['claude/obelisk-framework-walkthrough','claude/obelisk-obl-walkthrough']:
        g=subprocess.run(['git','grep','-l','-F',f,'origin/'+b],capture_output=True,text=True).stdout.split('\n')[:1]
        if g and g[0]: br.append(g[0][:90])
    print(f"{k:22s} repo:{[x for x in r if x][:1]} zip:{z[:1]} branch:{br}")
