#!/usr/bin/env python3
"""Run independent userspace differential validators against one compiled Rust .so."""
from pathlib import Path
import argparse, hashlib, json, subprocess, sys

ROOT=Path(__file__).resolve().parents[1]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--library',type=Path,default=ROOT/'bin/libnvidia_userspace_re.so')
    parser.add_argument('--outdir',type=Path,required=True,help='New directory for this run')
    args=parser.parse_args()
    library=args.library.resolve(strict=True)
    args.outdir.mkdir()  # Refuse to overwrite any prior validation run.
    outdir=args.outdir.resolve()
    commands=[
        ('nvml',['--rust-library',str(library),'--output',str(outdir/'nvml.json')]),
        ('cuda',['--library',str(library),'--out',str(outdir/'cuda.json')]),
        ('nvenc',['--library',str(library),'--out',str(outdir/'nvenc.json')]),
        ('opticalflow',['--library',str(library),'--output',str(outdir/'opticalflow.json')]),
    ]
    tls=ROOT/'validation/verify_tls.py'
    if tls.exists():
        commands.append(('tls',['--library',str(library),'--out',str(outdir/'tls.json')]))
    results=[]
    for component,arguments in commands:
        command=[sys.executable,str(ROOT/f'validation/verify_{component}.py'),*arguments]
        result=subprocess.run(command,cwd=ROOT,capture_output=True,text=True)
        (outdir/f'{component}.stdout.txt').write_text(result.stdout)
        (outdir/f'{component}.stderr.txt').write_text(result.stderr)
        results.append(dict(component=component,exit_code=result.returncode,report=f'{component}.json'))
        print(f'{component}: '+('passed' if result.returncode==0 else 'FAILED'))
    summary=dict(status='passed' if all(x['exit_code']==0 for x in results) else 'failed',
                 library=str(library),library_sha256=hashlib.sha256(library.read_bytes()).hexdigest(),components=results,
                 scope='Only the reconstructed, explicitly scoped userspace paths; this does not validate a complete driver')
    (outdir/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    if summary['status']!='passed':
        raise SystemExit(1)

if __name__=='__main__':main()
