"""Find exact, line-aligned occurrences of incomplete native units in evaluated banks."""
from collections import Counter, defaultdict
import gzip
import json
from evidence import stream
from intake import PINS,dump
from replay import require


def proof_rows():
    for file in (PINS/'advance-native.json',PINS/'current/native.json'):
        for oid,item in json.loads(file.read_bytes()).items():
            yield oid,item['status'],item['judgments']
    for root in (PINS,PINS/'earlier'):
        with gzip.open(root/'bank-results.tsv.gz','rt') as f:
            for l in f:
                oid,status,_,raw=l.rstrip().split('\t')
                yield oid,status,json.loads(raw)


def build():
    good={}
    rest=set()
    for oid,status,rows in proof_rows():
        if status in ('agree','disagree'):
            if oid in good:require(good[oid]==rows,oid)
            good[oid]=rows
        else:rest.add(oid)
    candidates={}
    for oid,src in stream(rest-set(good)):
        if src.lstrip().startswith((b'prove ',b'refute ',b'read ')) and b'model ' not in src:
            candidates[oid]=src
    outputs={key:[] for key in candidates}
    first_lines=defaultdict(list)
    for oid,s in candidates.items():
        first_lines[s.split(b'\n',1)[0]].append(oid)
    for oid,data in stream(good):
        start=index=0
        for line in data.splitlines(keepends=True):
            for key in first_lines.get(line.removesuffix(b'\n'),()):
                frag=candidates[key]
                end=start+len(frag)
                if data[start:end]!=frag or (not frag.endswith(b'\n') and data[end:end+1] not in (b'\n',b'')):
                    continue
                n=sum(l.strip().startswith((b'prove ',b'refute ')) for l in frag.splitlines())
                witness=good[oid][index:index+n]
                if len(witness)!=n:continue
                modes=[l.split()[0].decode() for l in frag.splitlines() if l.strip().startswith((b'prove ',b'refute '))]
                if [v[1] for v in witness]!=modes:continue
                outputs[key].append([oid,start,index,witness])
            start+=len(line)
            index+=line.strip().startswith((b'prove ',b'refute '))
    return outputs


if __name__=='__main__':
    results=build()
    print('occurrences per fragment',Counter(len(v) for v in results.values()))
    dump(PINS/'current/fragments.json',results)
