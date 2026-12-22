"""Render the offline proof ledger with the reading room typography. Requires Mistune 3."""
import os, mistune, re
from pathlib import Path
os.chdir(Path(__file__).resolve().parent.parent)
head=Path('Companion.html').read_text().split('<main>',1)[0].replace('Otherness · The companion','Otherness · Verification').replace('<div><a href="output/pdf/Otherness.pdf">','<div><a href="Read.html">Reading room</a><a href="output/pdf/Otherness.pdf">')
head=head.replace('</style>','article{max-width:none}table{min-width:760px}td:first-child{min-width:142px}td:nth-child(2){min-width:165px}td:last-child{min-width:172px}pre{white-space:pre-wrap}article>p,article>ol{max-width:78ch}</style>')
md=mistune.create_markdown(escape=True,plugins=['table'])
body=md(Path('Verification.md').read_text()).replace('href="/Users/','href="file:///Users/').replace('<table>','<div class="wide"><table>').replace('</table>','</table></div>')
assert body.count('<table>')==2
Path('Verification.html').write_text(head+'<main><article>'+body+'<a href="#top">Back to top ↑</a></article></main></html>\n')
