"""Replay the common signed NAND and chart installation. No oracle is supplied."""
import json, shutil, subprocess as sp, sys, tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import CORE, WORK, require
from acquisition import rank
from slots import matrix

def check():
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        folder=Path(tmp)
        script=CORE/'core38-native-nand.py'
        shutil.copy(script,folder)
        log=sp.check_output([sys.executable,'-I',folder/script.name],cwd=folder)
        require(log and (CORE/'core38-native-nand.log').read_bytes().startswith(log),'NAND log')
        for c in 'EU':
            require((CORE/f'core38-{c}.obl').read_bytes()==(folder/'fixtures'/f'{c}.obl').read_bytes(),c)
            require(rank([sum(x<<j for j,x in enumerate(row)) for row in matrix(c)])==8,'singular table')
        print(log.decode().strip())
    d=json.loads(sp.check_output(['node',CORE/'core38-installation.js']))
    require((d['catalogue'],d['common'])==(18304,1920),'catalogue')
    require(d['count']=={'6':120,'10':720,'14':1080},'cost')
    require([x['x'] for x in d['additions']]==[37992,64616,6403],'axes')
    require([x['hiddenBoth'] for x in d['series']]==[12,6,2,0],'blind sector')
    for r,s in enumerate(d['series']):
        require(s['rank']==12+r and rank(s['ann'])==4-r,'annihilator')
    require(d['series'][-1]['ann']==[63],'hyperplane')
    print('PASS installation',d['series'])


def hyperplane():
    from acquisition import parity, read_rows, rows, linear
    z=63
    charts=json.loads((CORE/'core30-receipt.json').read_text())['fixture']['charts']
    sigmas=[int(c['sigma'],16) for c in charts]
    forms=[rows(16,s) for s in sigmas]
    y=next(t for t in range(1,65536) if all(parity(z&linear(g,t)) for g in forms))
    panel=[]
    for x in range(1,65536):
        if parity(z&x) or parity(y&x):
            continue
        if rank(panel+[x])>len(panel):
            panel.append(x)
            if len(panel)==14:
                break
    require(len(panel)==14,'panel width')
    for sig in sigmas:
        for drop in [-1,*range(14)]:
            obs=[sig]+[r for k,x in enumerate(panel) if k!=drop for r in read_rows(x)]
            require(rank(obs)==(120 if drop==-1 else 118),'rank with deletion')
    print('D annihilator extension',y,'fourteen synthesized settings',panel)

if __name__=='__main__':
    check()
    hyperplane()
