"""Give the print copy working source links without relying on the PDF reader's local directory."""
from pathlib import Path
import re,sys
root="https://github.com/WILLxORxBILLY/obelisk-everything/blob/"
head=root+"research/hidden-return-d92abba-7c41/new/hidden-return/"
base=root+"d92abba426b55635cc47e15e88d22c280556e9bf/"
def rel(m):
    url=m.group(2)
    if url.startswith('https://'): return m.group(0)
    return m.group(1)+(base+url[6:] if url.startswith('../../') else head+url)+')'
s='\n\n\\newpage\n\n'.join(Path(n).read_text() for n in ['REPORT-01.md','CYCLES.md'])
s=re.sub(r'(?<!!)(\[[^\]\n]+\]\()([^\)\n]+)\)',rel,s)
s=s.replace('| Future tasks', '\\Needspace{10\\baselineskip}\n\n| Future tasks')
s=s.replace('## 6 ·', '\\Needspace{22\\baselineskip}\n\n## 6 ·')
s=s.replace('## How far', r'\newpage' + chr(10)*2 + '## How far')
Path(sys.argv[1],'print.md').write_text(s)
