from collections import deque

# (name,w,h,x,y)
P=[("A",1,2,0,0),("Gold",2,2,1,0),("B",1,2,3,0),("C",1,2,0,2),("Rot",2,1,1,2),("D",1,2,3,2),("1",1,1,1,3),("2",1,1,2,3),("3",1,1,0,4),("4",1,1,3,4)]

D={"↓":(0,1),"↑":(0,-1),"←":(-1,0),"→":(1,0)}

def key(s):
    return tuple(sorted((P[i][1],P[i][2],x,y) for i,(x,y) in enumerate(s)))

def cells(i,x,y):
    return {(x+a,y+b) for a in range(P[i][1]) for b in range(P[i][2])}

s0=tuple((p[3],p[4]) for p in P)
q=deque([s0]);par={key(s0):None};

while q:
    s=q.popleft()
    if s[1]==(1,3): break
    occ=set().union(*[cells(i,*s[i]) for i in range(10)])
    for i,(x,y) in enumerate(s):
        own=cells(i,x,y)
        for d,(dx,dy) in D.items():
            n=cells(i,x+dx,y+dy)
            if all(0<=a<4 and 0<=b<5 for a,b in n) and not (n-own)&occ:
                t=s[:i]+((x+dx,y+dy),)+s[i+1:]
                if key(t) not in par:
                    par[key(t)]=(s,i,d);q.append(t)

path=[]
while par[key(s)]:
    p,i,d=par[key(s)];path.append((P[i][0],d));s=p

path.reverse()
g=[]

for n,d in path:
    if g and g[-1][0]==n:
        g[-1][1]+=d
    else: 
        g.append([n,d])

print(len(path),len(g))
for k,(n,d) in enumerate(g,1):
    print(k,n,d)
