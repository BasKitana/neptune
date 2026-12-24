"""Build a portable archive from an engine produced by engine.yml."""
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
import zipfile

platform, version = sys.argv[1:]
windows = platform == 'windows-x64'
suffix = '.exe' if windows else ''
stage = Path('engine')
tree = subprocess.check_output(['git', 'rev-parse', 'HEAD:terminal'], text=True).strip()
if (stage / 'source-tree').read_text().strip() != tree:
    sys.exit('Engine does not match terminal/ in this checkout')
(stage / ('herdr' + suffix)).chmod(0o755)
exe = stage / ('neptune' + suffix)
subprocess.run(['rustc', '--edition', '2021', '-O', 'installers/neptune.rs', '-o', exe]
               + (['-C', 'target-feature=+crt-static'] if windows else []),
               env={**os.environ, 'NEPTUNE_VERSION': version}, check=True)
for item in ['installers/preview.toml', 'LICENSE', 'THIRD_PARTY_NOTICES.md']:
    shutil.copy2(item, stage)
licenses = stage / 'licenses'
licenses.mkdir(exist_ok=True)
for folder in ['libghostty-vt','portable-pty']:
    source = next(Path('terminal/vendor', folder).glob('LICENSE*'))
    shutil.copy2(source, licenses / (folder + '.txt'))
shutil.copy2('terminal/LICENSE', licenses / 'Herdr.txt')
if windows:
    shutil.copytree('terminal/packaging/windows/licenses', licenses, dirs_exist_ok=True)
subprocess.run([exe, 'doctor'], check=True)
out = Path('dist')
out.mkdir(exist_ok=True)
archive = out / ('neptune-' + platform + ('.zip' if windows else '.tar.gz'))
if windows:
    with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED) as z:
        for f in stage.rglob('*'):
            if f.is_file():
                z.write(f, f.relative_to(stage))
else:
    with tarfile.open(archive,'w:gz') as tar:
        for f in stage.iterdir():
            tar.add(f, arcname=f.name)
digest = hashlib.sha256(archive.read_bytes()).hexdigest()
(out / 'checksums.txt').write_bytes(f'{digest}  {archive.name}\n'.encode())
