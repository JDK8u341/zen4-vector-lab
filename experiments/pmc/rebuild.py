"""Reproduce all report tables in an extracted working copy using only Python 3.10+.
With --raw, rebuild the endpoint tables from the separately bundled .csv.gz files.
Use --report to generate an offline HTML report inside the supplied output directory.
"""
import subprocess as sp
from pathlib import Path
import sys,argparse,os
root=Path(__file__).resolve().parent
def run(*args):
    print('+',*map(str,args),flush=True)
    sp.run([sys.executable,'-X','utf8','-u',*map(str,args)],check=True)
def main():
    os.chdir(root)
    p=argparse.ArgumentParser()
    p.add_argument('--raw',action='store_true')
    p.add_argument('--report',type=Path)
    p.add_argument('--skip-pairs',action='store_true',help='Reuse the pair tables already shipped in this package.')
    a=p.parse_args()
    if a.raw:
        for name in ['single','dense','control','length','forward-win','forward-guest','suffix-win','suffix-guest']:
            if not list(Path(name).glob('*.csv.gz')):raise SystemExit('Missing raw input for '+name+'. Extract the optional raw package into this directory.')
        run('classify.py','control','single','dense','length')
        for osid in ['win','guest']:
            run('endpoints.py','forward-'+osid)
            run('followup.py','suffix-'+osid)
    if not a.skip_pairs:run('evidence.py','--rebuild','--check')
    else:run('evidence.py')
    for name in ['slide','holdout','walk','spacing','edgecheck','padrepeat','fusion','fusion_pmc']:
        run(name+'.py','summary')
    run('xfer.py')
    run('verify_release.py','--data')
    if a.report:run('render.py',a.report.resolve())
if __name__=='__main__':main()
