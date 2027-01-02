"""Package the checked-out sources. Fixed entry metadata, raw storage, sorted paths."""
from pathlib import Path
from zipfile import ZipFile, ZipInfo
from hashlib import sha256
import sys
here=Path(__file__).resolve().parent
root=here.parents[1]
f=root/'1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052'
core=root/'obl-20261223/obl/obelisk-core-stand-in'
paths=[p for p in here.iterdir() if p.is_file() and p.suffix in
       {'.py','.md','.lean','.log','.sh','.pdf','.svg','.html','.obl','.json'}]
paths+=[f/'certs/dictionary.receipt.json',f/'rust/Cargo.lock',f/'rust/Cargo.toml',
        *sorted((f/'rust/src').glob('*.rs')),f/'rust/tests/conformance.rs',
        core/'Cargo.toml',core/'src/lib.rs']
contents={p.relative_to(root).as_posix():p.read_bytes() for p in paths}
contents['SHA256SUMS']=''.join(f'{sha256(data).hexdigest()}  {name}\n'
                               for name,data in sorted(contents.items())).encode()
dest=Path(sys.argv[1])
with ZipFile(dest,'w') as out:
    for name,data in sorted(contents.items()):
        info=ZipInfo(name)
        info.create_system=3
        info.external_attr=0o100644 << 16
        out.writestr(info,data)
with ZipFile(dest) as bundle:
    assert bundle.testzip() is None
    assert all(bundle.read(n)==v for n,v in contents.items())
print(sha256(dest.read_bytes()).hexdigest(),dest)
