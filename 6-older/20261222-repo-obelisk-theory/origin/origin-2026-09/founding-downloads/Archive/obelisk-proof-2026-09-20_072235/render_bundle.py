#!/usr/bin/env python3
"""Render the accepted proof reader, collect telemetry, and package verified sources.
Run: uv run --with markdown --with latex2mathml python render_bundle.py
This packages source evidence, not the large Lean/Mathlib dependency trees.
"""
from pathlib import Path
import os,json,re,html,hashlib,zipfile,datetime,importlib.metadata as im
from urllib.parse import urlsplit,unquote,quote
import markdown
from latex2mathml.converter import convert
from verify_archive import verify
ROOT=Path(__file__).resolve().parent

def digest(b):return hashlib.sha256(b).hexdigest()
def dump(name,value):(ROOT/name).write_text(json.dumps(value,indent=2,ensure_ascii=False)+'\n')

def render_source(rel):
 source=ROOT/rel;text=source.read_text();pieces=[]
 def math_piece(m):
  block=m.group(0).startswith('\\[');tex=m.group(1)
  try:value=convert(tex,display='block' if block else 'inline')
  except Exception as e:raise RuntimeError(f'MathML conversion failed in {rel}: {tex[:100]}') from e
  token='MATHSLOT'+str(len(pieces))+'END';pieces.append((token,value,block))
  return '\n\n'+token+'\n\n' if block else token
 text=re.sub(r'\\\[([\s\S]*?)\\\]',math_piece,text)
 text=re.sub(r'\\\(([\s\S]*?)\\\)',math_piece,text)
 rendered=markdown.markdown(text,extensions=['tables','fenced_code','toc'])
 for token,value,block in pieces:
  if block:rendered=rendered.replace('<p>'+token+'</p>','<div class="math">'+value+'</div>')
  rendered=rendered.replace(token,value)
 def rebase(m):
  ref=html.unescape(m.group(2));u=urlsplit(ref)
  if u.scheme or not u.path:return m.group(0)
  target=(source.parent/unquote(u.path)).resolve()
  if not target.exists():raise FileNotFoundError(f'{rel}: link {ref}')
  new=quote(os.path.relpath(target,ROOT),safe='/')+('?' + u.query if u.query else '')+('#'+u.fragment if u.fragment else '')
  return m.group(1)+'"'+html.escape(new,quote=True)+'"'
 return re.sub(r'(href=|src=)"([^"]+)"',rebase,rendered),len(pieces)

