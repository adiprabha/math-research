from lib import stables
def load(f):
    for l in open(f): yield list(map(int,l.split()))[1:]
def al(a): return max(map(len,stables(a)))
