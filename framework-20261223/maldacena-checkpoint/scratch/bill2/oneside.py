import random, sys
sys.path.insert(0, "<repo>/framework-20261223/checks")
import importlib.util
src = open("<repo>/framework-20261223/checks/AllUsesScan.py").read()
head = src.split("def rand_tree")[0]          # check, Reg, W, quad and helpers, without the scan's parts
ns = {"__name__": "lib"}; exec(head, ns)
Reg, W, quad = ns["Reg"], ns["W"], ns["quad"]
def walk_eval(w, steps, x):
    node = x
    for kind, s in steps:
        node = w.turn(s, node) if kind == "fix" else w.turn(node, s)
    return node
def one_side(w, steps, qturns, rng):
    """P: a walk from x (steps: ('fix', s) = s turns the node; ('paid', s) = the node turns s). Q: x turned by fixed things."""
    full = w.full
    Cx = lambda x: walk_eval(w, [("fix", t) for t in qturns], x)
    truth = w.tt(lambda x: w.B(walk_eval(w, steps, x), Cx(x)))
    reg = Reg(w.N, w.inputs)
    paid = [i for i, (k, s) in enumerate(steps) if k == "paid"]
    # success-path node before each paid step, as a function of x; the fixed thing reached after failing at step i
    def node_before(i, x):    # the node before paid step i on the path where no earlier paid step failed: affine in x
        node = x
        for kind, s in steps[:i]: node = w.turn(s, node) if kind == "fix" else node ^ s
        return node
    def fail_thing(i, x):     # on failure at paid step i the node becomes steps[i][1]; the rest of the walk then acts on fixed things
        node = steps[i][1]
        for kind, s in steps[i + 1:]: node = w.turn(s, node) if kind == "fix" else w.turn(node, s)
        return node
    a = [w.tt(lambda x, i=i: w.B(node_before(i, x), steps[i][1])) for i in paid]
    L = [w.tt(lambda x, i=i: w.B(fail_thing(i, x), Cx(x))) for i in paid]
    top = w.tt(lambda x: w.B(walk_eval(w, steps, x), Cx(x)) if all(w.B(node_before(i, x), steps[i][1]) for i in paid) else 0)
    # the success leaf B(A x + alpha, C x) for every x (it is the reading when no paid step fails)
    def succ(x):
        node = x
        for kind, s in steps: node = w.turn(s, node) if kind == "fix" else node ^ s
        return w.B(node, Cx(x))
    Wn = quad(w, reg, w.tt(succ))
    for ai, Li in zip(reversed(a), reversed(L)):
        Wn = Li ^ reg.AND(ai, Wn ^ Li)
    return Wn == truth, reg.ands, len(paid), len(steps) - len(paid) + len(qturns)
if __name__ == "__main__":
    rng = random.Random(276); w = W(4); worst = 0; n = 0
    for _ in range(400):
        L = rng.randint(1, 9); steps = [(rng.choice(["fix", "paid"]), rng.randrange(1, w.N)) for _ in range(L)]
        q = [rng.randrange(1, w.N) for _ in range(rng.randint(0, 4))]
        ok, ands, p, f = one_side(w, steps, q, rng)
        assert ok and ns["fails"] == 0, (steps, q)
        assert ands <= p + f // 2, (ands, p, f)
        worst = max(worst, ands / max(p + f, 1)); n += 1
    print(n, "comparings with the paid turns on one side: every circuit equals the reading; products <= paid + floor(fixed/2); largest products/turns", round(worst, 3))
