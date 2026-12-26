# Getting started

- [GitHub repository](https://github.com/ebertolazzi/embedFiglet)

## Build and install

The library has no dependencies. It needs CMake and a C++20 compiler (Clang,
GCC or MSVC).

::::{tab-set}

:::{tab-item} rake
```bash
rake build   # configure, build and install the library in lib/
rake run     # build and run the tests
rake clean   # remove build/, lib/ and bin/
rake doc     # build this documentation
```
:::

:::{tab-item} CMake
```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
cmake --install build --prefix /path/to/prefix
```
Add `-DUTILS_ENABLE_TESTS=ON` to build the tests and run them with
`ctest --test-dir build`.
:::

::::

`rake` reads a few environment variables: `BUILD_TYPE` (default `Release`),
`CMAKE_GENERATOR` (default `Ninja`), `JOBS`, `BUILD_SHARED` (build the shared
library too) and `UTILS_INSTALL_LOCAL` (install in `lib/`, default on).

The installed tree contains `include/Figlet.hh` and the static library,
named after the platform, e.g. `libembedFiglet_osx_static.a`,
`libembedFiglet_linux_static.a` or `embedFiglet_win64_static.lib`.

## Use it from another CMake project

```cmake
include( FetchContent )
FetchContent_Declare(
  embedFiglet
  GIT_REPOSITORY https://github.com/ebertolazzi/embedFiglet.git
  GIT_TAG        master   # pin to a commit or tag for reproducible builds
)
FetchContent_MakeAvailable( embedFiglet )

add_executable( my_app main.cc )
target_link_libraries( my_app PRIVATE embedFiglet::embedFiglet )
```

## First program

```cpp
#include "Figlet.hh"

int
main() {
  Figlet::big.print( "Hello" );
  Figlet::mini.setPacked();
  Figlet::mini.print( "packed letters" );
  Figlet::small.printFramed( "OK", std::cout, Figlet::FIGLET_SINGLE );
  return 0;
}
```

The {doc}`tutorial <doxygen/html/index>` shows every font, mode and frame.

## MATLAB

The folder `toolbox` builds the MEX function `Figlet`; see {doc}`matlab`.
