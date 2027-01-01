def upper(rows):
 p={}
 for r in rows:
    while r and (i:=r.bit_length()-1) in p:r^=p[i]
    if r:p[i]=r
 return p
