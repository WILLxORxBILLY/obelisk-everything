#!/usr/bin/env python3
"""Update the repo's description of the live Drive files of 23 December (no Drive file is copied).
Rewrites FILES.tsv and MEMBERS.tsv rows for the later downloads and writes V11-MASTER-CONTENTS.tsv."""
import json, csv, os, hashlib
S='/tmp/claude-0/s/359679107335/scratchpad'; R='/home/user/obelisk-everything/deep-pass-20261222/second-session/drive-live-20261223'
META={
 'RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md':('1M1Ljprt84nQBDH2BF4tW_TZ4uhbRgTqr','2026-12-23T02:52:48Z','2026-12-23T02:53:06Z'),
 'Codex-Obelisk-trajectory-and-recursive-contact-20261223.zip':('1qvzPOGfkX80vAduUqvvgr13vWAgs5xfB','2026-12-23T02:52:48Z','2026-12-23T02:53:06Z'),
 'V11-DRIVE-DELIVERY-COMPLETE.md':('1YuWyKJSuik7AD44rLbW0lJyXbQYr4zl6','2026-12-23T02:52:54Z','2026-12-23T02:53:06Z'),
 'PROOF-BANK-AND-MEMORY-LAW.md':('1NF1C11q36o-liRWk3hLmB_hU2shsfI9f','2026-12-23T03:49:06Z','2026-12-23T03:49:30Z'),
 'Codex-Obelisk-contact-proof-bank-and-memory-law-20261223.zip':('1_IbtNRbwbhMcE_lFqSWnTERd2YeCTxnS','2026-12-23T03:49:06Z','2026-12-23T03:49:30Z'),
 'RECEIVER-HANDOFF-20261223.md':('1uTQuMwmUQ_rfK9jlLBFjWZXpx607Q82n','2026-12-23T11:20:11Z','2026-12-23T18:36:02Z'),
 'Codex-Obelisk-receiver-handoff-replay-20261223.zip':('1o3SqzYDkzfagoHccKa7PPO--PPKkvqCN','2026-12-23T11:20:11Z','2026-12-23T18:36:02Z'),
 'WITNESS-TO-AUTONOMY-AND-COST.md':('1kMogXHmuC92YefYW2p9wbYt2e6sKfDD7','2026-12-23T18:19:23Z','2026-12-23T18:36:02Z'),
 'Codex-Obelisk-witness-history-and-cost-20261223.zip':('1EDwY7oVuwmwQmDINWcj4xJVhOPBoL6ON','2026-12-23T18:19:24Z','2026-12-23T18:36:02Z'),
 'CROSSINGS-CONTINUITY-AND-ADMISSION.md':('1RrntTgO4wntxkEG64arduqvJJLU3fS_4','2026-12-23T18:42:45Z','2026-12-23T18:43:38Z'),
 'Codex-Obelisk-crossings-concordance-and-admission-20261223.zip':('1-qfcxljwZK1t-1mmDUCUyxr32uCJFl3-','2026-12-23T18:42:46Z','2026-12-23T18:43:38Z'),
 'GAMMA-FROM-RETENTION-TO-SELECTION.md':('1Qj2DIEHIlnIe9WLiO8JqSHUHnt94mCBF','2026-12-23T18:56:14Z','2026-12-23T18:57:18Z'),
 'Codex-Obelisk-gamma-retention-selection-and-growth-20261223.zip':('1fbR6c3V3N_omxT-n_Fa_2TtmBL7ECasg','2026-12-23T18:56:17Z','2026-12-23T18:57:19Z'),
 'FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md':('1kqykBUaqMwGgSIH-RMD7yyMbFiCfdp4J','2026-12-23T19:23:34Z','2026-12-23T19:24:18Z'),
 'Codex-Obelisk-five-contact-contextual-reuse-20261223.zip':('1UDuwzUbc5JqddmsfDyQH8iPQShGqqPDL','2026-12-23T19:23:35Z','2026-12-23T19:24:18Z'),
 'OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md':('1yealFLz6HjruFpScvvCWRb3x9uhXqvEm','2026-12-23T19:30:17Z','2026-12-23T19:30:50Z'),
 'Codex-Obelisk-overlap-order-reciprocity-composition-20261223.zip':('11gRgNub457myGLj83y83OnfEj432OBYK','2026-12-23T19:30:17Z','2026-12-23T19:30:50Z'),
 'RECURSIVE-MEMORY-AND-OBSERVATION.md':('11mOQMKqADRqbflbcImn_BkOlYCj8Ka2J','2026-12-23T19:52:47Z','2026-12-23T19:53:27Z'),
 'Codex-Obelisk-recursive-memory-observation-20261223.zip':('1p2h-d3DDVXkFuk-8krirkbitdFCllP6u','2026-12-23T19:52:48Z','2026-12-23T19:53:28Z'),
 'MULTI-CUT-COMPLEXITY-AND-ADMISSION.md':('1ptIhreI23ibp6IiV0LQcznWDHMbrYS63','2026-12-23T20:24:42Z','2026-12-23T20:25:31Z'),
 'ROUTING-AND-RELATIONAL-QUOTIENT.md':('1oCbAjXueAyQ03HU35al19sGaX148sLiT','2026-12-23T20:52:54Z','2026-12-23T20:53:29Z'),
 'Codex-Obelisk-routing-relational-quotient-20261223.zip':('13chU-LptKcvaC2xk_VJ8vsQWSvgM7i0L','2026-12-23T20:52:55Z','2026-12-23T20:53:30Z'),
}
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda: f.read(1<<20), b''): h.update(b)
    return h.hexdigest()
