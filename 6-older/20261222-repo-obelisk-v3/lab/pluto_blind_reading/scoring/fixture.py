"""Invented toy collection; creates JSONL in a NEW directory. No external inputs."""
import argparse
import json
from pathlib import Path


def fixture():
    ids = 'abcdefg'
    tokens = ('The blue bell is ninth.', 'The blue bell is not ninth.', 'It used to be ninth.',
              'Mira calls the blue bell ninth.', 'That one?', 'The red door is shut.',
              'If those are bells, the blue one is ninth.')
    context = 'Mira ran the tally.'
    answer = 'affirm deny past quote unclear other qualified'.split()
    labels = dict(key1=answer, key2=answer[:-1]+['affirm'],
                  keyword=['affirm']*6+['qualified'],
                  text='affirm affirm past quote affirm unclear qualified'.split(),
                  state='affirm deny unclear unclear unclear affirm affirm'.split())
    confidence = dict(text=[.8, 1, .9, .8, .7, .4, .5], state=[.7, .9, .97, .98, .99, .8, .6])
    rows = dict(packet=[dict(id=i, group='G'+str(1+j//2), order=j%2, text=t, context=context)
                        for j, (i, t) in enumerate(zip(ids, tokens))])
    for stream, roles in labels.items():
        rows[stream] = [dict(id=i, role=r, speaker='Mira' if i == 'd' else 'narrator',
                             span=t, confidence=confidence.get(stream, [.5]*7)[j])
                        for j, (i, t, r) in enumerate(zip(ids, tokens, roles))]
    rows['text'][3].update(speaker='the tally keeper', span=context)
    rows['text'][4].update(span='invented evidence', retries=2)
    rows['state'][5].update(span='')
    rows['audit'] = [dict(id='d', stream='text', support='implausible', attribution='plausible',
                          note='Alternate name identifies Mira, but the context span only reports a tally.')]
    return rows


def write_rows(path, rows):
    path.write_text(''.join(json.dumps(row)+'\n' for row in rows), encoding='utf-8')


def make(folder):
    folder.mkdir(parents=True, exist_ok=False)
    for name, rows in fixture().items():
        stem = {'text': 'context', 'state': 'lag'}.get(name, name)
        write_rows(folder/(stem+'.jsonl'), rows)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('new_dir', type=Path)
    make(parser.parse_args().new_dir)
