import hashlib,json,subprocess,sys,tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
tag=sys.argv[1]
decoder=here/'decode.py'
assert hashlib.sha256(decoder.read_bytes()).hexdigest()=='9a78e22d04e8816f5dbdcba2960794b17ee21c699c30bb2e9a86477d8216129f'
powers=json.loads((here/f'public/{tag}-powers.json').read_text())
with tempfile.TemporaryDirectory() as blank:
    result=[subprocess.check_output([sys.executable,'-I','-S',str(decoder)],text=True,
            input=' '.join(pair),cwd=blank,env={}).strip() for pair in powers]
out=here/f'public/{tag}-predictions.json'
with out.open('x') as f:f.write(json.dumps(result,indent=2)+'\n')
print('Prediction SHA-256', hashlib.sha256(out.read_bytes()).hexdigest())
for label,val in zip('ABCD',result): print(label,val)
