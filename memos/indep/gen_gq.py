from itertools import combinations
def gq():
    """27 lines on a cubic surface; B: adjacent iff the lines meet (GQ(2,4) collinearity graph, 10-regular). G=co-B."""
    P=[('a',i) for i in range(6)]+[('b',i) for i in range(6)]+[('c',)+p for p in combinations(range(6),2)]
    def m(x,y):
        if x[0]>y[0]: x,y=y,x
        t=x[0]+y[0]
        if t=='ab': return x[1]!=y[1]
        if t in('ac','bc'): return x[1] in y[1:]
        if t=='cc': return not set(x[1:])&set(y[1:])
        return False
    return 27,[sum(1<<j for j in range(27) if i!=j and m(P[i],P[j])) for i in range(27)]
