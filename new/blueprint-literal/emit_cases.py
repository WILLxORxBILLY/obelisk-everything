"""Stream packed *instructions*, never data or expected outputs, to tests/physical.rs.

By default the Rust test invokes this script. To reuse an emission:
python3 -B emit_cases.py > /tmp/programs.bin
LITERAL_PROGRAMS=/tmp/programs.bin cargo test --release --test physical
"""
import csv
import hashlib
import json
import sys

import machine as m


def rows(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def send(s, op, variant, end, w, expected=None):
    raw = m.pack(w)
    if expected is not None:
        assert len(w) == int(expected["blocks"])
        assert hashlib.sha256(raw).hexdigest() == expected["sha256"]
    sys.stdout.buffer.write(f"{s} {op} {variant} {end} {len(w)}\n".encode())
    sys.stdout.buffer.write(raw)


def main():
    words = {r['module']: r for r in rows(m.DATA / 'words.csv')}
    paths = m.DATA / 'optimal.csv'
    optimized = rows(paths)
    for s in m.SCHEMES:
        for op in m.OPS:
            end, w = m.program(s, op)
            send(s, op, 'direct', end, w, words[m.module(s, op)])
            if s == 'Wide' and op == 'Load':
                send(s, op, 'line', end, [u for v in w for u in m.local(v)])
        for row in optimized:
            if row['scheme'] == s:
                op = row['operation']
                plan = {k: json.loads(row[k]) for k in ['Join', 'Split']}
                end, w = m.program(s, op, plan)
                assert end == int(row['slots'])
                send(s, op, 'cuts', end, w, row)


if __name__ == '__main__':
    if not __debug__:
        sys.exit('assertions required')
    main()
