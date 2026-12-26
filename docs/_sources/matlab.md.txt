# MATLAB

The folder `toolbox` wraps the library in a single MEX function, `Figlet`.

## Build

In MATLAB, from the folder `toolbox`:

```matlab
CompileFiglet   % compile the MEX function Figlet
setup           % add the toolbox folders to the path
```

`toolbox/populate_toolbox.rb` copies the current sources from `../src` into
`toolbox/src` before compiling.

## Usage

```matlab
Figlet();                          % print the help
Figlet('');                        % reset font (standard) and mode (smushed)
Figlet('font', 'big');             % select the font
Figlet('mode', 'packed');          % select the print mode
Figlet('Hello');                   % print the banner in the command window
B = Figlet('Hello');               % ... or return it as a cell array of lines
Figlet('frame', 'single', 'Hi');   % framed banner: 'single' or 'double'
Figlet('frame', 'none', 'Hi', '=', '-');  % rules above and below
```

| Command  | Parameter                                                                          |
|----------|------------------------------------------------------------------------------------|
| `font`   | `banner`, `big`, `doom`, `larry3d`, `mini`, `script`, `small`, `standard`, `straight` |
| `mode`   | `smushed`, `packed`, `fullwidth`, `monospaced`                                      |
| `frame`  | `none`, `single`, `double`                                                          |

The font and the mode are remembered between calls. With `'frame','none'`
the two extra strings work as `top` and `bottom` in
`Figlet::Banner::print`: each character gives one full-width rule.

When an output argument is requested, the banner is returned as a column cell
array of strings, one per line, instead of being printed.
