from pathlib import Path
import subprocess,collections,zipfile,re
h=Path.home()
rx=r'(?i)\.obl\b|obelisk (language|compiler|runtime|programming|DSL)|32[- ]word|qntm-oblsk|recursive comparison language|obelisk-v8\b|obl (language|grammar|runtime|compiler)|memory\.obl'
with open('landscape.tsv','w') as o:
 for root in ['Downloads','Developer','Documents','Desktop','YES','quantum-obelisk','open-probs','researchpass','turn-master','.letta/projects','.letta/transcripts','.cursor/projects','.grokbot','.grok','terminals','.codex/attachments','.codex/worktrees','.codex/visualizations','Library/Application Support/arkenOS/agent','Library/Application Support/arkenOS/local-runtime','Library/Application Support/antigravity/User/History','Library/Application Support/Cursor/User/History']:
  p=h/root
  if not p.exists():continue
  r=subprocess.run(['rg','-i','--threads','3','--hidden','--no-ignore','-g','*.{txt,md,json,jsonl,html,rs,lean,swift,py,obl,mdx,js,ts,tex,md.resolved}','-g','!**/{.git,.lake,node_modules,venv,.venv,target,site-packages,obl-blueprint-20261220}/**','--max-filesize','90M','-c',rx,str(p)],capture_output=True)
  lines=r.stdout.decode(errors='replace').splitlines()
  print(root,len(lines),r.returncode,len(r.stderr),flush=True)
  for l in lines:
   path,n=l.rsplit(':',1)
   if n.isdigit(): print(root,n,path,sep='\t',file=o)
  o.flush()
with open('archives.tsv','w') as o:
 for f in (h/'Downloads').rglob('*.zip'):
  try:
   with zipfile.ZipFile(f) as z:
    hits=[n for n in z.namelist() if re.search(rx+'|obelisk.*(grammar|compiler|language|spec\\.md)',n)]
    print(f,len(z.namelist()),len(hits),';'.join(hits[:2]),sep='\t',file=o)
  except Exception:print(f,'error',file=o)
