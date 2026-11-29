# Setup-only meson run for Mesa 25.0.7 (OSMesa + Zink). No compiling.
export PYTHONPATH=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/mesa-pytools/site
export PATH=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/bison/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/flex/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/m4/bin:$PATH
export NINJA=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/ninja
/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/python3 -m mesonbuild.mesonmain setup /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/bcd-fork/build/mesa-ios/obj /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/mesa-25.0.7 --cross-file /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Shared/mesa-henge-ios-arm64.cross \
 --buildtype=release -Db_ndebug=true --default-library=shared \
 -Dplatforms= -Dgallium-drivers=softpipe,zink -Dvulkan-drivers= -Dosmesa=true \
 -Dopengl=true -Dgles1=disabled -Dgles2=disabled \
 -Dglx=disabled -Degl=disabled -Dgbm=disabled -Dllvm=disabled \
 -Dshader-cache=enabled -Dshader-cache-default=true -Dshader-cache-max-size=256M -Dzlib=enabled \
 -Dxmlconfig=disabled -Dzstd=disabled -Dlibunwind=disabled -Dvalgrind=disabled -Dlmsensors=disabled \
 -Dexpat=disabled -Dbuild-tests=false -Dvideo-codecs= -Dmoltenvk-dir=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK
echo "exit=$?"
