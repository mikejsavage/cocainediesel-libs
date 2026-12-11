#! /bin/sh

. ./common_linux.sh

standard_cmake box3d box3d-20261130 src/libbox3d*.a "-DBOX3D_SAMPLES=OFF -DBOX3D_UNIT_TESTS=OFF"

mv build/box3d/linux-debug/libbox3dd.a build/box3d/linux-debug/libbox3d.a

cp box3d-20261130/include/box3d/*.h build/box3d

rm -r box3dbuild
