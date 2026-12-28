"""Verify designated pinned sources, never execute their contents. Standard Python 3."""
import argparse
import csv
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[3]
BASE = '5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d'
MIRROR = '6173af25ebc6f41b1e102afda6ea5c6789431779'
S09 = '12fb3e7a6ddbee52c881ed1f780e0ce5c0ace1b63d7ccbb98ac15e51b58b01d8'
MASTER = ('5-conversations/20261222-codex-recovery-master-drive-latest/'
          'Codex-Obelisk-recovery-MASTER-20261222.zip.parts/')
SYNTH = '5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-'


def read(path, repo=ROOT, sha=BASE):
    return subprocess.check_output(['git', '-C', repo, 'show', f'{sha}:{path}'])


def digest(data):
    return hashlib.sha256(data).hexdigest()


def check(data, size, sha, blob=None):
    assert len(data) == int(size) and digest(data) == sha
    if blob:
        assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == blob


def threads():
    bank = 'recovery-20261228/'
    receipts = json.loads(read(bank + 'LIBRARY-BYTE-RECEIPTS.json'))
    for name in ('RECOVERED-THREADS', 'Codex-midnight-to-morning-breakthrough-chain',
                 'Codex-verbatim-load-bearing-excerpts', 'Codex-15-minute-checked-excerpts',
                 'BREAKTHROUGH-READING-MAP', 'HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE',
                 'PROOF-BANK-AND-MEMORY-LAW'):
        item, = (r for r in receipts if r['name'] == name + '.md')
        data = b''.join(read(bank + f) for f in item['paths'])
        check(data, item['size'], item['sha256'])
        print(name, len(data), digest(data))
        if name == 'RECOVERED-THREADS':
            lines = data.decode().splitlines()
            for t, first, last in [(3, 189, 194), (4, 17, 41), (4, 49, 57), (4, 79, 86)]:
                ids = [f'## T{t:02}-B{i:04} ' for i in range(first, last + 2)]
                loc = [next(i for i, s in enumerate(lines, 1) if s.startswith(h)) for h in ids]
                assert loc == sorted(loc)
                print(' ', ids[0].strip('# '), 'through', ids[-2].strip('# '),
                      f'lines {loc[0]}–{loc[-1]-1}')


def archives():
    data = read(SYNTH + 'all-recoverable-breakthrough-passages-20261222.zip')
    with ZipFile(io.BytesIO(data)) as archive:
        assert archive.testzip() is None
        catalog = json.loads(archive.read('SOURCE-CATALOG.json'))
        assert len(catalog) == 99
        for entry in catalog:
            check(archive.read(entry['file']), entry['byte_count'], entry['sha256'])
        print('Passages ZIP', digest(data), 'members', len(archive.namelist()),
              'catalog payloads verified', len(catalog))
    data = read(SYNTH + 'exact-angular-and-entropy-source-addendum-20261223.zip')
    with ZipFile(io.BytesIO(data)) as archive:
        assert archive.testzip() is None
        checks = archive.read('SHA256SUMS.txt').decode().splitlines()
        for line in checks:
            sha, name = line.split('  ', 1)
            assert digest(archive.read(name)) == sha
        receipts = json.loads(archive.read('SOURCE-RECEIPTS.json'))
        for item in receipts:
            check(archive.read(item['local']), item['bytes'], item['sha256'], item['git_blob_sha1'])
        print('Addendum ZIP', digest(data), 'members', len(archive.namelist()),
              'checksums', len(checks), 'source receipts', len(receipts),
              'distinct', len({x['sha256'] for x in receipts}))


def master():
    # Central directory and the relevant early members all lie in just two parts.
    # A sparse temporary file permits standard ZIP CRC checks; no middle member is read.
    with tempfile.TemporaryFile() as stream:
        start = read(MASTER + 'part-aaa')
        end = read(MASTER + 'part-aao')
        assert len(start) == 94371840
        stream.write(start)
        stream.seek(14 * len(start))
        stream.write(end)
        print('Master first/last parts ONLY', digest(start), digest(end))
        with ZipFile(stream) as z:
            index = csv.DictReader(io.StringIO(z.read('FILE-INDEX.csv').decode()))
            by_name = {row['archive_member']: row for row in index}

            def checked(name):
                filename = '01-previous/' + name
                content = z.read(filename)
                row = by_name[filename]
                check(content, row['bytes'], row['sha256'])
                return content.decode()

            ledger = csv.DictReader(io.StringIO(checked('GAP-LEDGER-891-pass45.csv')))
            for row in ledger:
                key = row['gap_id']
                if key not in {'G00564', 'G00568', 'G00569', 'G00570'}:
                    continue
                sub = row['fine_mosaic'].split('/')[0]
                assert row['source'] == 'S09'
                mosaic, = (d for d in json.loads(checked(sub + '/mosaics.json'))
                           if d['gap_id'] == key)
                raw = checked(f'{sub}/ocr/{key}.txt')
                print(key, row['capture_before_seconds'], row['capture_after_seconds'],
                      sub, 'OCR', digest(raw.encode()), 'mosaic listed',
                      '01-previous/' + row['fine_mosaic'] in z.namelist(),
                      'registered image SHA256', mosaic['mosaic_sha256'])


def mirror(repo, save):
    def get(name):
        return read('recovery-handoff/original-media/' + name, repo, MIRROR)

    manifest = json.loads(get('S09.mp4.manifest.json'))
    assert manifest['source_sha256'] == S09 and manifest['bytes'] == 151437355
    with tempfile.TemporaryDirectory() as folder:
        video = Path(folder) / 'S09.mp4'
        h = hashlib.sha256()
        with video.open('wb') as output:
            for item in manifest['parts']:
                raw = get(item['name'])
                check(raw, item['bytes'], item['sha256'], item['git_sha1'])
                output.write(raw)
                h.update(raw)
        assert h.hexdigest() == S09 and video.stat().st_size == manifest['bytes']
        print('S09 checked', len(manifest['parts']), 'parts', video.stat().st_size, h.hexdigest())
        if save:
            save.mkdir(exist_ok=True, parents=True)
            print(subprocess.check_output(['ffmpeg', '-version']).decode().splitlines()[0])
            for second in SAMPLES:
                frame = save / f'{second}.png'
                subprocess.run(['ffmpeg', '-v', 'error', '-n', '-ss', str(second),
                                '-i', video, '-frames:v', '1', '-threads', '1', frame], check=True)
                print('S09', second, digest(frame.read_bytes()))


SAMPLES = (38, 39, 40, 40.5, 41.5, 43, 44, 45, 46.5, 47, 48, 49, 51, 58, 59, 60, 61, 61.3, 61.8, 62, 63)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O so checks are active.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--master', action='store_true')
    parser.add_argument('--mirror', type=Path, help='obelisk-research-20261220 Git checkout')
    parser.add_argument('--frames', type=Path, help='empty output directory for private frames')
    args = parser.parse_args()
    print('Python', sys.version.split()[0], 'Git base', BASE)
    threads()
    archives()
    if args.master:
        master()
    if args.mirror:
        mirror(args.mirror, args.frames)
    print('PASS')
