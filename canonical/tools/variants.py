"""Map exact source windows and possible variants. No proof promotion by name."""
import argparse, collections, gzip, json, re
from pathlib import Path
from evidence import stream, token
from intake import PINS, dump, compressed, git

def generate(root):
    files=collections.defaultdict(lambda:collections.defaultdict(dict))
    for line in gzip.open(root/'anchors.tsv.gz','rt'):
        oid,fmt,kind,numbers=line.rstrip('\n').split('\t')
        if kind in ('declaration','definition','section','proof','implementation','model','prove','refute'):
            files[oid][fmt].update((int(n),kind) for n in numbers.split(','))
    counts=collections.Counter()
    windows=collections.Counter()
    signatures=collections.defaultdict(set)
    def rows():
        for oid,data in stream(files):
            lines=data.split(b'\n')
            for fmt,items in sorted(files[oid].items()):
                positions=sorted(items)
                for start,end in zip(positions,positions[1:]+[len(lines)+1]):
                    kind=items[start]
                    unit=b'\n'.join(lines[start-1:end-1])
                    key=header='-'
                    if fmt=='lean':
                        m=re.match(rb'^(?:(?:private|protected|noncomputable) )*(?:theorem|lemma|def|abbrev|structure|class|inductive)\s+([^\s:({\[]+)',unit)
                        if m:
                            key=token(m[1])
                            before,sep,_=unit.partition(b':=')
                            if sep:
                                header=token(before)
                                signatures[key].add(header)
                    counts[fmt+'.'+kind]+=1
                    fingerprint=token(unit)
                    windows[fmt,fingerprint]+=1
                    yield oid,fmt,str(start),str(end-1),kind,key,header,fingerprint
    digest=compressed(root/'variants.tsv.gz',rows())
    info=dict(sha256=digest,rows=sum(counts.values()),counts=counts,distinct_windows=len(windows),
        repeated_windows=sum(v>1 for v in windows.values()),lean_named_with_separator=len(signatures),
        lean_multiple_headers=sum(len(v)>1 for v in signatures.values()),
        scope='Lexical windows in source order. Same spelling or equal bytes do not imply equal semantics.')
    dump(root/'variants.json',info)
    print(info)

def inspect(root,locator,show):
    prefix,number=locator.split(':')
    if not re.fullmatch('[0-9a-f]{8,40}',prefix) or not number.isdecimal():
        raise SystemExit('Use a blob prefix of at least eight digits and the first line')
    def read(name,folder=root):
        with gzip.open(folder/(name+'.tsv.gz'),'rt') as f:
            for row in f:
                yield row.rstrip('\n').split('\t')
    folders=[root,root/'earlier']
    matches=[(folder,r) for folder in folders for r in read('variants',folder)
             if r[0].startswith(prefix) and number==r[2]]
    if len(matches)!=1:
        raise SystemExit('No unique matching window')
    source,record=matches[0]
    oid,fmt,start,end,kind,key,header,body=record
    print('Selected',*record)
    snap=json.loads((root/'manifest.json').read_bytes())
    mask=next((int(m,16) for o,m in read('blobs') if oid==o),0)
    if not mask:
        for c,_,mode,_,new,_,_ in read('lineage'):
            if new==oid and mode.startswith('100'):
                print('Historical placement',c)
    for file in ('recheck','extended','corners','framework'):
        modules=json.loads((PINS.parent/'proofs'/(file+'.json')).read_bytes())
        for name,value in modules.items():
            if value==oid:
                print('Replayed module',file,name)
    for row in json.loads((root/'graph.json').read_bytes())['claims']:
        if row['evidence']['blob']==oid:
            print('Same source as',row['id'],row['status'],row['locator'])
    for name,ref in snap['refs'].items():
        if mask>>ref['bit']&1:
            print('Tip',name,ref['peeled'])
    for r in (r for f in folders for r in read('variants',f)):
        if fmt==r[1] and (r[7]==body or key!='-' and key==r[5]):
            print('same-window' if r[7]==body else 'same-header' if header!='-' and header==r[6] else 'same-spelling',r[0],r[2],r[3])
    if fmt=='lean':
        for r in read('imports',source):
            if r[0]==oid:
                print('Module import',*r)
        for r in read('kernel',source):
            if r[0]==oid:
                print('Instrumented module',r[1],len(json.loads(r[2])),'theorem constants')
    if fmt=='obl':
        for r in read('bank-results',source):
            if r[0]==oid:
                print('Bank status',r[1],'joint controls',r[2])
    if show:
        lines=git('cat-file','blob',oid).split(b'\n')
        for i in range(int(start),int(end)+1):
            print(i,ascii(lines[i-1].decode(errors='replace')))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('registry',type=Path,nargs='?',default=PINS)
    parser.add_argument('--find',metavar='BLOB:LINE')
    parser.add_argument('--show',action='store_true',help='Print local source window including unreviewed text')
    a=parser.parse_args()
    if a.find:
        inspect(a.registry,a.find,a.show)
    else:
        generate(a.registry)
