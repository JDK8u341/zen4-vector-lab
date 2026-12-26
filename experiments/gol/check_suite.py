"""Use upstream test_rules as-is. If a full run exits early, keep the exit code
and run a second pass that prints each test name before it starts."""
from make_duel import *
def check(cc):
    home=Path(cc)
    original=up/'tests/test_rules.cpp'
    variants=['stock','logic','stream','rows']
    def build(o,tag):
        statuses=[]
        for code in variants:
            files={src/'cli/main.cpp':o}
            if code in ('logic','stream'):files.update({soup:home/'soup_engine_p.obj',rule:home/(code+'_avx512.obj')})
            if code=='rows':files[rule]=home/'rows_avx512_x.obj'
            name='suite_'+code+tag+'.exe'
            link(cc,name,files)
            r=sp.run([home/name],capture_output=True,text=True,errors='replace')
            print(cc,name,hex(r.returncode & 0xffffffff),r.stdout.strip(),r.stderr[-380:].strip(),flush=True)
            statuses.append(r.returncode)
        return statuses
    compile(cc,original,home/'rules.obj')
    if any(build(home/'rules.obj','')):
        s=original.read_text(encoding='utf8')
        s=re.sub(r'^    (test_\w+)\(\);',r'    std::cerr << "\1" << std::endl; \1();',s,flags=re.M)
        s=s.replace('const RuleSpec spec = parse_rule(rstr);','std::cerr << rstr << std::endl; const RuleSpec spec = parse_rule(rstr);')
        p=Path('test_names.cpp');p.write_bytes(s.encode())
        compile(cc,p,home/'names.obj',['-Iupstream/tests'])
        build(home/'names.obj','_names')
    sp.run([home/'duel_rows.exe','test'],check=True)
if __name__=='__main__':
    for c in ('gcc','clang'):check(c)
