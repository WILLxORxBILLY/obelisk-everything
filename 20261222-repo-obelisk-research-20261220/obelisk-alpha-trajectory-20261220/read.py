import pathlib,subprocess,time
ids='2609.16542 2306.12416v3 2610.02075 2612.02613 2610.15402 2607.12948 2612.15748 2609.20678 2612.11079 2405.08352v3 2604.15111 2606.05066 quant-ph/9904093 2410.16704 2607.29670 2609.37699'
for id in ['huang']+ids.split():
 u='https://arxiv.org/pdf/'+id if id!='huang' else 'https://sia.mit.edu/dev_site/wp-content/uploads/2020/11/2020-huang-xu-zheng-wornell-isit.pdf'
 p=pathlib.Path('sources/'+id.split('/')[-1])
 if pathlib.Path(str(p)+'.txt').exists():continue
 h=subprocess.run(['curl','-fLsS','-w','%{http_code}','--max-time','22',u,'-o',str(p)+'.pdf'],capture_output=True); print(u,h.stdout,flush=True)
 if h.stdout in [b'429',b'503']:break
 if not h.returncode:subprocess.run([str(pathlib.Path.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin/pdftotext'),str(p)+'.pdf',str(p)+'.txt'])
 time.sleep(3.2)
