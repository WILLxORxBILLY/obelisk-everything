"""Counts of ordered triples of words of weight 4 and 8 by class (w1,w2,w3,o12,o13,o23,t), for the 120 fingerprinted codes."""
import json
from concurrent.futures import ProcessPoolExecutor
from gf import triple_classes, words
def job(B): return {','.join(map(str,k)):v for k,v in triple_classes(words(B,48)).items()}
if __name__=='__main__':
    rows=[json.loads(l) for l in open('fps.jsonl')]
    with ProcessPoolExecutor(4) as ex: out=list(ex.map(job,[r['basis'] for r in rows]))
    json.dump(out,open('classes.json','w'))
