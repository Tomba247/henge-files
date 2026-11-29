# Setup-only cmake run for MoltenVK (iPhone), no compiling of MoltenVK itself.
export CPM_SOURCE_CACHE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK-cpm-cache
/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/cmake -G Ninja -S /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK -B /var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK-build \
 -DCMAKE_TOOLCHAIN_FILE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/henge.cmake -DCMAKE_BUILD_TYPE=Release \
 -DCMAKE_OBJC_COMPILER=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/clang -DCMAKE_OBJCXX_COMPILER=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/clang++ \
 -DMOLTEN_VK_WITH_CCACHE=OFF -DGIT_EXECUTABLE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/bin/python3 \
 -DAPPKIT_LIBRARY=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/Projects/Toolchain/sdk/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework \
 -DCPM_SPIRV-Cross_SOURCE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK/External/SPIRV-Cross \
 -DCPM_SPIRV-Tools_SOURCE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK/External/SPIRV-Tools \
 -DCPM_SPIRV-Headers_SOURCE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK/External/SPIRV-Tools/external/spirv-headers \
 -DCPM_Vulkan-Headers_SOURCE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK/External/Vulkan-Headers \
 -DCPM_cereal_SOURCE=/var/mobile/Containers/Data/Application/8C78FD18-32E2-4756-9379-A8DCB128C0FA/Documents/toolchains/MoltenVK/External/cereal \
 -DSPIRV_SKIP_TESTS=ON -DSPIRV_SKIP_EXECUTABLES=ON -DSPIRV_WERROR=OFF \
 -DBUILD_TESTS=OFF -DBUILD_TESTING=OFF -DJUST_INSTALL_CEREAL=ON \
 "-DCMAKE_SHARED_LINKER_FLAGS=-framework CoreGraphics"
echo "exit=$?"
