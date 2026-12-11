mkdir build
mkdir build\tracy

cmake -S tracy-0.11.1\profiler -B tracybuild -G "Visual Studio 17 2022" -A x64
cmake --build tracybuild --config Release

copy tracybuild\profiler\build\Release\tracy-profiler.exe build\tracy\tracy.exe

rmdir /S /Q tracybuild
