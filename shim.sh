#!/bin/bash
# libdarwin-gl.dylib (Bergamota's EAGL shim + CoreAnimation hook) and libOSMesa.8.dylib for the small image, into out/
set -euo pipefail
W=$HOME/hakios/gles S=$HOME/hakios/ref/bergamota/gpu/eagl
source $HOME/hakios/ios18/ul.sh
SDK=$DARWIN_SDK; O=$W/out; mkdir -p $O/obj; cd $W
CC="$XNUDEPS/host/bin/xnu-clang -arch arm64e -isysroot $SDK -mios-version-min=16.0"
CF="-O2 -fvisibility=hidden -I$S/src -I$W/mesa/include -Wno-deprecated-declarations"
PS=$HOME/hakios/darwin/arch/arm64/tools/pacstrip
llvm-strip -x -o $O/libOSMesa.8.dylib.in build/src/gallium/targets/osmesa/libOSMesa.8.dylib
llvm-install-name-tool -id /darwin/lib/libOSMesa.8.dylib $O/libOSMesa.8.dylib.in
$CC $CF -c darwin_gl_setup.c -o $O/obj/setup.o
for f in gl_stubs gl_resolve gl_unimpl osm macro_ctx macro_slots; do $CC $CF -c $S/src/$f.c -o $O/obj/$f.o; done
$CC $CF -fno-objc-arc -fobjc-exceptions -DEAGL_INJECT -c $S/src/eagl.m -o $O/obj/eagl.o
$CC $CF -fno-objc-arc -c $S/src/ca_server_hook.m -o $O/obj/hook.o
$CC -dynamiclib -install_name /darwin/lib/libdarwin-gl.dylib -o $O/libdarwin-gl.dylib.in \
	$O/obj/{setup,gl_stubs,gl_resolve,gl_unimpl,osm,macro_ctx,macro_slots,eagl,hook}.o \
	-framework Foundation -framework CoreFoundation -framework CoreGraphics -framework IOSurface -lobjc $O/libOSMesa.8.dylib.in
for f in libOSMesa.8.dylib libdarwin-gl.dylib; do
	"$PS" macho $O/$f.in $O/$f | tail -2
	"$LDID" -S $O/$f
	llvm-otool -L $O/$f | tail -n +2
done
ls -la $O/*.dylib; file $O/*.dylib
