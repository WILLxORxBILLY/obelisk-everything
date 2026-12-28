"""Portable, standard-library raw-record custody. Not a semantic completeness checker."""
import argparse, gzip, hashlib, json, pathlib, sys

def digest(data): return hashlib.sha256(data).hexdigest()

class Store:
    def __init__(self, root, batch='sources'):
        self.root=pathlib.Path(root); self.batch=batch
        (self.root/'catalog').mkdir(parents=True, exist_ok=True)
        self.catalog=self.root/'catalog'/f'{batch}.jsonl'
        self.seen=set()
        if self.catalog.exists():
            with self.catalog.open(encoding='utf-8') as f:
                for line in f:
                    if line.strip():
                        row=json.loads(line);self.seen.add((row['source'],row['sha256']))
        self.sources={source for source,sha in self.seen}
    def add(self, data, source, kind, **metadata):
        if isinstance(data,str): data=data.encode('utf-8')
        sha=digest(data); rel=f'objects/{sha[:2]}/{sha}.gz'; p=self.root/rel
        if not p.exists():
            p.parent.mkdir(parents=True,exist_ok=True)
            p.write_bytes(gzip.compress(data, compresslevel=6, mtime=0))
        row=dict(source=source,kind=kind,sha256=sha,bytes=len(data),object=rel,**metadata)
        if (source,sha) in self.seen:return row
        with self.catalog.open('a',encoding='utf-8') as f: f.write(json.dumps(row,ensure_ascii=False)+'\n')
        self.seen.add((source,sha))
        return row

def entries(root):
    for p in sorted((pathlib.Path(root)/'catalog').glob('*.jsonl')):
        with p.open(encoding='utf-8') as f:
            for line in f:
                if line.strip(): yield json.loads(line)

def verify(root):
    root=pathlib.Path(root).resolve(); seen=set(); n=0; total=0
    for row in entries(root):
        n+=1; p=(root/row['object']).resolve()
        if root not in p.parents: raise ValueError('unsafe object path')
        if row['sha256'] not in seen:
            try: data=gzip.decompress(p.read_bytes())
            except Exception as e: raise ValueError('invalid compressed object: '+row['object']) from e
            if digest(data)!=row['sha256'] or len(data)!=row['bytes']: raise ValueError('object mismatch: '+row['object'])
            seen.add(row['sha256']); total+=len(data)
    return dict(entries=n,unique_objects=len(seen),unique_uncompressed_bytes=total)

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('action',choices=['verify','search','extract']);p.add_argument('query',nargs='?');p.add_argument('--root',default=str(pathlib.Path(__file__).resolve().parents[1]));p.add_argument('--out');a=p.parse_args();root=pathlib.Path(a.root)
    if a.action=='verify': print(json.dumps(verify(root),indent=2));return
    if not a.query: p.error('query required')
    if a.action=='extract':
        if not a.out: p.error('--out required (writes one exact object)')
        candidates=[r for r in entries(root) if r['sha256']==a.query or r['source']==a.query]
        if not candidates: p.error('not found')
        r=candidates[0];data=gzip.decompress((root/r['object']).read_bytes())
        if digest(data)!=r['sha256']: raise ValueError('object mismatch')
        with open(a.out,'xb') as f:f.write(data)
        print(a.out);return
    seen=set()
    for r in entries(root):
        if a.query.lower() in r['source'].lower(): print(json.dumps(r,ensure_ascii=False));continue
        if r['sha256'] in seen:continue
        seen.add(r['sha256']);data=gzip.decompress((root/r['object']).read_bytes())
        if a.query.lower().encode() in data.lower():print(json.dumps(r,ensure_ascii=False))

if __name__=='__main__':main()
