set -e

standard_cmake() {
	mkdir -p "build/$1/macos-debug"
	mkdir -p "build/$1/macos-release"

	cmake -S "$2" -GXcode -B"$1build" -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_OSX_DEPLOYMENT_TARGET=10.15 -DCMAKE_POLICY_VERSION_MINIMUM=3.5 $4
	cmake --build "$1build" $EXTRA_BUILD_ARGS --config Debug
	cmake --build "$1build" $EXTRA_BUILD_ARGS --config Release

	cp "$1build/$(dirname "$3")/Debug/"$(basename "$3") "build/$1/macos-debug"
	cp "$1build/$(dirname "$3")/Release/"$(basename "$3") "build/$1/macos-release"

	rm -rf "$1build"
}
