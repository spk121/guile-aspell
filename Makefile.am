# Copyright 2009, 2013, 2016, 2017, 2021, 2026 Michael L Gran

# This file is part of guile-aspell.

# guile-aspell is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.

# guile-aspell is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

# You should have received a copy of the GNU General Public License
# along with guile-aspell.  If not, see <http://www.gnu.org/licenses/>.


## Process this file with automake to produce Makefile.in
ACLOCAL_AMFLAGS = -I m4

### FLAGS ###

### MAIN TARGETS ###

### SOURCES ###

SOURCES = \
	aspell.scm

GOBJECTS = $(SOURCES:%.scm=%.go)

guilesite_DATA = $(SOURCES)
guilecache_DATA = $(GOBJECTS)
CLEANFILES = $(GOBJECTS)
GUILE_WARNINGS =                                          \
  -Wunbound-variable -Warity-mismatch -Wshadowed-toplevel \
  -Wmacro-use-before-definition                           \
  -Wunused-variable                                       \
  -Wduplicate-case-datum -Wbad-case-datum                 \
  -Wformat

SUFFIXES = .scm .go
.scm.go:
	$(top_builddir)/pre-inst-env $(GUILE_TOOLS) compile $(GUILE_TARGET) $(GUILE_WARNINGS) -o "$@" "$<"


### LINKER ###

### OTHER RULES ###

### CHECK ###

TESTS = \
	tests/spell.scm \
	tests/set-lang.scm \
	tests/load-without-dictionary.scm \
	tests/correct.scm \
	tests/suggest.scm \
	tests/store-replacement.scm \
	tests/new-speller-error.scm \
	tests/free-speller.scm \
	tests/find-cygwin-dll.scm \
	tests/enumeration.scm \
	tests/word-order.scm \
	tests/docstrings.scm \
	tests/add-word.scm \
	tests/speller-lifetime.scm

TEST_EXTENSIONS = .scm

SCM_LOG_DRIVER = \
  $(top_builddir)/pre-inst-env \
  $(GUILE) --no-auto-compile \
      $(top_srcdir)/build-aux/test-driver.scm

# AM_SCM_LOG_FLAGS = --no-auto-compile -L "$(top_srcdir)"

test: check

### DOCUMENTATION ###

# Prefer using HTML as our distcheck documentation target, rather than
# DVI, because for some of our automated builds, downloading texlive
# or basictex takes a fair amount of time.
AM_DISTCHECK_DVI_TARGET = html

info_TEXINFOS = \
	doc/guile-aspell.texi

### DISTRIBUTION ###

EXTRA_DIST = \
	AUTHORS \
	NEWS \
	README.md \
	COPYING \
	pre-inst-env.in \
	$(SOURCES) \
	doc/fdl-1.3.texi \
	build-aux/texinfo.tex \
	build-aux/config.guess \
	build-aux/config.sub \
	build-aux/test-driver.scm \
	$(TESTS)

### INSTALLATION ###