where={}
for N in ('drive-new-20261223','drive-new-20261223b','drive-new-20261223c','drive-new-20261223d','drive-new-20261223e'):
    d=f'{S}/{N}/files'
    for f in os.listdir(d): where.setdefault(f, f'{d}/{f}')
# FILES.tsv: keep the old rows, add or replace the later ones
rows=list(csv.reader(open(R+'/FILES.tsv',encoding='utf8'), delimiter='\t')); head=rows[0]; old={r[0]:r for r in rows[1:]}
for t,(fid,mod,cre) in META.items():
    p=where[t]; old[t]=[t,fid,mod,cre,str(os.path.getsize(p)),sha(p),'no','checksum of this session\'s download']
p15=S+'/drive-v11/parts/part15'
old['Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part15-of-15']=['Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part15-of-15','17orP4aqKPE1H6LSeRhabYSmTjim0cZcB','2026-12-22T23:08:20Z','2026-12-23T02:50:11Z',str(os.path.getsize(p15)),sha(p15),'no','downloaded by this session; the checksum is equal to the one in the manifest in the Drive']
old['PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md']=['PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md','1v2_YjVcSLPoQYnFnpweZJPfMcXng-cf2','2026-12-23T21:15:59Z','2026-12-23T21:16:57Z','11438','','no','seen in the listing of 21:40 UTC; not downloaded and not read in this version']
old['Codex-Obelisk-public-record-invariant-recovery-20261223.zip']=['Codex-Obelisk-public-record-invariant-recovery-20261223.zip','1-IPasTX-QEoYCPxZRaQ0kBP2r-Kg8GA8','2026-12-23T21:15:59Z','2026-12-23T21:16:58Z','2967647','','no','seen in the listing of 21:40 UTC; not downloaded and not read in this version']
old['Codex-Obelisk-multi-cut-complexity-admission-20261223.zip']=['Codex-Obelisk-multi-cut-complexity-admission-20261223.zip','1kN13nc-Qa36nj0Rm7BALa490FUeMVva6','2026-12-23T20:24:45Z','2026-12-23T20:25:33Z','11947981','','no','not downloaded: the connector does not download a file of more than 10 MB']
order=sorted(old.values(), key=lambda r:(r[3] or r[2], r[0]))
with open(R+'/FILES.tsv','w',encoding='utf8',newline='') as f:
    w=csv.writer(f, delimiter='\t', lineterminator='\n'); w.writerow(head); w.writerows(order)
# MEMBERS.tsv: add the members of the later archives
mrows=list(csv.reader(open(R+'/MEMBERS.tsv',encoding='utf8'), delimiter='\t')); mh=mrows[0]; have={(r[0],r[1]) for r in mrows[1:]}
add=0
for N in ('drive-new-20261223b','drive-new-20261223c','drive-new-20261223d','drive-new-20261223e'):
    for m in json.load(open(f'{S}/{N}/members.json')):
        if not m['container']: continue
        k=(m['container'], m['path'])
        if k in have: continue
        mrows.append([m['container'], m['path'], str(m['size']), m['sha256'], m['date'], m['in_collection'] or 'no']); have.add(k); add+=1
with open(R+'/MEMBERS.tsv','w',encoding='utf8',newline='') as f:
    w=csv.writer(f, delimiter='\t', lineterminator='\n'); w.writerows(mrows)
# contents of the version 11 master, from the table at its end (in part 15)
cd=json.load(open(S+'/drive-v11/central-directory.json'))
idx={r['archive_member']:r for r in csv.DictReader(open(S+'/drive-new-20261222/x/Codex-Obelisk-v11-portable-master-verification-kit/MASTER-PACKAGE-INDEX.csv'))}
known=set()
for r in csv.DictReader(open(S+'/all_labels.tsv',encoding='utf8'), delimiter='\t'): known.add(r['sha256'])
with open(R+'/V11-MASTER-CONTENTS.tsv','w',encoding='utf8',newline='') as f:
    w=csv.writer(f, delimiter='\t', lineterminator='\n')
    w.writerow(['member_of_the_master','bytes','crc32','first_part','last_part','sha256_by_the_index_in_the_kit','what_the_index_says','same_bytes_held_by_this_session'])
    for o in cd:
        i=idx.get(o['name'],{}); s=(i.get('sha256') or '').lower()
        w.writerow([o['name'], o['usize'], o['crc'], o['first_part'], o['last_part'], s, i.get('description',''), 'yes, same checksum' if s in known else 'no'])
print('FILES rows', len(order), '| MEMBERS rows', len(mrows)-1, 'added', add, '| master members', len(cd))
