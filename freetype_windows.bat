mkdir build
mkdir build\freetype
mkdir build\freetype\windows-debug
mkdir build\freetype\windows-release

set FLAGS=
set FLAGS=%FLAGS% -DBUILD_SHARED_LIBS=OFF
set FLAGS=%FLAGS% -DCMAKE_DISABLE_FIND_PACKAGE_BrotliDec=TRUE
set FLAGS=%FLAGS% -DCMAKE_DISABLE_FIND_PACKAGE_BZip2=TRUE
set FLAGS=%FLAGS% -DCMAKE_DISABLE_FIND_PACKAGE_HarfBuzz=TRUE
set FLAGS=%FLAGS% -DCMAKE_DISABLE_FIND_PACKAGE_PNG=TRUE
set FLAGS=%FLAGS% -DCMAKE_DISABLE_FIND_PACKAGE_ZLIB=TRUE

REM Freetype has no static CRT option and no easy way to hack it in from batch
REM So add the following lines above the cpack stuff:
REM string(REPLACE "/MD" "/MT" CMAKE_C_FLAGS_DEBUG "${CMAKE_C_FLAGS_DEBUG}")
REM string(REPLACE "/MD" "/MT" CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE}")

cmake -S freetype-2.13.2 -B freetypebuild -G "Visual Studio 17 2022" %FLAGS%
cmake --build freetypebuild --config Debug
cmake --build freetypebuild --config Release

copy freetypebuild\Debug\freetyped.lib build\freetype\windows-debug\freetype.lib
copy freetypebuild\Debug\freetyped.pdb build\freetype\windows-debug

copy freetypebuild\Release\freetype.lib build\freetype\windows-release

rmdir /S /Q freetypebuild
