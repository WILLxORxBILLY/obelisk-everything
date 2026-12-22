from pathlib import Path
import hashlib
fs=sorted(p for p in Path('.').rglob('*') if p.is_file() and p.name!='SHA256SUMS' and '__pycache__' not in p.parts)
Path('SHA256SUMS').write_text(''.join(f'{hashlib.sha256(p.read_bytes()).hexdigest()}  {p}\n' for p in fs))
print(len(fs),'files sealed')
