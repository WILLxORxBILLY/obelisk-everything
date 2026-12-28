"""Export a blind, offline review form as JSONL; do not join against any key."""
import argparse
import hashlib
import json
from pathlib import Path


def export(packet, dest):
    data = packet.read_bytes()
    rows = [json.loads(line) for line in data.splitlines() if line.strip()]
    ids = set()
    forms = []
    for row in rows:
        if set(row) != {'id', 'group', 'order', 'text', 'context'} or row['id'] in ids:
            raise ValueError('Packet fields/IDs are not blind and unique')
        ids.add(row['id'])
        forms.append({**row, 'role': '', 'speaker': '', 'span': '', 'confidence': None, 'note': ''})
    if not forms:
        raise ValueError('Empty packet')
    with dest.open('x', encoding='utf-8') as out:
        for row in forms:
            out.write(json.dumps(row, ensure_ascii=False) + '\n')
    print(f'{len(forms)} blank rows; source SHA-256 {hashlib.sha256(data).hexdigest()}')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('packet', type=Path)
    p.add_argument('dest', type=Path)
    a = p.parse_args()
    export(a.packet, a.dest)
