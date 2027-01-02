"""The verdict as one solid object, for the home page. Own code, standard library only. Reads data/claims.js and writes data/verdict.js.

A slab in four equal parts, one for each question. Each part is carried by the countermodels that carry its answer, one pillar for each. A pillar goes down to what the
countermodel rests on, step by step, as the claim graph says. Where the graph draws no support the pillar ends in a break line. Above the slab hangs the open question, a
frame that does not close. Nothing here is set by hand but sizes: the parts, the pillars, what they stand on, the rings and the break lines all come from the graph.

'solid' is the specification for tools/models.py, 'at' the points that the picture on the home page names: tools/render_cycles.py says where the camera sees them."""
import math
from common import *

PART, GAP_, HIGH, DEEP, BALL, ROD = 86, 2, 14, 46, 10, 12                       # widths in millimetres: one part, the slit, the slab, the radius of a ball, a rod
BREAK = [(-10.8, 0), (-4.5, 0), (-2.3, 4), (2.3, -4), (4.5, 0), (10.8, 0)]      # the same break line as on the plate
OPEN = 44                                                                       # how high the open frame hangs


def main():
    C = read_js('claims.js')
    N = {n['id']: n for n in C['nodes']}
    under = lambda i: [e['source'] for e in C['edges'] if e['kind'] == 'rests' and e['target'] == i]
    G, at = {}, {}

    def add(kind, mat, name, r, d, tag=None):
        g = G.setdefault((kind, mat, name, r), dict(kind=kind, mat=mat, name=name, r=r, data=[], tags=[]))
        g['data'].append([round(float(x), 4) for x in d])
        g['tags'].append(tag)

    def rod(mat, name, r, a, b, tag=None):
        add('rod', mat, name, r, (*a, *b), tag)

    def frame(mat, name, r, x, y, w, h, d, tag, slit=0):
        """the twelve edges of a box. With a slit the two long edges at the top do not close"""
        X, Y, Z = (x - w / 2, x + w / 2), (y - h / 2, y + h / 2), (-d / 2, d / 2)
        for v in Y:
            for z in Z:
                if slit and v == Y[1]:
                    rod(mat, name, r, (X[0], v, z), (x - slit / 2, v, z), tag)
                    rod(mat, name, r, (x + slit / 2, v, z), (X[1], v, z), tag)
                else:
                    rod(mat, name, r, (X[0], v, z), (X[1], v, z), tag)
            for u in X:
                rod(mat, name, r, (u, v, Z[0]), (u, v, Z[1]), tag)
        for u in X:
            for z in Z:
                rod(mat, name, r, (u, Y[0], z), (u, Y[1], z), tag)
        for u in X:
            for v in Y:
                for z in Z:
                    add('ball', mat, name, r, (u, v, z), tag)

    def claim(i, x, y):
        """the sign of one claim with its centre at (x, y), and the lowest point of it"""
        n, s = N[i], N[i]['status']
        at[i] = [round(x, 3), round(y, 3), BALL]
        if s == 'countermodel':                                                 # two halves with one outline: in one the fact holds, in the other it does not
            add('half', 'countermodel', 'countermodel: the half in which the fact holds', BALL, (x, y, 0, -1, 0, 0), i)
            for u, v, a in (((0, 1, 0), (1, 0, 0), math.pi), ((0, 0, 1), (1, 0, 0), math.pi), ((0, 1, 0), (0, 0, 1), 2 * math.pi)):
                add('arc', 'countermodel', 'countermodel: the half in which it does not', .6, (x, y, 0, *u, *v, BALL - .6, 0, a), i)
        elif s == 'derived':
            add('ball', 'derived', 'derived under its premises', BALL, (x, y, 0), i)
            for a in (-8.5, -2.5, 3.5):
                rod('supplied', 'derived: the dashes say that premises are under it', .7, (x + a, y - BALL - 2, 0), (x + a + 5, y - BALL - 2, 0), i)
        elif s == 'supplied':
            h = 8
            for a in (-1, 1):
                for b in (-1, 1):
                    for c in (-1, 1):
                        p = (x + a * h, y + b * h, c * h)
                        add('ball', 'supplied', 'premise: supplied, and nothing forces it', .8, p, i)
                        for k in range(3):
                            q = list(p)
                            q[k] -= (a, b, c)[k] * 5
                            rod('supplied', 'premise: supplied, and nothing forces it', .8, p, q, i)
            return y - h
        else:
            raise SystemExit('verdict.py has no sign for the role %s of %s' % (s, i))
        if n['recheck'] != 'none':                                             # how much was rechecked: a whole ring or half of one
            whole = n['recheck'] == 'full'
            add('arc', 'black', 'rechecked by the deep pass: ' + ('all of it' if whole else 'a part'), .8, (x, y, 0, 0, 1, 0, 1, 0, 0, BALL + 3.4, 0, 2 * math.pi if whole else math.pi), i)
        return y - BALL

    def stand(i, x, top):
        """a rod down from height 'top', the sign of claim i, and below it all that it rests on"""
        r = BALL if N[i]['status'] != 'supplied' else 8
        rod('grey', 'rests on', 1.5, (x, top, 0), (x, top - ROD - .4, 0), i)
        low = claim(i, x, top - ROD - r)
        L = under(i)
        for k, j in enumerate(L):
            dx = (k - (len(L) - 1) / 2) * 24
            if dx:                                                              # two premises stand side by side: the rod goes out to each of them first
                rod('grey', 'rests on', 1.5, (x, low - 8, 0), (x + dx, low - 8, 0), j)
                add('ball', 'grey', 'rests on', 1.5, (x + dx, low - 8, 0), j)
            stand(j, x + dx, low - 8 if dx else low + .4)
        if len(L) > 1:
            rod('grey', 'rests on', 1.5, (x, low + .4, 0), (x, low - 8, 0), i)
            add('ball', 'grey', 'rests on', 1.5, (x, low - 8, 0), i)
        if N[i]['terms'] is not None:                                          # the graph draws no support: a break line
            rod('grey', 'no support is drawn', 1.5, (x, low + .4, 0), (x, low - 7, 0), i)
            P = [(x + a, low - 7 + b, 0) for a, b in BREAK]
            for a, b in zip(P, P[1:]):
                rod('grey', 'no support is drawn', 1, a, b, i)
            for p in P:
                add('ball', 'grey', 'no support is drawn', 1, p, i)

    for k, o in enumerate(('O1', 'O2', 'O3', 'O4')):
        x = (k - 1.5) * PART
        add('slab', 'white', 'the answer to one question: not forced', 2.5, (x, 0, 0, PART - GAP_, HIGH, DEEP), o)
        frame('countermodel', 'its edge has the colour of a countermodel', .8, x, 0, PART - GAP_ - 1.4, HIGH, DEEP - 1.4, o)
        at[o] = [x, 0, DEEP / 2]
        L = [i for i in under('Q') if N[i]['obligation'] == o]
        for j, i in enumerate(L):
            stand(i, x + (j - (len(L) - 1) / 2) * (42 if len(L) < 3 else 28), -HIGH / 2 + 1)
    if 'Q' not in under('Q-join'):
        raise SystemExit('the open question no longer rests on the verdict: draw it in another way')
    rod('grey', 'rests on', 1.5, (0, HIGH / 2 - 1, 0), (0, OPEN - HIGH / 2, 0), 'Q-join')
    frame('open', 'open: do the least supplies join into one contract? The frame does not close', 1, 0, OPEN, 4 * PART - GAP_, HIGH, DEEP, 'Q-join', slit=34)
    at['Q-join'] = [0, OPEN, DEEP / 2]
    spec = dict(id='verdict', title='None of the four is fixed: a slab in four parts, and what carries it', source='deep-pass-20261222/visual-atlas/tools/verdict.py', labels=[], groups=list(G.values()))
    write_js('verdict.js', 'verdict', dict(solid=spec, at=at), 'The verdict as one solid object: what stands on what, from the claim graph.')
    print('verdict: %d parts; %d claims stand under the slab, %d of them end in a break line' % (sum(len(g['data']) for g in spec['groups']), len([i for i in at if i in N and i != 'Q-join']), sum(i in N and N[i]['terms'] is not None for i in at)))


if __name__ == '__main__':
    main()
