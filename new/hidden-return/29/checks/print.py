"""Combine the article and completion proofs, resolving local links for print."""
from pathlib import Path
import re,sys,posixpath
root="https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/hidden-return-d92abba-7c41/"
def rel(m):
    url=m.group(2)
    return m.group(1)+(url if url.startswith('https://') else root+posixpath.normpath('new/hidden-return/29/'+url))+')'
s='\n\n<!-- page -->\n\n'.join(Path(n).read_text() for n in ['REPORT-29.md','RELEASE.md','REUSE.md','SPLIT.md','CELLS.md','ACTIONS.md','TRANSFER.md','AUDIT.md'])
s=re.sub(r'(?<!!)(\[[^\]\n]+\]\()([^\)\n]+)\)',rel,s)
s=s.replace('<!-- page -->',r'\newpage')
Path(sys.argv[1],'print.md').write_text(s)
