# embedFiglet

```{image} ../figlet.png
:alt: embedFiglet
:class: spl-logo dark-light
:align: center
:width: 520px
```

<p class="spl-tagline">
Large ASCII-art banners from C++ and MATLAB, with the fonts compiled in.
</p>

```text
                 _              _ _____ _       _      _
  ___ _ __ ___  | |__   ___  __| |  ___(_) __ _| | ___| |_
 / _ \ '_ ` _ \ | '_ \ / _ \/ _` | |_  | |/ _` | |/ _ \ __|
|  __/ | | | | || |_) |  __/ (_| |  _| | | (_| | |  __/ |_
 \___|_| |_| |_||_.__/ \___|\__,_|_|   |_|\__, |_|\___|\__|
                                          |___/
```

**embedFiglet** is a small C++ library implementing a subset of
[FIGlet](http://www.figlet.org): it prints a string in large letters, built
from ordinary characters, on any output stream. Unlike the `figlet` command it
works inside your program on text produced at run time, and it reads no font
file: nine fonts are compiled into the library.

```cpp
#include "Figlet.hh"

Figlet::standard.print( "Hello" );                               // to std::cout
Figlet::small.printFramed( "Done", std::cout, Figlet::FIGLET_DOUBLE );
```

## Explore the documentation

::::{grid} 1 2 3 3
:gutter: 3

:::{grid-item-card} {octicon}`rocket;1.5em;sd-mr-1` Getting started
:link: usage
:link-type: doc

Build and install the library, run the tests, link it from CMake.
:::

:::{grid-item-card} {octicon}`mortar-board;1.5em;sd-mr-1` Tutorial
:link: doxygen/html/index
:link-type: doc

Fonts, print modes, frames and rules, with their real output.
:::

:::{grid-item-card} {octicon}`code;1.5em;sd-mr-1` C++ API reference
:link: index_CPP
:link-type: doc

Class `Figlet::Banner`, the font objects and the enums.
:::

:::{grid-item-card} {octicon}`graph;1.5em;sd-mr-1` MATLAB
:link: matlab
:link-type: doc

The MEX function `Figlet`: fonts, modes and frames from MATLAB.
:::

:::{grid-item-card} {octicon}`law;1.5em;sd-mr-1` License & author
:link: LICENSE
:link-type: doc

BSD 2-clause license. Written by Enrico Bertolazzi, University of Trento.
:::

::::

## Build in one minute

::::{tab-set}

:::{tab-item} CMake
```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release   # configure
cmake --build build                              # build
cmake --install build --prefix /path/to/prefix   # install
```
Add `-DUTILS_ENABLE_TESTS=ON` and run `ctest --test-dir build` for the tests.
:::

:::{tab-item} rake
```bash
rake build   # configure, build and install the library in lib/
rake run     # build and run the tests
rake doc     # build this documentation
```
:::

:::{tab-item} FetchContent
```cmake
include( FetchContent )
FetchContent_Declare(
  embedFiglet
  GIT_REPOSITORY https://github.com/ebertolazzi/embedFiglet.git
  GIT_TAG        master   # pin to a commit or tag for reproducible builds
)
FetchContent_MakeAvailable( embedFiglet )

target_link_libraries( my_app PRIVATE embedFiglet::embedFiglet )
```
:::

::::

Requires CMake and a C++20 compiler (Clang, GCC or MSVC); no other
dependency. The source code is on
[GitHub](https://github.com/ebertolazzi/embedFiglet).

```{toctree}
:hidden:
:maxdepth: 2

Getting started <usage>
C++ API <index_CPP>
MATLAB <matlab>
Author <author>
License <LICENSE>
```
