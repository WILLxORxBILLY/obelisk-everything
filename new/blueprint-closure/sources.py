"""Reproduce pinned inputs in a full Git checkout. The replay uses the checked-in extracts."""
import hashlib,subprocess as sp,sys
from pathlib import Path
H=Path(__file__).resolve().parent
J='new/joint-acquisition-frontier/'
def git(*a):return sp.check_output(['git',*a],cwd=H)
def put(rows,name,rev,path):
    commit=git('rev-parse',rev+'^{commit}').decode().strip()
    target=H/'peers'/name
    f=commit+':'+path
    raw=git('show',f)
    blob=git('rev-parse',f).decode().strip()
    if '--write' in sys.argv:target.write_bytes(raw)
    assert target.read_bytes()==raw
    rows.append('\t'.join([name,commit,path,blob,hashlib.sha256(raw).hexdigest()]))
def main():
    rows=['file\tcommit\tpath\tblob\tsha256']
    co='32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c'
    for p in ('COHERENT-CONTACT-COVER','MIXED-CONTACT-CONCURRENCY','PARENT-CONDITIONED-F18','COHERENT-PHASE-READOUT'):
        put(rows,p+'.md',co,J+p+'-20261231.md')
    for p in ['coherent-contact-cover','mixed-contact-concurrency','parent-lift']:
        for s in ['js','json']:
            q=p+'-replay.'+s
            put(rows,q,co,J+q)
    for a in ['seed-enlistment','selected-square-duality']:
        for ext in ['js','json']:
            f=a+'-replay.'+ext
            put(rows,f,'c72524da',J+f)
    for line in """Handoff 20f037ea12 new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md
Synthesis 20f037ea12 new/joint-acquisition-frontier/FOUNDATIONAL-SYNTHESIS-20261231.md
Shared ff000d23 framework-20261223/SHARED.md
Language 3c7ccfe4 obl-20261223/DERIVATION.md
Algorithm 094ce322 algorithm-20261223/README.md
Origin58 2b239121 new/relational-origin/REPORT-58.md
Origin59 2b239121 new/relational-origin/REPORT-59.md
Origin60 2b239121 new/relational-origin/REPORT-60.md
Origin61 2b239121 new/relational-origin/REPORT-61.md
Observer42 270b4326 new/observer-composition/REPORT-42.md
OBL19 4c81047f new/fork-beal/after/joint/REPORT.md
Entropy37 501948c3 new/entropy-geometric-frontier-20261228/process/README.md
Hidden19 2dea1b93 new/hidden-return/19/REPORT-19.md
HiddenLedger 2dea1b93 new/hidden-return/19/LEDGER.md
Integration20 5bf2c2f2 new/integration/report-20/README.md
Acquisition 906b027e new/deterministic-acquisition/Native.md
Symmetry 087f97e0 new/paper-frontier/12/README.md
Ground 560c721d new/paper-frontier/12/Bridge.md
Papers08 977036ea new/correspondences/08/README.md
Papers09 b09fba25 new/correspondences/09/README.md
IntegrationLedger 5bf2c2f2 new/integration/capacity/Ledger.md
Origin62 2bc94076 new/relational-origin/REPORT-62.md
Origin63 2bc94076 new/relational-origin/REPORT-63.md
Ground13 281b48bc new/paper-frontier/13/Effect.md
GroundLedger 281b48bc new/paper-frontier/13/Ledger.md
Correspondences10 a110dfc4 new/correspondences/10/Contacts.md
CorrespondencesLoop a110dfc4 new/correspondences/10/Loop.md
Entropy38 e0b522dc new/entropy-geometric-frontier-20261228/experience/Coherence.md
Threshold38 e0b522dc new/entropy-geometric-frontier-20261228/experience/Threshold.md
Hidden20 072acc81 new/hidden-return/20/checks/core.log
AlgorithmLatest a0887be1 algorithm-20261223/README.md
Duality c72524da new/joint-acquisition-frontier/SELECTED-SQUARE-DUALITY-20270101.md
FalseBridge c72524da new/joint-acquisition-frontier/FALSE-GEOMETRIC-BRIDGE-20270101.md
OBL20 b2f02922 new/fork-beal/after/contact/REPORT.md
OBLLedger20 b2f02922 new/fork-beal/after/contact/LEDGER.md
Entropy38c 10cb17d7 new/entropy-geometric-frontier-20261228/experience/Geometry.md
Symmetry13 2897ceb2 new/paper-frontier/13/Ledger.md
Blueprint20 5bcfdd53d new/blueprint-lease/REPORT-20.md""".splitlines():
        k,r,q=line.split()
        put(rows,k+'.md',r,q)
    for f in ["Common_6_Shared.obl","Common_7_Order.obl"]:
        put(rows,f,"79e49b03","framework-20261223/checks/turok/obl/"+f)
    put(rows,"Seam.obl","4c81047f","new/fork-beal/after/joint/Seam.obl")
    v=('\n'.join(rows)+'\n').encode()
    path=H/'evidence/pins.tsv'
    if '--write' in sys.argv:path.write_bytes(v)
    assert path.read_bytes()==v
    print(len(rows)-1,'Git source pins')
if __name__=='__main__':main()
