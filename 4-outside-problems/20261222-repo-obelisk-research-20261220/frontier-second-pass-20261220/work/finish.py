from pathlib import Path as P
import re
p=P('work/assemble.py')
s=p.read_text()
s=s.replace("x['file']=='HelixTail.lean'","x['file']=='HelixRepaired.lean'").replace('The remaining 4,921 lines also compiled as [a second module](work/repairs/HelixTail.lean) importing that prefix. This verifies the repaired split version.', 'The remaining 4,921 lines needed three further local proof repairs and compiled as [a second module](work/repairs/HelixRepaired.lean) importing that prefix. This verifies the repaired split version. [Changes to the second module](work/repairs/HelixRepaired.diff).').replace('A separate check of the remainder did not establish the full extension.', 'The remainder showed three unsolved tactic steps at lines 3104, 4396 and 4737 of the split module. [Attempted corrections](work/repairs/HelixRepaired.diff). A full pass has not been established.')
s=s.replace("path.read_text().strip()",r"""path.read_text().strip()
 if k=='Stationarity':z=z.replace('](Stationary.txt)','](work/delta/Stationary.txt)').replace('](stationarity.py)','](work/delta/stationarity.py)').replace('](../../../','](../../')
 if k=='Recovery':z=re.sub(r'\]\((/Volumes/[^)]*?):(\d+)\)',r'](file://\1#L\2)',z)
 if k=='Coverage':z+='\n\n'+P('work/packet-note.md').read_text()""")
p.write_text(s)
p=P('work/render.cjs')
s=p.read_text().replace("const css=fs", """html=html.replace(/<a href="\\/Volumes\\//g,'<a href="file:///Volumes/').replace(/(<a href="file:\\/\\/\\/Volumes\\/[^"]*?):(\\d+)"/g,'$1#L$2"')
const css=fs""")
p.write_text(s)
