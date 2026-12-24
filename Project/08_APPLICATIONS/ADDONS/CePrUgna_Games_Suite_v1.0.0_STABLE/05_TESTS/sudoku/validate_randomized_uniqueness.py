import json
from pathlib import Path
MASKS={
1:[0x070,0x198,0x01F,0x16B,0x09D,0x153,0x199,0x0A6,0x0A1],
2:[0x008,0x0B2,0x0EC,0x183,0x17C,0x018,0x003,0x169,0x08C],
3:[0x138,0x085,0x001,0x130,0x08F,0x040,0x0E8,0x0B1,0x004],
}
CLUES={1:40,2:32,3:26}

def rng(s):
    s=(s*25173+13849)&0xffff
    return s or 1

def map9(i,outer,r0,r1,r2):
    g=i//3; pos=i-g*3
    ng=(g+outer)%3
    rot=(r0,r1,r2)[g]
    return ng*3+(pos+rot)%3

def base_answer(x,y):
    offs=(0,3,6,1,4,7,2,5,8)
    return (offs[y]+x)%9+1

def generate(level,seed):
    s=seed or 0xACE1
    vals=[]
    mods=[3,3,3,3,3,3,3,3,2,9,2]
    for m in mods:
        s=rng(s); vals.append(s%m)
    band,rr0,rr1,rr2,stack,cr0,cr1,cr2,trans,dshift,drev=vals
    b=[[0]*9 for _ in range(9)]
    for y in range(9):
        ty=map9(y,band,rr0,rr1,rr2)
        for x in range(9):
            tx=map9(x,stack,cr0,cr1,cr2)
            if trans: tx,ty=ty,tx
            v=base_answer(x,y)
            if drev: v=10-v
            v=((v-1+dshift)%9)+1
            if (MASKS[level][y]>>x)&1: b[ty][tx]=v
            if trans: tx,ty=ty,tx
    return b

def count_solutions(board,limit=2):
    rows=[0]*9; cols=[0]*9; boxes=[0]*9; empt=[]
    for y in range(9):
        for x in range(9):
            v=board[y][x]
            if v:
                bit=1<<(v-1); bi=(y//3)*3+x//3
                if rows[y]&bit or cols[x]&bit or boxes[bi]&bit:return 0
                rows[y]|=bit;cols[x]|=bit;boxes[bi]|=bit
            else: empt.append((x,y))
    n=0
    def rec(k):
        nonlocal n
        if n>=limit:return
        if k==len(empt):n+=1;return
        best=k; bestmask=0; bestcnt=10
        for j in range(k,len(empt)):
            x,y=empt[j];bi=(y//3)*3+x//3
            m=(~(rows[y]|cols[x]|boxes[bi]))&0x1ff
            c=m.bit_count()
            if c<bestcnt:bestcnt=c;best=j;bestmask=m
            if c<=1:break
        if bestcnt==0:return
        empt[k],empt[best]=empt[best],empt[k]
        x,y=empt[k];bi=(y//3)*3+x//3
        m=(~(rows[y]|cols[x]|boxes[bi]))&0x1ff
        while m and n<limit:
            bit=m&-m;m-=bit
            rows[y]|=bit;cols[x]|=bit;boxes[bi]|=bit
            rec(k+1)
            rows[y]^=bit;cols[x]^=bit;boxes[bi]^=bit
        empt[k],empt[best]=empt[best],empt[k]
    rec(0)
    return n

def main():
    report={}
    for level in (1,2,3):
        distinct=set()
        for seed in range(1,1001):
            b=generate(level,seed)
            clues=sum(v!=0 for r in b for v in r)
            assert clues==CLUES[level],(level,seed,clues)
            assert count_solutions(b)==1,(level,seed)
            distinct.add(tuple(tuple(r) for r in b))
        report[str(level)]={"seeds_tested":1000,"unique_solution_pass":1000,"clues":CLUES[level],"distinct_puzzles":len(distinct)}
    Path(__file__).with_name('RANDOMIZED_UNIQUENESS.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
