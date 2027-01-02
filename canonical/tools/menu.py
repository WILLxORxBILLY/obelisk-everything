"""Derive a charged central word by BFS, then run that word in Fundamental."""
from pathlib import Path
import json
import re
import subprocess as sp
import tempfile

from plane import CHARTS, central
from replay import CORE, WORK, require

BALLS = {'E':2448029, 'U':11211226}
ACTORS = {1,2,4,8,16,32,64,128,6}

def main():
    with tempfile.TemporaryDirectory(dir=WORK) as folder:
        exe = Path(folder)/'search'
        sp.run(['g++','-O3','-std=c++17',CORE/'core73-fixed-menu-bfs.cpp','-o',exe],check=True)
        records = sp.check_output([exe],text=True,timeout=600).splitlines()
        checks = sp.check_output(['node',CORE/'core73-fixed-menu-verify.js'],text=True).splitlines()
        require(len(records)==len(checks)==2,'missing chart')
        for name,line,control in zip(CHARTS,records,checks):
            match = re.fullmatch(r'([EU]) odd minimum (\d+) scanned final (\d+) seen (\d+) paths ([\d,]+) levels ([\d,]+)',line)
            require(match and match[1]==name,'malformed search result')
            word,levels = ([int(n) for n in match[i].rstrip(',').split(',')] for i in (5,6))
            require(len(levels)==11 and sum(levels)==int(match[4])==BALLS[name],'incomplete ball')
            require(len(word)==int(match[2])==21 and word.count(6)==3 and set(word)<=ACTORS,'menu')
            # The companion checks a source-supplied witness. Compile the BFS
            # output separately so the native check never assumes that witness.
            require(json.loads(control)==dict(name=name,length=21,neutralUses=3,
                                              allLiftedStates=1024),'full-space control')
            central(CHARTS[name],Path(folder)/(name+'.obl'),word)
            print('PASS',name,'derived word',word,'and repeated correction')

if __name__=='__main__':
    main()
