
from pathlib import Path
base=Path("tmp/draft")
t=(base/"before.tex").read_text()
b=(base/"before.py").read_text().replace("'Rigidity','Beyond spheres'","'Rigidity','Rising charge','Beyond spheres'").replace("'From phase to memory','Compression proof'","'From phase to memory','Optimal probe','Compression proof'").replace("'Area and capacity','Spin transport'","'Area and capacity','Unknown settings','Spin transport'")
for was,now in [(12,15),(11,14),(10,13),(9,11),(8,10),(7,8),(6,7)]: t=t.replace(r'\head{'+str(was)+'. ',r'\head{'+str(now)+'. ')
t=t.replace('Send two copies of the same two-component amplitude around a loop in an\nantisymmetric state.', 'Prepare two two-port systems in the alternating state and send them\nthrough the same loop.').replace('Pages 8--10','Pages 9--13').replace('on page 11','on page 14').replace('page 13','page 16').replace('Page 9','Page 11').replace('on page 8','on page 9')
t=t.replace(r'Here $q$ is electric flux divided by $4\pi$ up to orientation. This',r'Choose volume $e^\psi r^2 dv\wedge dr\wedge d\Omega$, with $d\Omega$ the oriented sphere area form. Then ${*}\FF=-q\,d\Omega$ and $q=-\int{*}\FF/(4\pi)$. This')
t=t.replace('only required on the stated family of solutions.',r'only required on the stated family of solutions. Continuity includes the limits of zero stream at fixed field and zero field at fixed stream.')
t=t.replace('A single stream alone is covered by the zero-field test up to Lorentz frame.',r'A stream of the same time orientation ($X^\sharp$ past-directed here) is covered by the zero-field test up to Lorentz frame.')
t=t.replace('The physical\ncost of these interrogations is separate from storing the outgoing record.',r'This presumes a coherent comparison of transports. The rectangle itself includes a spacelike edge and is not a causal trajectory. Its cost is separate from storing the outgoing record.')
t=t.replace('There is no shared three-vector\nlinear in both $k$ and all fields across all rays.',r'In fact a fixed vector bilinear in $k$ and $\FF$ could never reproduce all fields. For pure electric or magnetic fields, the two opposite axial nulls give zero, hence their sum, the time direction, maps to zero. Linearity then forces the squared norm at $(1,\mathbf n)$ to be even in $\mathbf n$ for every field, contradicting nonzero energy flux.')
t=t.replace('and rounding $o(Ns^2)$.',r'and an allowed $o(Ns^2)$ reliability reserve.')
t=t.replace('total slots to second order over the sky with any positive full-support\nweight,',r'leading slot coefficient over a fixed normalized sky with fixed local matter data, $Q(k)$ and a positive full-support weight,')
t=t.replace('These are simulations of an assumed evolution, with no observational data\nor fitted loop weights.',r'The second history on page 7 holds charge fixed after $v=15$. For each sign, $-r\Delta f=0.92901238$ for $v=15$ to 25 at all three sampled radii $10,14,20$ at $h=1/64$. These numbers simulate the stated dynamics.')
t=t.replace('These four logs cover 29 declarations.',r'\texttt{ProbeBound.lean} checks the finite trace bound and equality witness. Five logs cover 33 declarations. \texttt{probe.py} checks the full two-qubit response symbolically and in 1,000 test cases.')
for marker,f in [('7. What','rise'),('10. The sharp','optimal'),('13. Construct','unknown')]:
    w='\\newpage\n\\head{'+marker
    assert w in t
    t=t.replace(w,(base/(f+'.tex')).read_text()+'\n'+w)
Path('charge.tex').write_text(t)
Path('build.py').write_text(b)
