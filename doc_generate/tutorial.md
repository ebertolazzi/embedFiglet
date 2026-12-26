# embedFiglet tutorial {#mainpage}

`embedFiglet` prints large ASCII-art letters from ordinary text, like the
[FIGlet](http://www.figlet.org) command, but from inside a C++ program and on
strings built at run time. No font file or configuration is read: the fonts
are tables compiled into the library.

## A first example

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
  return 0;
}
```

prints

```text
 _____                _   _
|  ___| __  __ _  ___| |_(_) ___  _ __   ___
| |_ | '__|/ _` |/ __| __| |/ _ \| '_ \ / __|
|  _|| |  | (_| | (__| |_| | (_) | | | |\__ \
|_|  |_|   \__,_|\___|\__|_|\___/|_| |_||___/

 ___   __ ___         ___     ___
| __| / /|_  )  ___  |_  )   | __|
|__ \/ /  / /  |___|  / /  _ |__ \
|___/_/  /___| |___| /___|(_)|___/
```

and so on for `5/3` and `5/4`.

## Fonts

Each font is a global object of class Figlet::Banner in namespace `Figlet`:
Figlet::banner, Figlet::big, Figlet::doom, Figlet::larry3d, Figlet::mini,
Figlet::script, Figlet::small, Figlet::standard and Figlet::straight.

```text
Figlet::big.print("big")          Figlet::small.print("small")
 _     _                                           _ _
| |   (_)                          ___ _ __   __ _| | |
| |__  _  __ _                    (_-<| '  \ / _` | | |
| '_ \| |/ _` |                   /__/|_|_|_|\__,_|_|_|
| |_) | | (_| |
|_.__/|_|\__, |                   Figlet::mini.print("mini")
          __/ |
         |___/                    ._ _  o ._  o
                                  | | | | | | |
```

The script `scripts/FigletFontConvert.rb` converts a FIGlet `.flf` font file
into a `Figlet_Font_*.cc` table that can be added to the library.

## Print modes {#printmode}

A banner can be laid out in four ways (enum Figlet::PrintMode), selected with
Banner::setSmushed(), Banner::setPacked(), Banner::setFullWidth() and
Banner::setMonospaced():

| Mode                        | Layout                                                    |
|-----------------------------|-----------------------------------------------------------|
| `FIGLET_SMUSHED` (default)  | standard FIGlet layout: adjacent letters overlap          |
| `FIGLET_PACKED`             | letters are moved left until they touch, no overlap       |
| `FIGLET_FULLWIDTH`          | every letter takes the width defined in the font          |
| `FIGLET_MONOSPACED`         | every letter takes the same width                         |

```text
 ____                        _               _
/ ___| _ __ ___  _   _  ___ | |__   ___   __| |
\___ \| '_ ` _ \| | | |/ __|| '_ \ / _ \ / _` |
 ___) | | | | | | |_| |\__ \| | | |  __/| (_| |
|____/|_| |_| |_|\__,_||___/|_| |_|\___| \__,_|

 ____               _              _
|  _ \  __ _   ___ | | __ ___   __| |
| |_) |/ _` | / __|| |/ // _ \ / _` |
|  __/| (_| || (__ |   <|  __/| (_| |
|_|    \__,_| \___||_|\_\\___| \__,_|

  _____           _   _    __        __  _       _   _     _
 |  ___|  _   _  | | | |   \ \      / / (_)   __| | | |_  | |__
 | |_    | | | | | | | |    \ \ /\ / /  | |  / _` | | __| | '_ \
 |  _|   | |_| | | | | |     \ V  V /   | | | (_| | | |_  | | | |
 |_|      \__,_| |_| |_|      \_/\_/    |_|  \__,_|  \__| |_| |_|

  __  __
 |  \/  |   ___    _ __     ___
 | |\/| |  / _ \  | '_ \   / _ \
 | |  | | | (_) | | | | | | (_) |
 |_|  |_|  \___/  |_| |_|  \___/
```

The mode is a property of the font object, so it stays in effect for later
calls on the same font: call Banner::setSmushed() to go back to the default.

## Frames {#framemode}

Banner::printFramed() draws a frame around the banner (enum Figlet::FrameMode):

```text
Figlet::small.printFramed( "SINGLE", std::cout, Figlet::FIGLET_SINGLE );
+-------------------------------+
|  ___  ___ _  _  ___ _    ___  |
| / __||_ _| \| |/ __| |  | __| |
| \__ \ | || .` | (_ | |__| _|  |
| |___/|___|_|\_|\___|____|___| |
|                               |
+-------------------------------+

Figlet::small.printFramed( "DOUBLE", std::cout, Figlet::FIGLET_DOUBLE );
@==================================@
#  ___   ___  _   _ ___  _    ___  #
# |   \ / _ \| | | | _ )| |  | __| #
# | |) | (_) | |_| | _ \| |__| _|  #
# |___/ \___/ \___/|___/|____|___| #
#                                  #
@==================================@
```

## Rules above and below

The optional arguments `top` and `bottom` of Banner::print() add full-width
rules: every character of the string becomes one line made of that
character, as wide as the banner.

```text
Figlet::small.print( "Done", std::cout, "=", "-=" );
======================
 ___
|   \  ___  _ _   ___
| |) |/ _ \| ' \ / -_)
|___/ \___/|_||_|\___|

----------------------
======================
```

## Limits

- A banner holds at most Figlet::maxLenght columns (256): the letters that do
  not fit are dropped.
- Characters missing from a font are printed as a space.
- Only 7-bit ASCII text is supported: do not pass UTF-8 accented letters.
- The output goes to any `std::ostream` (`std::cout` by default), so a banner
  can also be written into a `std::ostringstream` or a log file.
- The font objects are global and keep an internal line buffer, so they must
  not be used concurrently from several threads.
