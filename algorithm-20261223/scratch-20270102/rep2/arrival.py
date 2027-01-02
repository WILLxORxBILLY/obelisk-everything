exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/standing.py').read().split("print(")[0])
bit=lambda v,i:(v>>i)&1          # A=bit0 ... H=bit7
b=lambda x,a:bit(a,2)^bit(a,4)^bit(a,6)^(bit(a,0)&bit(x,1))
arr=[(p,p^a,a) for p in range(1,256) for a in axes if B(a,p)]
flip=all(b(R(x),R(a))==1-b(x,a) for p,x,a in arr)
legal_R=all(R(a) in axes for a in axes)
print("legal arrivals:",len(arr),"| reversal maps axes to axes:",legal_R,"| b(Rx,Ra) = 1 - b(x,a) on every legal arrival:",flip)
