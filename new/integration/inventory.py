"""Reproducible source catalogue for the four continuation trees at a chosen observation."""
from pathlib import Path
from subprocess import check_output
import sys

folder=Path(__file__).resolve().parent
pin=folder/'pins'/(sys.argv[1]+'.tsv' if len(sys.argv)>1 else '10.tsv')
print('branch\tcommit\tmode\tkind\tobject\tpath')
for line in pin.read_text().splitlines():
    sha,name=line.split()
    name=name.removeprefix('refs/heads/')
    if name.startswith(('codex/open-exploration','codex/report-parity','codex/entropy-','research/obelisk-shared-')):
        data=check_output(['git','ls-tree','--full-tree','-rz',sha,'new'],cwd=folder)
        for entry in data.split(b'\0')[:-1]:
            attr,path=entry.decode().split('\t',1)
            print(name,sha,*attr.split(),path,sep='\t')
