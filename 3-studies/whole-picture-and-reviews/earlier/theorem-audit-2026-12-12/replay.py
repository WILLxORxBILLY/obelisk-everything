"""Replay selected checks from isolated temporary copies. Working tree is read-only to this driver."""
from pathlib import Path
import shutil, subprocess,sys,tempfile
ws=Path(__file__).resolve().parent.parent
runs={
 'inevitability':'',
 'forcing/computation':'',
 'minimum-recovery/balance':'audit',
 'minimum-recovery/frontier':'verify second kernel',
 'minimum-recovery/falsification':'controls',
 'minimum-recovery/critical-cover':'verify',
 'prior-art-2026-12-12':'compare_gates',
 'Otherness-Foundations-2148/intermediate':'check_eight check_intermediate',
 'Otherness-Foundations-2148/domains':'check_horizon',
 'Otherness-Foundations-2148/inputs/frontier':'Seven',
 'Otherness-Foundations-2148/sessions':'contrast',
 'Otherness-Foundations-2148':'gauge_check'
}
with tempfile.TemporaryDirectory() as d:
 for directory,files in runs.items():
    folder=Path(d)/directory
    folder.mkdir(exist_ok=True,parents=True)
    for item in (ws/directory).iterdir():
        if item.suffix in ['.py','.txt','.json','.csv','.tsv'] and item.is_file():shutil.copy2(item,folder/item.name)
    for name in files.split():
        print('---',directory,name,flush=True)
        subprocess.run([sys.executable,'-B',name+'.py'],cwd=folder,check=True)
        print('PASS',flush=True)
