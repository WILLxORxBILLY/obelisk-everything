"""Build the offline comparison explorer with no network resources."""
from pathlib import Path
from base64 import b64encode
import os
os.chdir(Path(__file__).resolve().parent)
def enc(path):return b64encode(path.read_bytes()).decode()
plates=sorted(Path('atlas').glob('??-*.svg'))
assert len(plates)==10
T=Path('template.html').read_text().replace('@data@',Path('packet.json').read_text().strip())
T=T.replace('@areaCode@',Path('area.js').read_text().replace('@areas@',Path('area.json').read_text().strip()))
T=T.replace('<section id="plates">',Path('echo.html').read_text()+'<section id="plates">')
T=T.replace('</script>',Path('echo.js').read_text().replace('@echo@',Path('echo.json').read_text().strip())+Path('cross.js').read_text().replace('@width@',Path('width.json').read_text().strip())+'</script>')
T=T.replace('@plates@','\n'.join('<details><summary>'+k.stem.replace('-',' · ').title()+'</summary><figure><img alt="Mathematical plate '+k.stem+'" src="data:image/svg+xml;base64,'+enc(k)+'"></figure></details>' for k in plates))
T=T.replace('@prior@',enc(Path('../action/atlas/Atlas.html')))
Path('atlas/Atlas.html').write_text(T)
