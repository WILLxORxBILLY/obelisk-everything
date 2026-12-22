"""Print, never install, checksums for this reader release. No tree/packet discovery."""
import hashlib
from pathlib import Path
import sys

from .run import HERE, ROOT, predictions


def main():
    fixture = HERE/'fixtures/invented.jsonl'
    list(predictions(fixture.read_text().splitlines()))  # discover locally imported code on the real path
    files = {HERE/name for name in ('native.py','text.py','run.py','test_readers.py','make_manifest.py','README.md')}
    files.update((fixture, HERE.parent/'protocol.md', ROOT/'lab/pluto_reference/placement.json',
                  ROOT/'lab/pluto_reference/frozen-input-manifest.json'))
    for module in list(sys.modules.values()):
        name = getattr(module,'__file__',None)
        if name and name.endswith('.py'):
            path = Path(name).resolve()
            if path.is_relative_to(ROOT) and path.relative_to(ROOT).parts[0] in ('engine','lab'):
                files.add(path)
    for p in sorted(files):
        print(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.relative_to(ROOT).as_posix())


if __name__=='__main__':
    main()
