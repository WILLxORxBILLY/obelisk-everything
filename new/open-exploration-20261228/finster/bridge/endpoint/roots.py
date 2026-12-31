"""Use the same strict build for the pinned THIRTEEN scalar code as for ELEVEN."""
from pathlib import Path
import hashlib,sys
s=Path(sys.argv[1])
if not __debug__:raise RuntimeError("assertions required")
p=s/'thirteen/bulk.c'
assert hashlib.sha256(p.read_bytes()).hexdigest()=='9018e74f459487e8bcd81e76f30075ff4228d9ec2addcd70ce1d287452320ad0'
a=Path('../../bulk/audit.py').read_text().replace("'eleven','bulk.c'","'thirteen','bulk.c'")
a=a.replace(",['-march=native','-ffast-math']","")
assert 'fast-math' not in a.replace('-fno-fast-math','')
exec(compile(a,'independent_root_audit','exec'))
