from check import *
scripts=[direct,relay,swap1,swap2,late,direct*5]
roles=[A,X,W,D]
def example(t,w,flip):
    v=start(t);goal=trace(v,direct)
    if flip:v[A]=(36,v[A][1]^ALL);goal=trace(v,direct)
    def row(V):return [[V[i][0],V[i][1]&1]for i in roles]
    return [row(trace(v,w[:i]))for i in range(len(w)+1)],row(goal)
def main():
    data=dict(banks={t:[[x,y&1]for x,y in start(t)]for t in ROSTER},
              scripts=[[[roles.index(i),roles.index(j)]for i,j in p]for p in scripts],
              h=H,words=[letters(w)for w in WIDE],
              pairs={})
    # Supply the rest of the finite subspace needed for all 44 gate histories.
    q=span(H+[128])
    data['pairs']={a:{x:[B[a][x],C[a][x]]for x in sorted(q)}for a in sorted(q)}
    page=Path('lab.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':')))
    save('../passage.html',page)
if __name__=='__main__':main()
