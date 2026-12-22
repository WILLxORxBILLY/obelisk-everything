"""Preserve source Git object editions and GitHub discussion, without altering sources."""
import subprocess,sys,pathlib,json,collections
sys.path.insert(0,str(pathlib.Path(__file__).parent))
from ingest import ROOT,TOPIC,safe_add,note,encode,native,clean
from record import Store

def git_history():
    store=Store(ROOT,'git-history')
    sources=[('/Users/Shared/obelisk-claude-review/repo',[]),('/Users/founder/.hermes/cache/scratch/obelisk-rebuild-1565234820181786665/old-obelisk.git',[]),('/Users/founder/Developer/canonicle',['oversight/obelisk','oversight/records/obelisk','oversight/experiments'])]
    for repo,scope in sources:
        g=['git','-c','safe.directory='+repo,'-C',repo]
        refs=subprocess.check_output(g+['for-each-ref','--format=%(objectname) %(refname)'])
        safe_add(store,refs,'git://'+repo+'#refs','git-ref-snapshot')
        log=subprocess.check_output(g+['log','--all','--format=%H%x09%P%x09%aI%x09%an%x09%s','--']+scope)
        safe_add(store,log,'git://'+repo+'#commit-graph','git-commit-graph')
        objs=subprocess.check_output(g+['rev-list','--objects','--all','--']+scope).decode().splitlines()
        safe_add(store,'\n'.join(objs)+'\n','git://'+repo+'#object-map','git-object-path-map')
        p=subprocess.Popen(g+['cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
        n=0
        for row in objs:
            bits=row.split(' ',1)
            if len(bits)<2:continue
            oid,name=bits
            if name.endswith(('.db','.sqlite','.pyc','.npy','.npz','.pkl','.parquet')):continue
            p.stdin.write((oid+'\n').encode());p.stdin.flush();header=p.stdout.readline().split()
            if len(header)<3:continue
            size=int(header[2]);data=p.stdout.read(size);p.stdout.read(1)
            if header[1]!=b'blob':continue
            if name.endswith('.jsonl'):
                try:
                    first=json.loads(next(l for l in data.split(b'\n') if l.strip()))
                    if isinstance(first,dict) and first.get('type') in ('user','assistant','response_item','session_meta','queue-operation'):
                        data,removed,bad=native(data)
                except Exception:pass
            if name.endswith('.json'):
                try:
                    v=json.loads(data)
                    if isinstance(v,dict) and ('system' in v or 'system_prompt' in v or 'thinking' in v):data=encode(clean(v))
                except Exception:pass
            if name.endswith('agent.log'):
                note('git-history',{'repository':repo,'oid':oid,'path':name,'status':'native_log_not_uploaded'});continue
            if name.endswith(('.gz','.zst','.zip','.xz')):
                note('git-history',{'repository':repo,'oid':oid,'path':name,'status':'compressed_git_blob_not_expanded','bytes':size});continue
            safe_add(store,data,'git://'+repo+'#'+oid+':'+name,'git-blob-edition',git_oid=oid,source_path=name)
            n+=1
        p.stdin.close();p.wait();note('git-history',dict(repository=repo,scope=scope or ['all standalone Obelisk history'],listed_objects=len(objs),exported_blobs=n));print(repo,n,flush=True)

def github():
    store=Store(ROOT,'github')
    for repo in ['WILLxORxBILLY/obelisk','WILLxORxBILLY/canonicle','WILLxORxBILLY/canonicle-build','WILLxORxBILLY/canonicle-oversight']:
        def api(route):
            r=subprocess.run(['gh','api','--paginate','--slurp',route],capture_output=True)
            if r.returncode:note('github',{'route':route,'status':'inaccessible','error':r.stderr.decode()[:300]});return []
            pages=json.loads(r.stdout);return [x for page in pages for x in (page if isinstance(page,list) else [page])]
        issues=api(f'repos/{repo}/issues?state=all&per_page=100');comments=api(f'repos/{repo}/issues/comments?per_page=100');reviews=api(f'repos/{repo}/pulls/comments?per_page=100')
        by=collections.defaultdict(list)
        for c in comments:by[c['issue_url'].rsplit('/',1)[1]].append(c)
        for c in reviews:by[c['pull_request_url'].rsplit('/',1)[1]].append(c)
        selected=[]
        for i in issues:
            linked=by[str(i['number'])]
            if repo.endswith('/obelisk') or TOPIC.search(json.dumps(i,ensure_ascii=False)) or any(TOPIC.search(c.get('body','')) for c in linked):
                data={'issue_or_pr':i,'comments_and_inline_reviews':linked}
                if 'pull_request' in i:data['reviews']=api(f'repos/{repo}/pulls/{i["number"]}/reviews?per_page=100')
                safe_add(store,encode(data),'github://'+repo+'/issues/'+str(i['number']),'github-discussion');selected.append(i['number'])
        note('github',dict(repository=repo,issues_and_prs_retrieved=len(issues),selected=len(selected),comments_retrieved=len(comments),inline_reviews_retrieved=len(reviews)));print(repo,len(selected),flush=True)
if __name__=='__main__': {'git':git_history,'github':github}[sys.argv[1]]()
