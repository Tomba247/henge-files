# Mesa 25.0.7 compile, one job.
export PYTHONPATH=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/mesa-pytools/site
export PATH=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/bison/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/flex/bin:/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/m4/bin:$PATH
# bison has an old app folder baked in; point it at the current one.
export BISON_PKGDATADIR=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/bison/share/bison
export M4=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/opt/m4/bin/m4
/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/ninja -C /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/bcd-fork/build/mesa-ios/obj -j1
echo "exit=$?"
