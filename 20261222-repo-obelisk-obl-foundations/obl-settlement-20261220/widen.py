"""Screen the visible messages, never copy message bodies to the index."""
import concurrent.futures as c,collections,csv,hashlib,json,subprocess,re,pathlib
P=pathlib.Path;H=P.home()
keys={
'continuation':r'continuing expression|one (?:single |singular )?(?:context|session) (?:window )?(?:forever|per|for each)|never (?:change|merge|read).{0,30}(?:context|session)|exact continuation|private (?:context|owner)|expression is an? (?:agent|ai session)',
'origination':r'first (?:act|event|occurrence|interaction)|start itself|initial (?:interaction|admission)|spontaneous (?:act|contact|initiation)|self[- ](?:enact|admiss|start)|without (?:a |an |the )?(?:scheduler|clock|external trigger)|no (?:global )?(?:clock|scheduler)',
'selection':r'choice (?:law|mechanism)|selection (?:law|mechanism|rule)|autonomous (?:selection|enactment|execution)|anti-reversal|singleton (?:menu|move)|forced (?:actor|enactment|choice)|law of (?:interaction|encounter)|admissible (?:contact|interaction)',
'universal':r'turing[- ](?:complete|equivalent|universal)|universal (?:computation|machine|interpreter|computer|execution|automaton)|computational (?:universality|completeness)|growable (?:tape|memory|store)|unbounded (?:tape|store|stack)|register machine|compile.{0,26}(?:turing|universal)',
'meaning':r'(?:proof|theorem|dependency|provenance|semantic|ontology) (?:graph|network)|permanent (?:identity|record|session|expression)|source.to.proof|(?:semantic|formal) (?:bridge|correspondence|grounding)|occurrence (?:identity|graph)',
'core':r'other\(q|recursive otherness|execution law|query (?:grammar|calculus)|A1.{0,26}A2|logic is the math|D1.{0,12}D7|F22\b|[.]obl\b|obelisk.v8',
}
patterns={k:re.compile(v,re.I) for k,v in keys.items()}
cue=re.compile('obelisk|otherness|palomar|comparison query|qntm-oblsk|joint record|[.]obl\\b',re.I)
base=set(t['file'] for t in csv.DictReader(open('../obl-blueprint-20261220/matched-rollouts.tsv'),delimiter='\t'))
def process(path):
 z=subprocess.Popen(['zstd','-qdc',str(path)],stdout=subprocess.PIPE) if path.suffix=='.zst' else None
 n=err=0;hits=[];anchors=0
 with z.stdout if z else open(path,'rb') as f:
  for ln,b in enumerate(f,1):
   if b'"message"' not in b:continue
   try:
    a=json.loads(b)
    if a['type']=='response_item' and a['payload'].get('type')=='message':
     p=a['payload'];role=p.get('role');phase=p.get('phase','')
    elif a['type'] in ('user','assistant'):
     p=a['message'];role=a['type'];phase=''
    else:continue
    if role not in ['user','assistant']:continue
    v=p.get('content','')
    text=' '.join(z.get('text','') for z in v if isinstance(z,dict) and z.get('type') in ('input_text','output_text','text')) if isinstance(v,list) else v
    if not isinstance(text,str) or not text:continue
    n+=1
    if text.lstrip().startswith(('<environment_context>','# AGENTS.md instructions','<instructions>','<turn_aborted>')):continue
    if cue.search(text):anchors+=1
    ks=','.join(k for k,rx in patterns.items() if rx.search(text))
    if ks:hits.append([ln,a.get('timestamp',''),role,phase,ks,hashlib.sha256(text.encode()).hexdigest()])
   except (ValueError,KeyError,TypeError,AttributeError):err+=1
 if z and z.wait():err+=1
 return n,err,anchors,hits
if __name__=='__main__':
 paths=sorted(q for root in ('.codex/sessions','.codex/archived_sessions','.claude/projects') for q in (H/root).rglob('*.jsonl*') if q.name.endswith(('.jsonl','.jsonl.zst')) and '01a294a0-bbcb' not in q.name)
 tally=collections.Counter()
 with open('expanded.tsv','w') as f,c.ProcessPoolExecutor(max_workers=4) as pool:
  print('file','previousMatch','line','timestamp','role','phase','concepts','hash',sep='\t',file=f)
  for p,(n,e,a,b) in zip(paths,pool.map(process,paths,chunksize=2)):
   ty='Claude' if '.claude/' in str(p) else 'Codex'
   tally[ty]+=1;tally['errors']+=e;tally['visible records']+=n
   if not (a and b):continue
   prev=str(p) in base;tally['relevant files']+=1;tally['new files']+=int(not prev)
   for row in b:print(p,int(prev),*row,sep='\t',file=f)
   tally['hits']+=len(b)
 print(json.dumps(tally,indent=1))
 
