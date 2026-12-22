"""Exact normal form of i^p X^x Z^z. Bit zero is the leftmost cell.
The sign on a crossing is the one in OneLaw.Words.sign.
"""

from itertools import product

from .boundary import Invalid

I = (0, 0, 0)
X = (1, 0, 0)
Z = (0, 1, 0)


def mul(left, right):
    x, z, p = left
    a, b, q = right
    return x ^ a, z ^ b, (p + q + 2 * (z & a).bit_count()) % 4


def act(word, position):
    x, z, p = word
    return position ^ x, (p + 2 * (z & position).bit_count()) % 4


def other(a, b):
    return int(a != b)


def change(a, b):
    # Z^a crosses X^b. Read the sign difference from the opposite order.
    return other(mul((0, a, 0), (b, 0, 0))[2], mul((b, 0, 0), (0, a, 0))[2])


def branch(q, yes, no):
    return other(no, change(q, other(yes, no)))


def require(condition):
    if not condition:
        raise Invalid("Core encoding check failed. No answer certified.")


def pauli_product(words):
    answer = I
    for word in words:
        x = sum(1 << i for i, c in enumerate(word) if c in "XYJ")
        z = sum(1 << i for i, c in enumerate(word) if c in "YZJ")
        answer = mul(answer, (x, z, word.count("Y") % 4))
    return answer


def matrix(word):
    m = [[0, 0], [0, 0]]
    for j in range(2):
        i, p = act(word, j)
        m[i][j] = (1, "i", -1, "-i")[p]
    return m


def frame():
    # Obtain the four projective lines using the two positions and the two
    # eigenlines of their exchange. Compute both permutations by acting on them.
    lines = ((0, 1), (1, 0), (1, 1), (-1, 1))

    def perm(w):
        mat = matrix(w)

        def image(u, v):
            x, y = (r * u + s * v for r, s in mat)
            return next(i for i, (a, b) in enumerate(lines) if x * b == a * y)

        return [image(*line) for line in lines]

    j = mul(X, Z)
    y = mul((0, 0, 1), j)
    require(mul(j, j) == (0, 0, 2) and mul(y, y) == I and mul(Z, X) == mul((0, 0, 2), j))
    moves = [[0, 0]]
    for op in (Z, X, Z, X):
        pos, p = act(op, moves[-1][0])
        moves.append([pos, (moves[-1][1] + p // 2) % 2])
    require(moves[-1] == [0, 1])

    def response(w):
        return "".join(str((mul(w, t)[2] - mul(t, w)[2]) % 4 // 2) for t in (X, Z))

    response_words = {k: response(w) for k, w in (("O", I), ("X", X), ("Z", Z), ("Y", j))}
    require(response(y) == response(j) and list(response_words.values()) == ["00", "01", "10", "11"])
    return {
        "response_words": response_words,
        "position_mark": moves,
        "X": matrix(X),
        "Z": matrix(Z),
        "XZ": matrix(j),
        "Y": matrix(y),
        "lines": [list(x) for x in lines],
        "names": ["is", "is not", "both", "neither"],
        "X_action": perm(X),
        "Z_action": perm(Z),
        "crossing_bits": [change(a, b) for a, b in product(range(2), repeat=2)],
    }


def compile_bits(tests, support, targets):
    """One reduced ordered decision DAG shared by all little-endian output bits."""
    nodes = []
    ids = {}

    def tree(rows, depth, bit):
        first = (targets[rows[0]] >> bit) & 1
        if all((targets[i] >> bit) & 1 == first for i in rows):
            return first
        require(depth < len(support))
        q = support[depth]
        children = []
        for value in (1, 0):
            sub = [i for i in rows if tests[q][i] == value]
            if sub:
                children.append(tree(sub, depth + 1, bit))
        if len(set(children)) == 1:
            return children[0]
        node = (q, *children)
        if node not in ids:
            ids[node] = len(nodes) + 2
            nodes.append(list(node))
        return ids[node]

    roots = [tree(list(range(len(targets))), 0, bit) for bit in range(max(1, max(targets).bit_length()))]

    # Independent evaluation uses the signed product. Never certify the tree by shape.
    def read(node, i):
        if node < 2:
            return node
        q, yes, no = nodes[node - 2]
        value = tests[q][i]
        # One child suffices. The missing arm is immaterial for this assignment.
        return branch(value, read(yes, i) if value else 0, 0 if value else read(no, i))

    for i, t in enumerate(targets):
        require(sum(read(root, i) << bit for bit, root in enumerate(roots)) == t)
    return {"roots": roots, "branches": nodes}


def factor(row_ids, answer_ids):
    """Encode a single-valued finite arrow using binary IDs, without a label convention."""
    if not row_ids:
        return {"roots": [], "branches": []}
    width = max(row_ids).bit_length()
    tests = [[(r >> bit) & 1 for r in row_ids] for bit in range(width)]
    return dict(compile_bits(tests, list(range(width)), answer_ids), size=max(row_ids) + 1)
