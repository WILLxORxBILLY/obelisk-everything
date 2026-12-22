"""Decide, per member, commit or not; write committed copies (handle redacted) into OUT.
Usage: build.py SCRATCH OUTROOT   (tracker #238)"""
import sys,os,re,hashlib,json
S,OUT=sys.argv[1],sys.argv[2]
handle=open(S+'/handle.txt','rb').read().strip()
MARK=b'[omitted: account handle]'
EMARK=b'[omitted: email address]'
FOLDER={'CONTINUATION_ARCHIVE_TURNS_49_62':'founding-archive-turns-49-62-20261114',
        'THREAD_ARCHIVE':'thread-archive-20261114','INVESTIGATOR_ARCHIVE':'investigator-archive-20261114'}
BLOCK={
 'email': rb'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}',
 'key_like': rb'(?:sk-(?!foundations)[A-Za-z0-9]{10,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,}|eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,})',
 'phone': rb'(?<![\d.])(?:\+?1[ .-]?)?\(?\d{3}\)?[ .-]\d{3}[ .-]\d{4}(?![\d])',
 'street_address': rb'\b\d{1,5}\s+(?:[A-Z][a-z]+\s+){1,3}(?:Street|St\.|Avenue|Ave\.|Road|Rd\.|Boulevard|Blvd\.|Lane|Ln\.|Drive|Dr\.|Court|Ct\.|Way|Place|Pl\.)(?=[\s,.])',
 'secret_anywhere': rb'(?i)(?:password|passwd|api_key|apikey|secret|access_token)\s*[:=]\s*[^\s#"\']{6,}',
 'private_key_block': rb'-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----',
 'signed_url_param': rb'(?i)[?&](?:sig|signature|token|X-Amz-[A-Za-z]+|se|sp|skoid|sktid)=',
}
rows=[l.split('\t') for l in open(S+'/compare.tsv').read().splitlines()]
hdr,rows=rows[0],rows[1:]
plan=[]
for r in rows:
    z,p,n,h,st=r[:5]
    src=f'{S}/x/{z}/{p}'
    if st!='new':
        where=r[5] or r[6]
        dec=('not-committed','bytes already held: '+where if r[5] else 'same bytes as an earlier member of this intake: '+r[6].split(';')[0])
    elif p.lower().endswith(('.jpg','.jpeg','.png','.gif','.webp')):
        dec=('not-committed','binary image')
    elif '/shares/' in p or '/original_export/' in p:
        dec=('not-committed','raw share payload')
    elif p.endswith('.py'):
        dec=('not-committed','executable script from the archive (its viewer); never run')
    else:
        d=open(src,'rb').read()
        hits=[k for k,pat in BLOCK.items() if re.search(pat,d)]
        # head session d1e4e452's decision (tracker #238): a file whose only blocking detail is email addresses is
        # filed with each address replaced by EMARK; any other blocking detail keeps the file out.
        if hits and hits!=['email']: dec=('not-committed','holds '+', '.join(hits)+' (counts in the scan)')
        else:
            c=d.count(handle); e=len(re.findall(BLOCK['email'],d))
            dec=('committed-redacted' if (c or e) else 'committed', f'{c}/{e}')
    plan.append([z,p,n,h]+list(dec))
summary={}
red=[]
for z,p,n,h,dec,why in plan:
    if dec.startswith('committed'):
        d=open(f'{S}/x/{z}/{p}','rb').read()
        if dec=='committed-redacted':
            d2=re.sub(BLOCK['email'],EMARK,d.replace(handle,MARK))
            hc,ec=map(int,why.split('/'))
            assert not re.search(BLOCK['email'],d2)
            red.append((hashlib.sha256(d).hexdigest(),len(d),hashlib.sha256(d2).hexdigest(),len(d2),hc,ec,p))
            d=d2
            if p.endswith('.json'): json.loads(d)
            if p.endswith('.jsonl'):
                for line in d.splitlines(): json.loads(line)
        dst=f'{OUT}/{FOLDER[z]}/{p}'
        os.makedirs(os.path.dirname(dst),exist_ok=True)
        open(dst,'wb').write(d)
    k=(z,dec); summary.setdefault(k,[0,0]); summary[k][0]+=1; summary[k][1]+=int(n)
with open(S+'/plan.tsv','w') as f:
    f.write('zip\tmember\tbytes\tsha256\tdecision\treason_or_handle_replacements\n')
    for r in plan: f.write('\t'.join(r)+'\n')
with open(S+'/redactions.tsv','w') as f:
    f.write('original_sha256\toriginal_bytes\tcommitted_sha256\tcommitted_bytes\thandle_replaced\temail_replaced\tpath\n')
    for r in red: f.write('\t'.join(map(str,r))+'\n')
for k in sorted(summary): print(k, summary[k])
for r in red: print('redacted', r[4], r[5], r[6], r[3])
for z,p,n,h,dec,why in plan:
    if dec=='not-committed' and not why.startswith(('bytes already','same bytes','binary')): print('HELD BACK', z, p, why)
