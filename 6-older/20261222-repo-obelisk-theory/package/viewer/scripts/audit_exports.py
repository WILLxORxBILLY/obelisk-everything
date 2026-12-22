"""Independent parsing of actual browser ZIP exports; preserve legacy verdicts."""
import concurrent.futures, contextlib, gzip, hashlib, io, json, math, pathlib, sys, tempfile, zipfile
import check_export_legacy as legacy

def disposition(item, declared_empty):
    if item['status'] != 'FAIL':
        return item['status'].lower()
    if declared_empty and item['check']=='EXPR' and item['message']=='no expression objects (names expressions_N)':
        return 'expected_empty_configuration'
    return 'failure'

def audit(path):
    p=pathlib.Path(path); stem=str(p).removesuffix('.gz').removesuffix('.zip'); expected=json.loads(pathlib.Path(stem+'.expected.json').read_text()); raw=gzip.decompress(p.read_bytes()) if p.suffix=='.gz' else p.read_bytes()
    checks=[]; old=[]
    with tempfile.TemporaryDirectory(dir=p.parent) as td:
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            assert z.testzip() is None
            assert len(z.namelist())==3
            for n in z.namelist():
                assert pathlib.Path(n).name==n
            z.extractall(td)
        for ext,loader in [('.obj',legacy.load_obj),('.glb',legacy.load_glb)]:
            f=next(pathlib.Path(td).glob('*'+ext));objs,header,mtl=loader(f)
            ex={n:o for n,o in objs.items() if n.startswith('expressions_')}
            assert len(ex)==len(expected['expressions']),(f.name,'expression count',len(ex),len(expected['expressions']))
            for i,e in enumerate(expected['expressions'],1):
                pts=ex['expressions_'+str(i)]['verts']
                assert all(math.isfinite(x) for p0 in pts for x in p0)
                center=legacy.bbox_centre(pts)
                assert math.dist(center,e['position'])<.002,(f.name,'position',i,center,e['position'])
            cone=objs['ideal_cone']['verts'];assert abs(max(p0[1] for p0 in cone)-2)<1e-5
            assert 'A_[Will fixes]' in ' '.join(header)
            assert 'illustrative' in ' '.join(header).lower(), 'Export must identify illustrative status'
            assert 'model_scale' in ' '.join(header), 'Export must declare coordinate scale'
            report=pathlib.Path(td)/'legacy.json'
            with contextlib.redirect_stdout(io.StringIO()):code=legacy.main(str(f),str(report))
            items=json.loads(report.read_text()); declared_empty=not expected['expressions'] and not ex and 'inoperative' in ' '.join(header).lower(); old.append({'format':ext,'exit_code':code,'items':items,'dispositions':[disposition(i,declared_empty) for i in items]})
            checks.append({'format':ext,'expressions':len(ex),'positions_match':True,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()})
    return {'key':expected['key'],'window':expected['m'],'zip_sha256':hashlib.sha256(raw).hexdigest(),'checks':checks,'legacy':old}

def main():
    root=pathlib.Path(sys.argv[1]);files=sorted([*root.glob('*.zip'),*root.glob('*.zip.gz')]);dest=root/'audited.jsonl';results=[]
    with dest.open('w') as stream, concurrent.futures.ProcessPoolExecutor(max_workers=4) as pool:
        for n,result in enumerate(pool.map(audit,files),1):
            results.append(result);stream.write(json.dumps(result)+'\n');stream.flush()
            if n%100==0:print('audited',n,flush=True)
    fail=[{'key':r['key'],'window':r['window'],'format':a['format'],'item':i} for r in results for a in r['legacy'] for i,d in zip(a['items'],a['dispositions']) if d=='failure']
    pairs=[(r['key'],r['window']) for r in results]
    inventory=json.loads((root/'inventory.json').read_text())
    expected={(c['key'],m) for c in inventory for m in ([1,(c['n']+1)//2,c['n']] if '--sample' in sys.argv else range(1,c['n']+1))}
    complete=len(pairs)==len(set(pairs)) and set(pairs)==expected
    summary={'coverage_complete':complete,'expected_windows':len(expected),'windows':len(results),'formats':sum(len(r['checks']) for r in results),'legacy_failures':fail,'independent_positions_passed':True,'raw_legacy_failure_count':sum(i['status']=='FAIL' for r in results for a in r['legacy'] for i in a['items']),'expected_empty_exceptions':sum(d=='expected_empty_configuration' for r in results for a in r['legacy'] for d in a['dispositions'])}
    (root/'summary.json').write_text(json.dumps(summary,indent=2));print(json.dumps({'windows':len(results),'legacy_failure_count':len(fail)}))
    return bool(fail) or not complete
if __name__=='__main__':sys.exit(main())
