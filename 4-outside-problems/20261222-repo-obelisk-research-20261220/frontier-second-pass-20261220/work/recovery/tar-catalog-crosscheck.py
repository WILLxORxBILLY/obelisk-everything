from pathlib import Path
import csv, hashlib, json, mmap, re

here = Path(__file__).resolve().parent
archive = Path('/Volumes/Mini-Dump/clean-break-staging/Obelisk_real.tar')
volume = Path('/Volumes/Seagate/2026-11-03-192630.inprogress/Data/Users/founder/Developer/Obelisk_real')
lookup = [
    'catalog/documents.jsonl',
    'catalog/git-history.jsonl',
    'catalog/founder-attachments.jsonl',
    'catalog/compressed-records.jsonl',
    'catalog/hermes.jsonl',
    'coverage/CURRENT-INTEGRITY.json',
    'coverage/documents.jsonl',
]
target = re.compile(rb'(?i)obelisk-reconciliation-(?:handoff-)?20261013T(?:201000|203747)Z|REMAINING-SCOPE\.(?:md|json)|548a48488369dd3a929c9d42f3df7f9a3f34175038ae5cdeaeefef7cc8587a88|/OPEN-ITEMS\.md')
basename_exact = re.compile(r'(?i)(?:^|/)(?:OPEN-ITEMS\.md|REMAINING-SCOPE\.(?:md|json))$|(?:20261013T(?:201000|203747)Z)')
allowed_fields = ("path","source","source_path","original_path","name","member","filename","object_sha256","sha256","bytes")

def member_at(view, name, start, end):
    token = name.encode() + b'\0'
    pos = view.rfind(token, start, end)
    while pos >= 0:
        block = view[pos:pos + 512]
        if pos % 512 == 0 and block[0:100].split(b'\0',1)[0] == name.encode() and block[257:262] == b'ustar':
            try:
                recorded = int(block[148:156].rstrip(b'\0 ').lstrip(), 8)
                calc = sum(block[0:148]) + 8 * 32 + sum(block[156:])
                size = int(block[124:136].rstrip(b'\0 ').lstrip(), 8)
            except ValueError:
                pass
            else:
                if calc == recorded and pos + 512 + size <= len(view):
                    return pos + 512, size
        pos = view.rfind(token, start, pos)
    return None

with archive.open('rb') as raw, mmap.mmap(raw.fileno(),0,access=mmap.ACCESS_READ) as view, \
     (here/'obelisk-real-catalog-crosscheck.tsv').open('w') as summary, \
     (here/'obelisk-real-target-catalog-records.tsv').open('w') as matches:
    w=csv.writer(summary,delimiter='\t'); m=csv.writer(matches,delimiter='\t')
    w.writerow(('member','offset','bytes','tar_SHA256','Seagate_SHA256','byte_match','scan_lines','target_text_hits','path_or_name_hits'))
    m.writerow(('catalog','line','field_summary'))
    for relative in lookup:
        scopes = ((0,min(len(view),250_000_000)),) if relative.startswith('coverage/') else ((max(0,len(view)-250_000_000),len(view)),)
        loc = None
        for start,end in scopes:
            loc=member_at(view,'Obelisk_real/'+relative,start,end)
            if loc is not None: break
        if loc is None:
            w.writerow((relative,'validated member header not found in selected window','','','','','','',''))
            continue
        pos, size = loc
        digest=hashlib.sha256()
        remaining=size; total=0; actual_names=0; target_text_hits=0
        raw.seek(pos)
        while remaining:
            chunk = raw.readline(remaining)
            if not chunk: raise IOError('unexpected archive end')
            remaining-=len(chunk)
            total+=1
            digest.update(chunk)
            if not target.search(chunk):
                continue
            hit_count=0
            try:
                rec=json.loads(chunk)
            except ValueError:
                rec={}
            scope={k:rec[k] for k in allowed_fields if k in rec and not isinstance(rec[k],(dict,list))}
            if any(basename_exact.search(str(scope.get(k,''))) for k in allowed_fields[:7]):
                actual_names+=1
            hit_count+=1
            target_text_hits+=hit_count
            m.writerow((relative,total,json.dumps(scope,ensure_ascii=False)))
        src=volume/relative
        another=None
        if src.is_file():
            h=hashlib.sha256()
            with src.open('rb') as f:
                for chunk in iter(lambda:f.read(4*1024*1024),b''):
                    h.update(chunk)
            another=h.hexdigest()
        w.writerow((relative,pos,size,digest.hexdigest(),another,digest.hexdigest()==another,total,target_text_hits,actual_names))
