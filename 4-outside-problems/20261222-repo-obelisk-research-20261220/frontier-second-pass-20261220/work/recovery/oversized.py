from pathlib import Path
import csv,hashlib,json,os,re,subprocess
here=Path(__file__).resolve().parent
project=Path.cwd()
mini=Path("/Volumes/Mini-Dump")
base=mini/"OBELISK-OUTSIDE-GIT-20261216"
omit=set('.git .lake node_modules __pycache__ .venv site-packages DerivedData .cargo .rustup .elan .npm .cache .pnpm-store venv .Trash Caches Cache .timemachine obelisk-results-20261220'.split())
drop=re.compile(r'by-topic/|\.pixi/|/\.venv|/\.local/|/\.gemini/|/\.letta/|/\.codex/sessions|/uv-cache/|/site-packages/|/node_modules/|/\.runtime/|/\.validation/|/(?:auth|credentials|secrets|passwords|keychain)[./]',re.I)
secret=re.compile(r'cryptanaly|discrete.log|\b(?:RSA|AES|ML.KEM|ECDLP|FFDHE)\b|api[_ -]?key|password|private key|BEGIN [A-Z]* PRIVATE',re.I)
marker=re.compile(r'(?im)^(?:#{1,6}\s*|\\begin\{)(?:theorem|lemma|proof|conjecture|proposition|corollary|main result|abstract|findings)\b')
name=re.compile(r'(?m)^(?:#\s+|\\title\s*\{|title:\s*)([^\n]{3,150})')
path_match=re.compile(r'obelisk|oblsk|[/_-]obl[-_/]|/ob[-_]|palomar|theorem|parity.switch|otherness|ndot|proof[-_ ]|/lean-push|/seam-bridge|/quantum-|/researchpass|/open-probs',re.I)
scope=re.compile(r'/(?:files|OBELISK-CHECKPOINT[^/]*|OBELISK-ARCHIVE[^/]*)/')
ext={'.md','.tex','.lean','.org','.typ'}
def eligible(p):
 s=str(p)
 return p.suffix.lower() in ext and scope.search(s) and not drop.search(s) and path_match.search(s) and not set(p.parts).intersection(omit) and not s.endswith("WALL.md") and not any(k.endswith(".app") for k in p.parts)
candidates={}
for mn in list((base/"manifests").glob("*.tsv"))+list((base/"manifests-extra").glob("*.tsv")):
 loc=base/"files"/mn.name.removesuffix(".tsv").replace("__","/") if hasattr(str,'removesuffix') else base/"files"/mn.name[:-4].replace("__","/")
 for row in mn.open(errors="replace"):
  if not row.startswith("F\t"):continue
  _,digest,size,p=row.rstrip("\n").split("\t",3)
  if int(size)<=2_000_000:continue
  try:q=loc/json.loads(p)
  except (ValueError,TypeError):continue
  if q.is_file() and eligible(q):
   candidates[q]=(int(size),digest,"December manifest")
with (project/"obelisk-paper-discovery-20261220/direct-index.csv").open() as f:
 for r in csv.DictReader(f):
  p=Path(r["source"])
  if str(p).startswith(str(mini)) and r["size"].isdigit() and int(r["size"])>2_000_000 and eligible(p) and p.is_file():
   candidates.setdefault(p,(int(r["size"]),"","independent direct index"))
for rt in [mini/"OBELISK-CHECKPOINT-20261126",mini/"OBELISK-ARCHIVE-2026-12-18"]:
 for folder,dirs,files in os.walk(rt):
  dirs[:]=[x for x in dirs if x not in omit and not drop.search(str(Path(folder)/x)) and not x.endswith('.app')]
  for f in files:
   p=Path(folder)/f
   if eligible(p) and p.is_file() and p.stat().st_size>2_000_000:
    candidates.setdefault(p,(p.stat().st_size,"","targeted traversal"))
with (here/"oversized-recheck.tsv").open("w") as f:
 w=csv.writer(f,delimiter="\t")
 w.writerow(("path","locator","recorded_bytes","live_bytes","sha256","hash_expected","result_markers","first_heading","disposition"))
 for p,(original_size,expected,locator) in sorted(candidates.items()):
  digest=hashlib.sha256()
  count=0
  first=""
  confidential=False
  total=0
  with p.open("rb") as raw:
   for line in raw:
    total+=len(line)
    digest.update(line)
    s=line.decode('utf-8',errors='replace')
    if secret.search(s): confidential=True
    if marker.search(s):count+=1
    t=name.search(s)
    if t and not first:first=t[1]
  w.writerow((p,locator,original_size,total,digest.hexdigest(),expected,count if not confidential else "",first if not confidential else "","withheld incidental sensitive text" if confidential else "full text screened"))
print(len(candidates),'oversized candidates')
