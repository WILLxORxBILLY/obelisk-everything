# For each judgment in a .obl file: write a copy with only that judgment, one with it turned over
# (prove <-> refute), and for force judgments one with the answer changed. Run each and print exit codes.
import re, subprocess, sys, os
BIN = 'obelisk-lang'
out = 'audit/flips'
for path in sys.argv[1:]:
    lines = open(path).read().splitlines()
    head = [l for l in lines if not re.match(r'^(prove|refute) ', l)]
    judg = [l for l in lines if re.match(r'^(prove|refute) ', l)]
    base = os.path.basename(path)[:-4]
    r = subprocess.run([BIN, 'run', path], capture_output=True, text=True)
    print(f'{base}: whole file exit {r.returncode}')
    for k, j in enumerate(judg):
        flipped = ('refute ' + j[6:]) if j.startswith('prove ') else ('prove ' + j[7:])
        variants = [('as is', j), ('turned over', flipped)]
        m = re.match(r'^(prove|refute) force\((.*), (\d)\)$', j)
        if m: variants.append(('answer changed', f'{m.group(1)} force({m.group(2)}, {1 - int(m.group(3))})'))
        codes = []
        for tag, line in variants:
            f = f'{out}/{base}_{k}_{tag.replace(" ", "_")}.obl'
            open(f, 'w').write('\n'.join(head + [line]) + '\n')
            codes.append(f'{tag}={subprocess.run([BIN, "run", f], capture_output=True, text=True).returncode}')
        print(f'  {j:<55} ' + ' '.join(codes))
