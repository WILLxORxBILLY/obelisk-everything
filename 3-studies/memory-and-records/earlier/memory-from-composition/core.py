"""Exact finite checks for the congruence boundary."""
from itertools import product

def right_congruence(read, join, n):
    return all(read[join(x,z)] == read[join(y,z)]
               for x,y,z in product(range(n), repeat=3)
               if read[x] == read[y])

def check():
    read=(0,0,1)
    table=(0,0,0, 0,0,2, 0,0,0)
    join=lambda x,y:table[3*x+y]
    assert read[0]==read[1]
    assert read[join(0,2)] != read[join(1,2)]
    assert not right_congruence(read,join,3)
    print("three-record witness passed")
    print("the right-congruence predicate and witness square were checked")

if __name__ == "__main__":
    check()
