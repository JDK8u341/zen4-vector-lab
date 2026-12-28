"""Public Zen4 core encodings, EventSelect and UnitMask.
Use bin/Data/Events/0x19_0x7.xml for the 0x75 used in this experiment.
Raw 0xC0 and 0x76 are common instruction and cycle anchors in each group.
"""
events={
 'ins':0xc0,'cyc':0x76,'ops':0xc1,'br':0xc2,'brmp':0xc3,'ld':0x129,
 'otherHit':0xf670,'otherL3':0xf671,
 'pfL2':0xff70,'pfL3':0xff71,'pfMem':0xff72,'mabSum':0x5f,
 'l2strHit':0x0170,'l2strL3':0x0171,'l1strHit':0x2070,'l1strL3':0x2071,
 'l1strideHit':0x4070,'l1strideL3':0x4071,'l1regHit':0x8070,'l1regL3':0x8071,
 'l2nextHit':0x0270,'l2nextL3':0x0271,'l2upHit':0x0470,'l2upL3':0x0471,
 'l2burstHit':0x0870,'l2burstL3':0x0871,'l2strideHit':0x1070,'l2strideL3':0x1071,
 'pfL2allHit':0x1f70,'pfL2allL3':0x1f71,'pfL1allHit':0xe070,'pfL1allL3':0xe071,
 'l2Rd':0x8060,'l2Hw':0x0260,'l2miss':0x0864,'l2hit':0x6064,
 'allL2':0x0144,'allCCX':0x0244,'allMem':0x0844,'all':0xdf44,
 'demand':0xdf43,'hw':0xdf5a,'mabLS':0x3f41,'mabHW':0x4041,'mabAll':0x7f41,
 'dmL2':0x0143,'dmCCX':0x0243,'hwL2':0x015a,'hwCCX':0x025a,
 'dtlb':0xff45,'dtlbWalk':0xf045,'split64':0x0147,'split4k':0x0247,
 'lqFull':0x02ae,'sqFull':0x04ae,'retStall':0x20af,'notReady':0x02d6,
 'swDisp':0x014b,'swHit':0x0152,'swMab':0x0252,'swFill':0xdf59,
 'l2strMem':0x0172,'l1strMem':0x2072,'l1strideMem':0x4072,'l1regMem':0x8072,
 'feSlot':0x1000001a0,'beSlot':0x100001ea0,'smtSlot':0x1000060a0,'empty':0xa9,
 'l2fillCCX':0x100000265,'l2fillMem':0x100000865,
 'simd':0x04cb,'fpSch':0x40ae,'intreg':0x01ae,
}
sets={
 'check':'ops br brmp ld','pf':'pfL2 pfL3 pfMem mabSum',
 'str':'l2strHit l2strL3 l1strHit l1strL3','reg':'l1strideHit l1strideL3 l1regHit l1regL3',
 'next':'l2nextHit l2nextL3 l2upHit l2upL3','burst':'l2burstHit l2burstL3 l2strideHit l2strideL3',
 'origin':'pfL2allHit pfL2allL3 pfL1allHit pfL1allL3','req':'l2Rd l2Hw l2miss l2hit',
 'data':'allL2 allCCX allMem all','mab':'demand hw mabLS mabHW','src':'dmL2 dmCCX hwL2 hwCCX',
 'tlb':'dtlb dtlbWalk split64 split4k','stall':'lqFull sqFull retStall notReady',
 'soft':'swDisp swHit swMab swFill','mem':'l2strMem l1strMem l1strideMem l1regMem',
 'slots':'feSlot beSlot smtSlot empty','response':'l2fillCCX l2fillMem mabAll mabSum',
 'trace':'l2burstHit l2burstL3 allL2 allCCX',
 'trace2':'pfL2 pfL3 allL2 allCCX',
 'correlate':'l2burstHit l2burstL3 l2strHit l2strL3',
 'waiting':'mabSum lqFull notReady ld',
 'diag':'allL2 allCCX allMem mabSum',
 'balance70':'pfL2 l2strHit l2burstHit otherHit','balance71':'pfL3 l2strL3 l2burstL3 otherL3',
 'aggregate':'demand hw swFill all','line':'ld split64 split4k all',
 'burden':'l2burstL3 allL2 allCCX mabSum',
 'signature':'l2strHit l2strL3 l2miss mabSum','sides':'pfL2 pfL3 l2miss mabSum',
 'cal':'br ld all mabSum','traffic':'allL2 allCCX l2miss pfL3'
}
def names(group): return ['ins','cyc',*sets[group].split()]
def codes(group): return [events[k] for k in names(group)]
def ini(group):
    # A single, un-multiplexed user-mode event set. Do not reset other PMU clients.
    ev=['0x%09x'%(0x410000|v) for v in codes(group)]
    lines=['#Core','Arch, ZN','Predefined, fCpuMhz','Predefined, fTimerMhz','Predefined, fEventSets','Section, Zen4',
           ', '.join(ev+['0x0','0x0','ZenProbe'])]
    lines += ['Value, _v%d, ZenProbe, %s'%(i,v) for i,v in enumerate(ev)]
    lines += ['Formula, fZ%d, %s, _v%d * 1.0'%(i,k,i) for i,k in enumerate(names(group))]
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    from pathlib import Path
    for g in sets: Path(f'{g}.ini').write_text(ini(g), encoding='ascii')
