"""Redaction scan, counts only. Usage: scan.py HANDLEFILE TSV_OUT FILE... (paths relative labels after '=')"""
import sys,re,collections
handle=open(sys.argv[1],'rb').read().strip()
PAT={
 'email': rb'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}',
 'key_like': rb'(?:sk-[A-Za-z0-9]{10,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,}|eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,})',
 'phone': rb'(?<![\d.])(?:\+?1[ .-]?)?\(?\d{3}\)?[ .-]\d{3}[ .-]\d{4}(?![\d])',
 'street_address': rb'\b\d{1,5}\s+(?:[A-Z][a-z]+\s+){1,3}(?:Street|St\.|Avenue|Ave\.|Road|Rd\.|Boulevard|Blvd\.|Lane|Ln\.|Drive|Dr\.|Court|Ct\.|Way|Place|Pl\.)(?=[\s,.])',
 'secret_line': rb'(?im)^\s*(?:password|passwd|api_key|secret|access_token)\s*[:=]\s*[^\s#]+',
 'secret_anywhere': rb'(?i)(?:password|passwd|api_key|apikey|secret|access_token)\s*[:=]\s*[^\s#"\']{6,}',
 'private_key_block': rb'-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----',
 'signed_url_param': rb'(?i)[?&](?:sig|signature|token|X-Amz-[A-Za-z]+|se|sp|skoid|sktid)=',
 'account_handle': re.escape(handle),
}
tot=collections.Counter(); out=open(sys.argv[2],'w')
out.write('file\t'+'\t'.join(PAT)+'\n')
for arg in sys.argv[3:]:
    label,path=arg.split('=',1)
    d=open(path,'rb').read()
    row=[len(re.findall(p,d)) for p in PAT.values()]
    for k,v in zip(PAT,row): tot[k]+=v
    out.write(label+'\t'+'\t'.join(map(str,row))+'\n')
out.write('TOTAL\t'+'\t'.join(str(tot[k]) for k in PAT)+'\n')
print(dict(tot))
