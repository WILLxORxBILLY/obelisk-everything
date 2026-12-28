from collections import Counter, defaultdict
from contextlib import closing
from pathlib import Path
import re
import sqlite3
import sys

HOME = Path('/Users/will')
LEX = re.compile(rb'(?i)(?<![a-z0-9])\.obl\b|32[- ]word|forcedictionary|9d56c052|recursive otherness|recursive-otherness|deterministic programming language|quantum reasoning agents|indivisible stochastic|non-invertible symmetri|causal nets|endogenous wording|native dictionary|latent dictionary|logic of signs|force logic')

def db_open(path, immutable=False):
    return sqlite3.connect(path.as_uri() + '?mode=ro' + ('&immutable=1' if immutable else ''), uri=True, timeout=1)

def get_counts(body):
    return Counter(m.group(0).decode().lower() for m in LEX.finditer(body or b''))

def hermes():
    root = HOME / '.hermes'
    for db in [root / 'state.db', *sorted((root / 'profiles').glob('*/state.db'))]:
        try:
            with closing(db_open(db)) as conn:
                conn.execute('BEGIN')
                cols = {c[1] for c in conn.execute('pragma table_info(messages)')}
                session_cols = {c[1] for c in conn.execute('pragma table_info(sessions)')}
                titles = dict(conn.execute('select id, title from sessions')) if 'title' in session_cols else {}
                content_cols = [c for c in ('content', 'tool_calls') if c in cols]
                messages = Counter()
                all_sessions = set()
                hits = defaultdict(list)
                for idx, sid, role, *bodies in conn.execute(f'select id,session_id,role,{",".join(content_cols)} from messages order by id'):
                    messages[role] += 1
                    all_sessions.add(sid)
                    word_counts = get_counts(' '.join(x or '' for x in bodies).encode())
                    if word_counts:
                        hits[sid].append((idx, role, word_counts))
                print('STORE', db, 'session ids in messages', len(all_sessions), 'session rows', conn.execute('select count(*) from sessions').fetchone()[0], 'message rows', dict(messages), 'matching sessions', len(hits))
                for sid, rows in sorted(hits.items(), key=lambda t: (-sum(sum(r[2].values()) for r in t[1]), t[0])):
                    cats = Counter()
                    for _, _, counts in rows:
                        cats.update(counts)
                    print(sid, repr(titles.get(sid)), dict(Counter(r[1] for r in rows)), dict(cats), 'row ids', ' '.join(str(r[0]) for r in rows if r[1]=='user'))
        except sqlite3.Error as err:
            print('ERROR', db, str(err))

def antigravity():
    for tag in ('antigravity', 'antigravity-ide', 'antigravity-backup'):
        paths = sorted((HOME / '.gemini' / tag / 'conversations').glob('*.db'))
        count = files = wal_fallback = 0
        hits = defaultdict(list)
        for p in paths:
            for immutable in (False, True):
                try:
                    with closing(db_open(p, immutable)) as conn:
                        rows = list(conn.execute('select idx, step_type, step_payload from steps order by idx'))
                    break
                except sqlite3.Error as err:
                    if immutable:
                        print('ERROR', tag, p.stem, str(err))
                        rows = None
            if rows is None:
                continue
            wal_fallback += immutable
            files += 1
            count += len(rows)
            for idx, t, pl in rows:
                matches = get_counts(pl)
                if matches:
                    hits[p.stem].append((idx, t, matches))
        print('STORE', tag, files, '/', len(paths), 'step rows', count, 'matching DBs', len(hits), 'immutable fallback', wal_fallback)
        for sid, rows in sorted(hits.items(), key=lambda t: (-sum(sum(r[2].values()) for r in t[1]), t[0])):
            cats = Counter()
            for _, _, counts in rows:
                cats.update(counts)
            print(sid, dict(Counter(r[1] for r in rows)), dict(cats), 'user step ids', ' '.join(str(r[0]) for r in rows if r[1]==14))

if __name__ == '__main__':
    globals()[sys.argv[1]]()
