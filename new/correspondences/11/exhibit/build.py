import subprocess,os,json
from pathlib import Path
modules=Path(os.environ.get('NODE_PATH','node_modules')).resolve()
binary=modules/'.bin/esbuild'
js=subprocess.check_output([str(binary),'app.js','--bundle','--minify','--format=iife','--legal-comments=none','--target=es2020'],text=True,env={**os.environ,'NODE_PATH':str(modules)})
html=Path('shell.html').read_text().replace('/*BUNDLE*/','/* '+(modules/'three/LICENSE').read_text()+' */\n'+js)
assert html.count('</script>')==1
Path('Obelisk.html').write_text(html)
