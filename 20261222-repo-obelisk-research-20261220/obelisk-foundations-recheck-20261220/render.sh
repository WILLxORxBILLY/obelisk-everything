set -eu
source ../obelisk-ios-20261220/env.sh
node make.cjs
"$PY" ../obelisk-ios-20261220/pages.py
"$PY" ../obelisk-ios-20261220/pages.py finish
cat tmp/Obelisk-Foundations.json
pdftoppm -scale-to 510 -png output/pdf/Obelisk-Foundations.pdf tmp/pdfs/proof
"$PY" - <<'PY'
from PIL import Image
from pathlib import Path
imgs=sorted(Path('tmp/pdfs').glob('proof-*.png'))
final=Image.new('RGB',(300*5,522*((len(imgs)+4)//5)),'#ddd')
for i,p in enumerate(imgs):final.paste(Image.open(p),(i%5*300,i//5*522))
final.save('tmp/pdfs/check.png')
PY
