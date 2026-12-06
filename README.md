# guile-aspell

[![Ubuntu](https://github.com/spk121/guile-aspell/actions/workflows/ubuntu.yml/badge.svg)](https://github.com/spk121/guile-aspell/actions/workflows/ubuntu.yml)
[![macOS](https://github.com/spk121/guile-aspell/actions/workflows/macos.yml/badge.svg)](https://github.com/spk121/guile-aspell/actions/workflows/macos.yml)
[![MinGW](https://github.com/spk121/guile-aspell/actions/workflows/mingw.yml/badge.svg)](https://github.com/spk121/guile-aspell/actions/workflows/mingw.yml)
[![Docs](https://github.com/spk121/guile-aspell/actions/workflows/docs.yml/badge.svg)](https://spk121.github.io/guile-aspell)
[![License: GPL v3+](https://img.shields.io/badge/license-GPL--3.0--or--later-blue.svg)](COPYING)

guile-aspell is a spellcheck module for [GNU Guile](https://www.gnu.org/software/guile/),
an implementation of Scheme. It checks strings against a dictionary
and suggests alternate words, using the
[GNU Aspell](http://aspell.net/) spellcheck library.

- Project home: <https://github.com/spk121/guile-aspell>
- Manual: <https://spk121.github.io/guile-aspell>
- Email: Mike Gran <spk121@yahoo.com>

## Example

```scheme
(use-modules (aspell))

(aspell-set-lang "en_US")
(aspell-correct? "tomorrow")   ; => #t
(aspell-word "tommorow")       ; => ("tomorrow" "tomorrows" ...)
```

## Requirements

- Guile 3.0, 2.2 or 2.0
- The Aspell library, plus at least one Aspell dictionary, such as
  `aspell-en`

## Installation

From a release tarball:

```sh
./configure
make
make check
make install
```

When building from a git checkout, run `autoreconf -vif` first.

This installs the Scheme module, its compiled form, and the Texinfo
manual. See the `INSTALL` file for the general options of the
`configure` script. guile-aspell adds two of its own:

- `--with-guilesitedir=DIR`: where to install `aspell.scm`
- `--with-guilecachedir=DIR`: where to install the compiled `aspell.go`

You can also just copy `aspell.scm` into the Guile site directory.

## License

guile-aspell is free software, released under the GNU General Public
License, version 3 or later. See [COPYING](COPYING). The manual is
released under the GNU Free Documentation License, version 1.3 or
later.