def main():
 v=json.loads((ROOT/'verification.json').read_text());assert v['status']=='passed'
 for j in v['jobs']:
  assert digest((ROOT/j['source']).read_bytes())==j['source_sha256'],'A checked source changed: '+j['source']
 workers={}
 for p in sorted((ROOT/'workstreams').glob('*/TELEMETRY.json')):
  assert (p.parent/'REPORT.md').is_file(),'Missing final workstream report: '+p.parent.name
  workers[p.parent.name]=json.loads(p.read_text())
 report_dirs={p.parent.name for p in (ROOT/'workstreams').glob('*/REPORT.md')}
 assert set(workers)==report_dirs,'Workstream/telemetry coverage mismatch'
 now=datetime.datetime.now().astimezone();start=datetime.datetime.fromisoformat('2026-09-20T07:22:35-05:00')
 telemetry={'mission_start':start.isoformat(),'packaged_at':now.isoformat(),'overall_deadline':'2026-09-20T12:22:35-05:00','elapsed_wall_seconds_at_packaging':(now-start).total_seconds(),'worker_count':len(workers),'workers':workers,'token_usage_total':None,'budget_enforcement':'Instruction-level individual time/token targets and diagnostic cutoffs, not claimed hard runtime quotas.','token_counter_note':'No common provider token-usage meter was exposed. Worker estimates, unavailable counters, and measured command timings remain distinct.','source_note':'Worker telemetry is self-reported operational evidence. Parent verification.json separately records direct recompilation/checks. No hidden reasoning transcripts are included.'}
 dump('TELEMETRY.json',telemetry)
 parts=[('core','Core proof','PROOF.md'),('extensions','Distribution and limit extensions','EXTENSIONS.md'),('unified','Coupled three-dimensional realization','workstreams/22-unified-realization/REPORT.md'),('coverage','Certificate coverage','CERTIFICATE_MAP.md'),('audit','Audit resolution','AUDIT_RESOLUTION.md')]
 body=[];math_count=0
 for ident,label,rel in parts:
  content,n=render_source(rel);math_count+=n;body.append(f'<article id="{ident}"><p class="source">Source: <a href="{quote(rel,safe="/")}">{html.escape(rel)}</a></p>{content}</article>')
 nav=' · '.join(f'<a href="#{ident}">{label}</a>' for ident,label,_ in parts)
 graphs=sorted(ROOT.glob('integrated*.svg'));assert len(graphs)==1
 styles='body{max-width:1000px;margin:40px auto;padding:0 24px;font:18px/1.58 Georgia,serif;color:#17202a;background:#fafaf8}h1,h2,h3,nav,.status,.source{font-family:system-ui,sans-serif}h1{line-height:1.18}nav{position:sticky;top:0;background:#fafaf8;padding:12px 0;border-bottom:1px solid #ccc;font-size:14px}a{color:#145c9c}article{padding-top:36px;margin-top:36px;border-top:2px solid #ccd4db}pre,code{font-family:ui-monospace,monospace;font-size:.88em}pre{padding:16px;background:#edf1f4;overflow:auto}table{border-collapse:collapse;font-size:.88em}th,td{border:1px solid #cbd0d6;padding:8px;vertical-align:top}.status{padding:18px;background:#e7f2ed;border-left:5px solid #267348}.source{font-size:13px;color:#555}.math{overflow-x:auto;padding:10px 0}math{font-size:1.06em}img{width:100%;height:auto}@media print{nav{position:static}body{max-width:none;margin:0;font-size:11pt}article{break-before:page}}'
 header=f'<h1>Obelisk: proof, realization, and limits</h1><div class="status">{len(workers)} independently assigned workstreams. Final verification: {v["job_count"]} execution jobs passed. This is a proved conditional formalization with the kernel scopes documented below—not empirical validation or a claim that every historical sentence is settled.</div><p><a href="READ_ME.txt">Start/readme</a> · <a href="verification.json">Actual verification</a> · <a href="TELEMETRY.json">Budgets and telemetry</a></p><nav>{nav}</nav><figure><img src="{graphs[0].name}" alt="Synthetic mathematical witness: positive gap decreases and then increases"/><figcaption>The executed core witness; this is generated model output, not social data.</figcaption></figure>'
 (ROOT/'PROOF.html').write_text('<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk proof</title><style>'+styles+'</style></head><body>'+header+''.join(body)+'</body></html>')
 dump('render_metadata.json',{'status':'passed','parts':[x[2] for x in parts],'mathml_expressions':math_count,'markdown_version':im.version('markdown'),'latex2mathml_version':im.version('latex2mathml'),'external_reader_assets':False})
 exclude_dirs={'.venv','venv','env','site-packages','toolchain','mathlib4','.lake','.git','__pycache__','.cache','node_modules'}
 exclude_files={'manifest.json','package_verification.json','bundle_test_result.json','CONTINUATION.md','telemetry-working.json'}
 allowed_suffix={'.md','.txt','.json','.py','.sh','.lean','.svg','.csv','.html','.png','.log'}
 files={}
 for base,dirs,names in os.walk(ROOT):
  dirs[:]=sorted(d for d in dirs if d not in exclude_dirs)
  for name in sorted(names):
   p=Path(base)/name;rel=p.relative_to(ROOT).as_posix()
   if p.is_symlink() or name in exclude_files or (p.suffix not in allowed_suffix and name!='verifier'):continue
   if name=='APIQueries.lean':continue
   b=p.read_bytes();files[rel]={'bytes':len(b),'sha256':digest(b)}
 manifest={'format':1,'scope':'Proof sources, reports, logs and synthetic witnesses; compiler/dependency trees excluded.','files':dict(sorted(files.items()))}
 dump('manifest.json',manifest)
 archive=ROOT.parent/(ROOT.name+'.zip')
 with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as z:
  for rel in sorted(files):z.write(ROOT/rel,rel)
  z.write(ROOT/'manifest.json','manifest.json')
 result=verify(archive,ROOT);result.update({'archive':str(archive),'archive_bytes':archive.stat().st_size,'archive_sha256':digest(archive.read_bytes()),'worker_count':len(workers),'verification_jobs':v['job_count'],'elapsed_wall_seconds':(now-start).total_seconds()})
 dump('package_verification.json',result);print(json.dumps(result,indent=2))
if __name__=='__main__':main()
