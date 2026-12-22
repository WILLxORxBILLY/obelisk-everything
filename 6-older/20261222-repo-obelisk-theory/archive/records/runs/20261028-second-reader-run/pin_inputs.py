"""tracker #95: write hashes.json, the pins of every frozen input the second-reader replicate reads.

For each file: its sha256, its git blob id computed from its bytes, and the blob id git holds for it at HEAD; it
STOPS (writes nothing) if any file is missing, untracked at HEAD, or differs from HEAD. Writes only hashes.json in
this folder. Makes no reader call, no network request.
Run (desk; rerun only on the head's word, since rerunning re-pins):  python3 -I pin_inputs.py
tracker #95

tracker #96 (Amendment v4.0): also pins predictions96.md, the capture log and the stopped first run's two logs (A4.4).
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import inputs as INP  # noqa: E402

D92 = 'records/runs/20261028-direction-check-run/'
# name -> what it is for R2 (the brief's list first, then the further files the R2 scripts read)
FILES = {
    D92 + 'blinded.jsonl': 'the blinded texts by opaque id (gate and reads)',
    D92 + 'gate_items.jsonl': 'the frozen gate texts (gate)',
    D92 + 'gate_key.jsonl': "the gate's key: opaque id -> unit and role (gate)",
    D92 + 'plan_gate.json': 'the gate order: 12 anchors, 28 probes (gate)',
    D92 + 'plan_reads.json': 'the read order: jitter rounds, then the singles (reads, verdict, compare)',
    D92 + 'projection.json': 'projected calls, for the steps-1b-3 cap (gate, reads)',
    D92 + 'provisions.jsonl': 'the provision texts for the prompt slot (gate, reads, capture)',
    D92 + 'paragraphs.jsonl': 'the raw paragraph texts for the keyword subset (verdict, compare)',
    D92 + 'stands.json': 'the key: essays -> paragraphs -> opaque ids (verdict, compare only)',
    D92 + 'key.jsonl': 'the essays\' key (read by no R2 script; pinned so the key is whole, Amendment v3.0 A3.2 (a))',
    D92 + 'draws.jsonl': 'the draws (read by no R2 script; pinned so the draws are whole, A3.2 (a))',
    D92 + 'verify.py': "the source of the capture's synthetic paragraph (read as text by test_r2.py only)",
    D92 + 'gate_log.jsonl': "R1's gate calls (read by no R2 script; pinned, A3.2 (a))",
    D92 + 'verdict_report.txt': "R1's committed verdict report (copied into compare_report.txt; the identity check)",
    D92 + 'verify_calls.jsonl': "R1's verification calls V1-V3: the capture's cost ratio (A3.1 (d))",
    'records/runs/20261028-first-real-check/predictions94.md': 'the predictions of Amendment v3.0 (the guard checks '
                                                              'it at the word commit too, A3.9 (a) 3)',
    D92 + 'step0_report.txt': "step 0's report; its last line must be the pass line (guard)",
    D92 + 'format_gate.json': "Amendment v2.0's format gate, the sentences beside the verdict (verdict, compare)",
    D92 + 'preamble.json': "the Haiku template: the capture's diff print; never matched by an R2 call",
    D92 + 'reads_log.jsonl': "R1's reads, the first reader's side of the comparison (compare)",
    D92 + 'gate_result.json': "R1's gate result, printed beside R1's verdict line (compare)",
    D92 + 'blind.py': "the tokeniser of verdict.py's keyword rule, imported by path (verdict, compare)",
    'records/runs/20261022-ratification-reader/PROTOCOL.md': 'the reader protocol: the frozen §6.1 prompt (reader_call '
                                                              'also pins its sha256)',
    'records/runs/20261022-ratification-reader/probes.jsonl': "the reader gate's probe table (gate)",
    'records/runs/20261028-step-classing/stepclass88.py': 'the classing and verdict module (gate, verdict, compare; '
                                                          'also pinned by sha256 in gate.py and verdict.py)',
}
R2 = 'records/runs/20261028-second-reader-run/'                    # tracker #96
FILES['records/runs/20261028-first-real-check/predictions96.md'] = 'the predictions of Amendment v4.0 (A4.9; the guard ' \
                                                                   'checks it at the word commit too, A4.5 item 5)'
FILES[R2 + 'capture_sonnet_calls.jsonl'] = 'the capture call, counted in CALLS_SPENT (A4.4)'
FILES[R2 + 'gate_log-run1-stopped.jsonl'] = "the stopped first run's gate call, counted in CALLS_SPENT, never scored (A4.4)"
FILES[R2 + 'stops-run1-stopped.jsonl'] = "the stopped first run's stop record, never read by a step (A4.4)"
ABSENT = [D92 + 'stops.jsonl', D92 + 'outage.json']
# review94 F9 / A3.2 (e) v3.2: the nine #92 scripts the copies are made from, by full sha256
for _f, _w in (('reader_call.py', 'R2 copy'), ('request_check.py', 'R2 copy'), ('runloop.py', 'R2 copy'),
               ('gate.py', 'R2 copy'), ('reads.py', 'R2 copy'), ('verdict.py', 'R2 copy'),
               ('capture_sonnet_template.py', 'R2 copy'), ('mock_reader.py', 'R2 copy'), ('test_runner.py', 'R2 copy')):
    FILES[D92 + _f] = f"#92's {_f}, the base of the {_w}'s diff (DIFF.md)"
# the key: a call-making script (capture, gate, reads) never opens these; its guard checks them through git only
KEY = {D92 + 'stands.json', D92 + 'key.jsonl'}


def main():
    head = INP.git('rev-parse', 'HEAD').stdout.strip()
    out, bad = {}, []
    for rel, what in FILES.items():
        p = os.path.join(INP.REPO, rel)
        if not os.path.isfile(p):
            bad.append(f'{rel}: missing')
            continue
        blob = INP.blob_id(p)
        at_head = INP.git('rev-parse', f'HEAD:{rel}').stdout.strip()
        if at_head != blob:
            bad.append(f'{rel}: not committed as it stands (HEAD blob {at_head or "none"}, file {blob})')
        out[rel] = {'sha256': INP.sha256_file(p), 'git_blob': blob, 'bytes': os.path.getsize(p), 'what': what}
        if rel in KEY:
            out[rel]['key'] = True
    for rel in ABSENT:
        if os.path.exists(os.path.join(INP.REPO, rel)):
            bad.append(f'{rel}: exists (expected absent)')
    if bad:
        print('STOP, nothing written:\n  ' + '\n  '.join(bad))
        return 2
    r2 = {rel: {'sha256': INP.sha256_file(os.path.join(INP.REPO, rel))} for rel in INP.r2_scripts()}   # F9
    doc = {'tracker': '#95',
           'what': ('the frozen inputs of the second-reader replicate (W-045), by sha256 and git blob id; inputs.verify() '
                    'checks every entry before any R2 call and before verdict.py and compare.py read anything'),
           'pinned_at_commit': head, 'files': out, 'absent': ABSENT, 'r2_scripts': r2}
    json.dump(doc, open(INP.PINS, 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    open(INP.PINS, 'a').write('\n')
    print(f'hashes.json written: {len(out)} files pinned at {head}; {len(ABSENT)} must stay absent; '
          f'{len(r2)} R2 scripts pinned')
    return 0


if __name__ == '__main__':
    sys.exit(main())
