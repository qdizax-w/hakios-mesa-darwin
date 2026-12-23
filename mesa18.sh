#!/bin/bash
# mesa18.sh: only libOSMesa.8.dylib, from the build into out/ and out18/ (libdarwin-gl.dylib is shim18.sh's)
set -euo pipefail
W=$HOME/hakios/gles; source $HOME/hakios/ios18/ul.sh; O=$W/out; cd $W
llvm-strip -x -o $O/libOSMesa.8.dylib.in build/src/gallium/targets/osmesa/libOSMesa.8.dylib
llvm-install-name-tool -id /darwin/lib/libOSMesa.8.dylib $O/libOSMesa.8.dylib.in
$HOME/hakios/darwin/arch/arm64/tools/pacstrip macho $O/libOSMesa.8.dylib.in $O/libOSMesa.8.dylib | tail -1
"$LDID" -S $O/libOSMesa.8.dylib; cp -f $O/libOSMesa.8.dylib $W/out18/; ls -la $W/out18/libOSMesa.8.dylib
