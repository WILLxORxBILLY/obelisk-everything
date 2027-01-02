"""Replay the finite compass checks in the pinned Core XCVI report."""
import argparse
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from intake import PINS, git

CASES = [
    ('compass_rank7_defect.py', [], 'compass_rank7_defect'),
    ('compass_veronese_check.cpp', ['4', '14'], 'compass_veronese_check'),
    ('compass_extension.cpp', ['14'], 'compass_extension'),
    ('compass_extension_range.cpp', ['17', '15'], 'compass_extension_15_17'),
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--large', action='store_true', help='include dimensions 15 to 17')
    args = parser.parse_args()
    src = json.loads((PINS/'sources.json').read_bytes())['anchors']['C96']
    report = git('cat-file', 'blob', src['blob']).decode()
    blocks = dict(re.findall(r'^## (compass_\w+\.\w+)\n\n```\n(.*?)```', report, re.M | re.S))
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp)
        for name, params, target in CASES:
            if not args.large and name == 'compass_extension_range.cpp':
                continue
            path = out / name
            path.write_text(blocks[name])
            if name.endswith('.py'):
                cmd = [sys.executable, '-I', str(path)]
            else:
                exe = path.with_suffix('')
                subprocess.run(['g++', '-O3', '-std=c++17', str(path), '-o', str(exe)], check=True)
                cmd = [str(exe), *params]
            result = subprocess.check_output(cmd, text=True, cwd=tmp)
            if result.strip() != blocks[target+'.out'].strip():
                raise ValueError('Different witness or rank for '+target)
            print('PASS', target, flush=True)
            if target == 'compass_veronese_check':
                rows = [subprocess.check_output([str(exe), '7', '7', str(i)], text=True, cwd=tmp)
                        for i in range(9)]
                if ''.join(rows).strip() != blocks['compass_rank7_multiseed.out'].strip():
                    raise ValueError('Different seven-dimensional seed sweep')
                print('PASS nine modular seed traces', flush=True)


if __name__ == '__main__':
    main()
