"""Writes LEDGER-ENTRY.json (this lane's entry for the shared proof ledger, in the shape of the charming-lamport lane's entry)
and SHA256SUMS for the bundle. Own code, Python 3. Run from this folder after build_dag.py and the checks:
python3 -I finalize.py"""
import json, hashlib, os, re
here = os.path.dirname(os.path.abspath(__file__)); dp = os.path.dirname(here)
data = json.load(open(os.path.join(here, 'dag.json'), encoding='utf8'))
heads = {}
for l in open(os.path.join(dp, 'tools', 'joint_audit_sources_check.log'), encoding='utf8'):
    m = re.match(r'\s{4}(\S+)\s+([0-9a-f]{9}) (\S+)\s+cites the proofs or handoff in (\d+) file', l)
    if m: heads[m.group(1)] = {'head': m.group(2), 'committed': m.group(3), 'files_citing_proofs_or_handoff': int(m.group(4))}
read_heads = {}
for l in open(os.path.join(dp, 'backfill-20261231', 'PINNED-COMMITS.tsv'), encoding='utf8'):
    p = l.rstrip('\n').split('\t')
    if len(p) >= 2 and p[0].split(':')[0] in ('dawn', 'morning', 'midday', 'afternoon', 'evening1', 'late1', 'night1', 'jan2'):
        rnd, br = p[0].split(':', 1); read_heads.setdefault(br, {})[rnd] = p[1][:9]
BUNDLE = ['AUDIT.md', 'RELEASES.md', 'REPLAY.md', 'releases.tsv', 'dag.json', 'dag.svg', 'obligations.svg', 'discriminator.svg', 'index.html', 'build_dag.py', 'finalize.py',
          '../tools/coherent_contact_check.py', '../tools/coherent_contact_check.log', '../tools/joint_lean_replay.py', '../tools/joint_lean_replay.log',
          '../tools/joint_audit_sources_check.py', '../tools/joint_audit_sources_check.log', '../tools/joint_audit_quotes_check.py', '../tools/joint_audit_quotes_check.log', '../tools/ratio_potential_check.py',
          '../tools/ratio_potential_check.log']
sha = lambda p: hashlib.sha256(open(os.path.join(here, p), 'rb').read()).hexdigest()
entry = {
 'lane': 'claude/modest-ramanujan-xt1cwm', 'date_utc': '2027-01-01',
 'handoff': {'file': 'new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md', 'commit': '20f037ea12ac5a8a34aeb5f2e763295319472c98'},
 'source_checkpoint': '7febc33c6585239744cf1fcb02591d90b59a2322',
 'coherent_contact_proofs': {'commit': '32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c', 'files': ['COHERENT-CONTACT-COVER-20261231.md', 'MIXED-CONTACT-CONCURRENCY-20261231.md']},
 'correspondences_09': 'b09fba2571efaa3c7c5f9cdf3f22aeb63056a72b',
 'codex_releases_audited': {r['label']: r['commit'] for r in data['releases'] if r['id'].startswith('R')},
 'peer_heads_scanned_for_citations': heads,
 'peer_heads_read': read_heads,
 'shared_proof_ledger': {'branch': 'claude/obelisk-algorithm-walkthrough', 'commit': 'aa0f78587', 'file': 'algorithm-20261223/joint-closure/LEDGER.md', 'later_heads': {'0915b4252': 'section K added (the native battery on three fixtures); E6 derived', '5916a44ce': 'E8 derived; F5 reconciles from its own stated prices; F7 and E11 new open items; the rows mapped below unchanged', '098ecbef2': 'J10 and section L added (the handoff battery checklist); no row changed', '4e55549d9': 'E11 and F7 derived; F8 new open row; the rows mapped below unchanged', '44f045262': 'intermediate head (E11), not read', '0aba421ca': 'F8 derived; J3 also rests on Lean row 106 (every chart); section M added; the rows mapped below unchanged', '37279a4ba': 'intermediate head, read only in the diff to 0aba421ca', 'b6b825763': 'intermediate head, read only in the diff to 0aba421ca'}, 'note': 'absent at a0887be1d (00:04 UTC), published at aa0f78587 (00:46 UTC); this entry maps onto its IDs and adds rows for O1, O2 and O4'},
 'ledger_cross_reference': {'P1-cover': ['B1', 'B3'], 'P2-kernel': ['C1'], 'P2-graded': ['C2'], 'H-disc': ['D1'], 'S-amb': ['D2'], 'P1-read': ['J9', 'A7'], 'R2-repl': ['J8'], 'R4-subst': ['J8'], 'R11-id': ['J8'], 'Q': ['H']},
 'verdict': 'Under the existing primitives none of the four obligations (progress, source identity and attachment, signed reference and control, time and measure) is forced; each has a published countermodel (rechecked here for O1 in Lean and O3 with own exact code; those for O2 and O4 are written proofs with native runs reported by their releases). Open, partly answered on Jan 1: whether minimal supplies for the four compose.',
 'claims': [{'id': n['id'], 'obligation': n['obligation'], 'statement': n['label'], 'status': n['status'], 'sources': n['sources'], 'evidence': n['evidence'],
             'checked_here': n['checked_here'] or 'no'} for n in data['nodes']],
 'files': {p: sha(p) for p in BUNDLE},
}
json.dump(entry, open(os.path.join(here, 'LEDGER-ENTRY.json'), 'w', encoding='utf8'), indent=1, ensure_ascii=False)
with open(os.path.join(here, 'SHA256SUMS'), 'w') as f:
    for p in BUNDLE + ['LEDGER-ENTRY.json']: f.write('%s  %s\n' % (sha(p), p))
print('LEDGER-ENTRY.json: %d claims, %d peer heads; SHA256SUMS: %d files' % (len(entry['claims']), len(heads), len(BUNDLE) + 1))
