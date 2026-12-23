#!/usr/bin/env python3
"""The full form of an entry of step 3.17 that the thread holds in a shorter form: check its ids and quotes and add its table of sources.
usage: python3 -I t_entry_full.py   (after t_assemble5.py, which puts the new records into the index)"""
import subprocess, sys, os
S='/tmp/claude-0/s/359679107335/scratchpad'; V=S+'/bw/t/v5'; R='/home/user/obelisk-everything/deep-pass-20261222/second-session'
body=V+'/PUB-entry-in-full.body.md'; src=V+'/PUB-entry-in-full.sources.md'
r=subprocess.run([sys.executable,'-I',S+'/tools/e_check_doc.py',body,'--sources',src],capture_output=True,text=True)
print('\n'.join(r.stdout.strip().split('\n')[:4]))
os.makedirs(R+'/review/drive-fold-v5',exist_ok=True)
open(R+'/review/drive-fold-v5/PUB-entry-in-full.md','w',encoding='utf8').write(open(body,encoding='utf8').read().rstrip()+'\n\n'+open(src,encoding='utf8').read())
