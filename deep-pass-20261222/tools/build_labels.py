"""Build the quote index LABELS (label -> file on disk) from the scan folders and, if given, a folder of Drive copies.
usage: python3 -I build_labels.py REPO SCRATCH [DRIVE_DIR]
Writes SCRATCH/labels.tsv. Labels: '<top>/<path>' for plain files, '<top>/<container>!<member>' for archive members
(as in SCRATCH/scan/<top>/all.tsv), and 'drive:<name>' for every file under DRIVE_DIR. Unzipped Drive archives are
expected under DRIVE_DIR/<local folder> as listed in ../DRIVE-SOURCES-FOR-QUOTES.tsv."""
import csv, os, sys, glob
csv.field_size_limit(10**9)
repo, S = sys.argv[1], sys.argv[2]
drive = sys.argv[3] if len(sys.argv) > 3 else None
out = csv.writer(open(os.path.join(S, 'labels.tsv'), 'w', newline=''), delimiter='\t', lineterminator='\n')
out.writerow(['label', 'disk']); n = 0
for allp in sorted(glob.glob(os.path.join(S, 'scan', '*', 'all.tsv'))):
    top = os.path.basename(os.path.dirname(allp))
    for r in csv.DictReader(open(allp), delimiter='\t'):
        lab = top + '/' + (r['container'] + '!' + r['path'] if r['container'] else r['path'])
        out.writerow([lab, r['disk']]); n += 1
if drive:
    for root, _, files in os.walk(drive):
        for f in files:
            p = os.path.join(root, f)
            out.writerow(['drive:' + os.path.relpath(p, drive), p]); n += 1
    # archive members: 'drive:<title>!<member>' -> the unzipped local folder named in the manifest
    man = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'DRIVE-SOURCES-FOR-QUOTES.tsv')
    for r in csv.DictReader(open(man), delimiter='\t'):
        loc = os.path.join(drive, r['local_name'])
        if r['drive_title'].endswith('.zip') and os.path.isdir(loc):
            for root, _, files in os.walk(loc):
                for f in files:
                    p = os.path.join(root, f)
                    out.writerow(['drive:' + r['drive_title'] + '!' + os.path.relpath(p, loc), p]); n += 1
print('labels:', n)
