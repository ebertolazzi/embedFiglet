<p align="center">
  <img src="figlet.png" alt="embedFiglet" width="560">
</p>

# embedFiglet

**embedFiglet** is a small C++ library that prints text in large ASCII-art
letters, like the [FIGlet](http://www.figlet.org) command, but from inside
your program and on strings built at run time. It reads no font file and needs
no configuration: nine fonts are compiled into the library.

```
 _____               _   _
|  ___| __  __ _  ___| |_(_) ___  _ __   ___
| |_ | '__|/ _` |/ __| __| |/ _ \| '_ \ / __|
|  _|| |  | (_| | (__| |_| | (_) | | | |\__ \
|_|  |_|   \__,_|\___|\__|_|\___/|_| |_||___/
```

📖 **Documentation:** <https://ebertolazzi.github.io/embedFiglet>

## Features

- Nine built-in fonts: `banner`, `big`, `doom`, `larry3d`, `mini`, `script`,
  `small`, `standard`, `straight`.
- Four print modes: smushed (the FIGlet default), packed, full width,
  monospaced.
- Single or double frames around a banner, and rules above and below it.
- Output to any `std::ostream`: the console, a file or a string stream.
- No dependencies; a MATLAB MEX interface in `toolbox/`.
- `scripts/FigletFontConvert.rb` turns a FIGlet `.flf` font into a table to
  embed in the library.

## Quick example

```cpp
#include "Figlet.hh"
#include <sstream>

int
main() {
  Figlet::standard.print( "Fractions" );
  for ( int i = 2; i <= 4; ++i ) {
    std::ostringstream ss;
    ss << "5/" << i << " = " << 5.0/i;
    Figlet::small.print( ss.str().c_str() );
  }
  Figlet::small.printFramed( "DOUBLE", std::cout, Figlet::FIGLET_DOUBLE );
  return 0;
}
```

```
@==================================@
#  ___   ___  _   _ ___  _    ___  #
# |   \ / _ \| | | | _ )| |  | __| #
# | |) | (_) | |_| | _ \| |__| _|  #
# |___/ \___/ \___/|___/|____|___| #
#                                  #
@==================================@
```

## Build

Requires CMake and a C++20 compiler (Clang, GCC or MSVC).

```bash
rake build   # configure, build and install the library in lib/
rake run     # build and run the tests
rake doc     # build the documentation (see doc_generate/README-DOC.md)
```

or with plain CMake:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
cmake --install build --prefix /path/to/prefix
```

From another CMake project:

```cmake
include( FetchContent )
FetchContent_Declare(
  embedFiglet
  GIT_REPOSITORY https://github.com/ebertolazzi/embedFiglet.git
  GIT_TAG        master
)
FetchContent_MakeAvailable( embedFiglet )
target_link_libraries( my_app PRIVATE embedFiglet::embedFiglet )
```

## MATLAB

```matlab
cd toolbox
CompileFiglet; setup;
Figlet('font', 'big');
Figlet('Hello');
```

## License

BSD 2-clause, see [license.md](license.md).

## Author

Enrico Bertolazzi  
Dipartimento di Ingegneria Industriale  
Università degli Studi di Trento  
email: enrico.bertolazzi@unitn.it  
homepage: https://e.bertolazzi.dii.unitn.it
