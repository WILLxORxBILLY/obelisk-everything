from pathlib import Path
view=Path('view.html').read_text()
for name,file in [('__CASES__','devices.json'),('__EXTERIOR__','outside.json')]:
    view=view.replace(name,Path(file).read_text().strip())
Path('index.html').write_text(view)
