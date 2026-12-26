"""Reproducible local variants. Leave all tracked files of upstream untouched."""
from make_duel import *
import difflib
logic='''
    // Low count parity, mixed low bits, exactly one high bit, outer carry.
    // The center cell is included in the middle three-cell count.
    const __m512i p = _mm512_ternarylogic_epi64(hsn, hsc, hss, 0x96);
    const __m512i u = _mm512_ternarylogic_epi64(hsn, hsc, hss, 0x7e);
    const __m512i q = _mm512_ternarylogic_epi64(hcn, hcc, hcs, 0x16);
    const __m512i r = _mm512_ternarylogic_epi64(hcn, hcs, p, 0xe8);
    const __m512i j = _mm512_ternarylogic_epi64(u, q, r, 0xc1);
    return _mm512_ternarylogic_epi64(c, p, j, 0xa8);
'''
def replace_body(source,name,body):
    pos=source.index('{',source.index('inline __m512i '+name+'('))+1
    end=source.index('\n}',pos)
    return source[:pos]+body.rstrip()+source[end:]
def patchtext(source,path,new):
    name=path.relative_to(up).as_posix()
    return ''.join(difflib.unified_diff(source.splitlines(True),new.splitlines(True),'a/'+name,'b/'+name,n=3))
def generate():
    a=soup.read_text(encoding='utf-8');b=rule.read_text(encoding='utf-8')
    x=replace_body(a,'b3s23_eval_512',logic)
    y=replace_body(b,'b3s23_eval_a512',logic)
    begin=a.index('__attribute__',a.index('B3/S23 Streaming AVX-512 Stage A'))
    h='// Local comparison against the exact Stage A compiled from '+pin+'\n'
    for label,v in [('gol',a),('six',x)]:
        stop=v.index('__attribute__',v.index('void b3s23_step_8x64_avx512('))
        h+='namespace '+label+' {\n'+v[begin:stop]+'\n}\n'
    Path('stage.hpp').write_bytes(h.encode())
    z=y
    start=z.index('    alignas(64) __m512i in_padded[66];',z.index('void step_8x64_avx512_impl('))
    first=x.index('{',x.index('void b3s23_step_8x64_avx512('))+1
    kernel=x[first:x.index('\n}',first)].strip('\n').replace('fa_sum_512','fa_sum_a512').replace('fa_carry_512','fa_carry_a512').replace('b3s23_eval_512','b3s23_eval_a512').replace('_mm512_load_si512','_mm512_loadu_si512').replace('_mm512_store_si512','_mm512_storeu_si512')
    body='''    if (!plan.orbits && plan.tier == KernelTier::B3S23Fast) {
        // Stream the rows as in soup Stage A. Preserve the API's unaligned
        // and overlapping-buffer behavior by falling through for overlap.
        const auto a = reinterpret_cast<uintptr_t>(in_soa_rows_64x8);
        const auto b = reinterpret_cast<uintptr_t>(out_soa_rows_64x8);
        if ((a < b ? b - a : a - b) >= 64 * 8 * sizeof(uint64_t)) {
            const uint64_t* src = in_soa_rows_64x8;
            uint64_t* dst = out_soa_rows_64x8;
'''+''.join('        '+line+'\n' for line in kernel.splitlines())+'''            return;
        }
    }

'''
    z=y[:start]+body+y[start:]
    for file,text in [('soup_engine_p.cpp',x),('logic_avx512.cpp',y),('stream_avx512.cpp',z)]:
        Path(file).write_bytes(text.encode())
    plain=b.replace('    alignas(64) __m512i in_padded[66];',body+'    alignas(64) __m512i in_padded[66];',1)
    assert plain.count('Stream the rows')==1
    Path('rows_avx512.cpp').write_bytes(plain.encode())
    Path('rows-only.patch').write_bytes(patchtext(b,rule,plain).encode())
    Path('soup-only.patch').write_bytes(patchtext(a,soup,x).encode())
    Path('six-only.patch').write_bytes((patchtext(a,soup,x)+patchtext(b,rule,y)).encode())
    Path('stream-extra.patch').write_bytes(patchtext(y,rule,z).encode())
    Path('combined.patch').write_bytes((patchtext(a,soup,x)+patchtext(b,rule,z)).encode())
def variant(cc):
    inputs=['soup_engine_p','logic_avx512','stream_avx512']
    def make(name):
        s=Path(name+'.cpp');o=Path(cc)/(name+'.obj')
        compile(cc,s,o);print(cc,name,flush=True);return o
    with cf.ThreadPoolExecutor(max_workers=3)as pool:x,y,z=pool.map(make,inputs)
    link(cc,'stock.exe',{})
    link(cc,'logic.exe',{soup:x,rule:y})
    link(cc,'stream.exe',{soup:x,rule:z})
if __name__=='__main__':
    prepare();generate()
    for cc in sys.argv[1:]:variant(cc)
