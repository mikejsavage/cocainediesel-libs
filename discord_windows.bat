mkdir build
mkdir build\discord
mkdir build\discord\windows-debug
mkdir build\discord\windows-release

cmake -S discord-rpc -B discordbuild -G "Visual Studio 17 2022"
cmake --build discordbuild --config Debug
cmake --build discordbuild --config Release

copy discordbuild\Debug\discord.lib build\discord\windows-debug
copy discordbuild\Debug\discord.pdb build\discord\windows-debug
copy discordbuild\Release\discord.lib build\discord\windows-release

rmdir /S /Q discordbuild
