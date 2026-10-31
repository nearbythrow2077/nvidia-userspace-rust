#!/usr/bin/env python3
"""Inventory installed NVIDIA 595 runtime ELF libraries without loading them.

Uses dpkg-query and pyelftools. The target is explicit: installed 595 driver
packages, not CUDA toolkit stubs, firmware, or open kernel modules.
"""
from pathlib import Path
from elftools.elf.elffile import ELFFile
import argparse, hashlib, json, platform, re, subprocess

def query(*args):
    return subprocess.check_output(['dpkg-query', *args], text=True)

def describe(path):
    raw = path.read_bytes()
    with path.open('rb') as file:
        elf = ELFFile(file)
        section = elf.get_section_by_name('.dynamic')
        dynamic = [] if section is None else list(section.iter_tags())
        needed = [tag.needed for tag in dynamic if tag.entry.d_tag == 'DT_NEEDED']
        soname = next((tag.soname for tag in dynamic if tag.entry.d_tag == 'DT_SONAME'), None)
        build_id = None
        for section in elf.iter_sections():
            if section.header.sh_type == 'SHT_NOTE':
                for note in section.iter_notes():
                    if note['n_type'] == 'NT_GNU_BUILD_ID':
                        build_id = note['n_desc']
        dynsym = elf.get_section_by_name('.dynsym')
        exports, imports = [], []
        if dynsym is not None:
            for symbol in dynsym.iter_symbols():
                if not symbol.name:
                    continue
                item = dict(name=symbol.name, address=symbol.entry.st_value,
                            size=symbol.entry.st_size, kind=symbol.entry.st_info.type,
                            binding=symbol.entry.st_info.bind,
                            visibility=symbol.entry.st_other.visibility,
                            section_index=symbol.entry.st_shndx)
                if symbol.entry.st_shndx == 'SHN_UNDEF':
                    imports.append(item)
                elif item['binding'] in ('STB_GLOBAL','STB_WEAK') and item['visibility'] in ('STV_DEFAULT','STV_PROTECTED'):
                    exports.append(item)
        return dict(path=str(path), size=len(raw), sha256=hashlib.sha256(raw).hexdigest(),
                    build_id=build_id, elf_class=elf.elfclass, machine=elf.header.e_machine,
                    soname=soname, needed=needed, exports=exports, imports=imports,
                    exported_function_count=sum(x['kind'] in ('STT_FUNC','STT_GNU_IFUNC','STT_LOOS') for x in exports))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True, help='New JSON file, never overwritten')
    args = parser.parse_args()
    rows = query('-W','-f=${binary:Package}\t${db:Status-Status}\t${Version}\t${Architecture}\n','*nvidia*').splitlines()
    libraries, packages = [], []
    for row in rows:
        package, status, version, architecture = row.split('\t')
        if status != 'installed' or not re.search(r'(?:libnvidia-.*-595|xserver-xorg-video-nvidia-595)(?::\w+)?$', package):
            continue
        packages.append(dict(name=package,version=version,architecture=architecture))
        for name in query('-L',package).splitlines():
            path = Path(name)
            if '/usr/lib/' not in name or '.so' not in path.name or path.is_symlink() or not path.is_file():
                continue
            if path.open('rb').read(4) != b'\x7fELF':
                continue
            data = describe(path)
            data.update(package=package, package_version=version, package_architecture=architecture)
            libraries.append(data)
    report = dict(schema_version=1, scope='installed NVIDIA 595 userspace driver shared objects, both architectures',
                  platform=platform.platform(), packages=packages, library_count=len(libraries),
                  total_stored_bytes=sum(x['size'] for x in libraries), libraries=libraries,
                  limitations=['Static exported symbol and dependency inventory; no library code executed',
                               'CUDA toolkit libraries/stubs, kernel modules, firmware, and other driver branches are outside this selection',
                               'An exported symbol does not establish its implementation behavior',
                               'Only amd64 functions explicitly listed in the reconstruction manifest are rewritten'])
    with args.out.open('x') as output:
        json.dump(report, output, indent=2)
        output.write('\n')
    print(f'{len(packages)} packages, {len(libraries)} libraries, {report["total_stored_bytes"]:,} bytes')

if __name__ == '__main__':
    main()
