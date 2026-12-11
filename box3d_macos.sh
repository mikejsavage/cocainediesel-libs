#! /bin/sh

. ./common_macos.sh

standard_cmake box3d box3d-20261130 src/libbox3d*.a "-DBOX3D_SAMPLES=OFF -DBOX3D_UNIT_TESTS=OFF"
mv build/box3d/macos-debug/libbox3dd.a build/box3d/macos-debug/libbox3d.a
