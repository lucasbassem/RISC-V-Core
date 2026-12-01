"""Independent instruction interpreter and FSM trace checker (standard library)."""
from pathlib import Path
import csv
ROOT=Path(__file__).resolve().parents[1]
MASK=0xffffffff
def sx(x,n):return x-(1<<n) if x>>(n-1) else x
def reference(words):
    regs=[0]*32; regs[2]=1024; mem=[0]*256; pc=0; writes=[]
    for _ in range(5000):
        w=words[pc//4]
        if w==255:return mem,writes
        op=w&127; rd=(w>>7)&31; f3=(w>>12)&7
        a=regs[(w>>15)&31]; b=regs[(w>>20)&31]; f7=w>>25
        ii=sx(w>>20,12); dest=pc+4; value=None
        if op==0x33:
            value={(0,0):lambda:a+b,(32,0):lambda:a-b,(0,7):lambda:a&b,
                (0,6):lambda:a|b,(1,0):lambda:a*b}[(f7,f3)]()
        elif op==0x13:value=a+ii if f3==0 else a<<((w>>20)&31)
        elif op==3:value=mem[((a+ii)&MASK)//4]
        elif op==0x23:
            imm=sx(((w>>25)<<5)|((w>>7)&31),12)
            mem[((a+imm)&MASK)//4]=b
        elif op==0x63:
            imm=sx(((w>>31)<<12)|(((w>>7)&1)<<11)|(((w>>25)&63)<<5)|(((w>>8)&15)<<1),13)
            if (a==b) if f3==0 else (a!=b):dest=pc+imm
        elif op==0x6f:
            imm=sx(((w>>31)<<20)|(((w>>12)&255)<<12)|(((w>>20)&1)<<11)|(((w>>21)&1023)<<1),21)
            value=pc+4; dest=pc+imm
        elif op==0x67:value=pc+4; dest=(a+ii)&0xfffffffe
        else:raise AssertionError(hex(w))
        if value is not None and rd:
            regs[rd]=value&MASK; writes.append((pc,rd,regs[rd]))
        regs[0]=0; pc=dest&MASK
    raise AssertionError('reference timeout')
def verify(folder, multi=False):
    traces=list(csv.DictReader((folder/'trace.csv').open()))
    memory=list(csv.DictReader((folder/'memory.csv').open()))
    for name in ['program1','program2','factorial','branch_sum','edge_cases']:
        words=[int(x,16) for x in (ROOT/'programs'/f'{name}.hex').read_text().split()]
        expected,writes=reference(words)
        actual=[int(x['value_hex'],16) for x in memory if x['test']==name]
        assert actual==expected,(folder,name,'memory differs')
        got=[(int(x['pc'],16),int(x['rd']),int(x['value'],16)) for x in traces if x['test']==name and x['reg_write']=='1']
        assert got==writes,(folder,name,'register commit sequence differs')
        print(f'PASS {folder.name}/{name}: all 256 RAM words and {len(writes)} register writes match independent interpreter')
    if multi:
        states=list(csv.DictReader((folder/'states.csv').open()))
        for name in ['program1','program2','factorial','branch_sum','edge_cases']:
            rows=[x for x in states if x['test']==name]
            for row,nxt in zip(rows,rows[1:]):
                state=int(row['state']); w=int(row['instruction'],16); op=w&127
                expected={0:1,1:2,3:(4 if op==3 else 0),4:0}.get(state)
                if state==2:expected=3 if op in (3,0x23) else (0 if op==0x63 else 4)
                assert int(nxt['state'])==expected,(name,row,nxt)
            assert int(rows[-1]['state'])==1 and int(rows[-1]['instruction'],16)==255
            print(f'PASS {name}: every IF/ID/EX/MEM/WB state transition ({len(rows)} cycles)')
if __name__=='__main__':
    import sys
    for label in (sys.argv[1:] or ['a','b']):verify(ROOT/'results'/f'part_{label}',label=='b')
    print('ALL INDEPENDENT REFERENCE AND FSM CHECKS PASSED')
