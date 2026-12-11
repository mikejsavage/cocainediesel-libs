mkdir build
mkdir build\box3d
mkdir build\box3d\windows-debug
mkdir build\box3d\windows-release

cmake -S box3d-20261130 -B box3dbuild -G "Visual Studio 17 2022" -DBOX3D_SAMPLES=OFF -DBOX3D_UNIT_TESTS=OFF -DCMAKE_MSVC_RUNTIME_LIBRARY="MultiThreaded$<$<CONFIG:Debug>:Debug>"
cmake --build box3dbuild --config Debug
cmake --build box3dbuild --config Release

copy box3dbuild\src\Debug\box3dd.lib build\box3d\windows-debug\box3d.lib
copy box3dbuild\src\Debug\box3dd.pdb build\box3d\windows-debug
copy box3dbuild\src\Release\box3d.lib build\box3d\windows-release

rmdir /S /Q box3dbuild
