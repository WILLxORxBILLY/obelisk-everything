"""tracker #95 recheck probe (starscream): no call, no write. (1) A3.6 (h)'s six rows in compare.py appear verbatim
in c38147a's PROTOCOL.md; (2) inforce.allowed_change on adversarial edits of request_check.py; (3) compare.report's
choice of (h) row for a step-2 outage whose CLI message happens to contain 'gateway'. Run: /usr/bin/python3 -I -B."""
import os, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE); sys.dont_write_bytecode = True
import compare as C, inforce as I
p = subprocess.run(['git', '-C', HERE, 'show', 'c38147a:records/runs/20261028-first-real-check/PROTOCOL.md'],
                   capture_output=True, text=True).stdout.split('\n')
print('(1) rows verbatim at c38147a:', [r in p for r in C.JOINT_ROWS])
old = open(os.path.join(HERE, 'request_check.py'), 'rb').read()
V0 = b"VALUE_KEYS = ('thinking', 'max_tokens', 'betas',"
P0 = b"PRESENCE_ONLY = ('metadata', 'diagnostics', 'thread')"
cases = {
    'betas moved to presence-only (allowed)': old.replace(V0, b"VALUE_KEYS = ('thinking', 'max_tokens',").replace(
        P0, b"PRESENCE_ONLY = ('metadata', 'diagnostics', 'thread', 'betas')"),
    'thread moved back to value-compared': old.replace(P0, b"PRESENCE_ONLY = ('metadata', 'diagnostics')").replace(
        b"'top_k')", b"'top_k', 'thread')"),
    'a key dropped from both lists': old.replace(V0, b"VALUE_KEYS = ('thinking', 'max_tokens',"),
    'code appended on the key line': old.replace(P0, P0 + b"; import os"),
    'another line changed': old.replace(b"ABSENT = '<absent>'", b"ABSENT = '<missing>'"),
}
for k, v in cases.items():
    print(f'(2) {k}: changed {v != old}, allowed {I.allowed_change("records/runs/20261028-second-reader-run/request_check.py", old, v)}')
r = 'a stop fired at step 2: INCOMPLETE (outage_unresolved: provider error on x0001: 502 bad gateway)'
kind = 'stopped' if ('before any essay' in r or 'gate' in r) else 'INCOMPLETE'      # compare.report's rule, as written
print(f'(3) (h) row chosen for a step-2 outage mentioning "gateway": {kind} (expected INCOMPLETE)')
