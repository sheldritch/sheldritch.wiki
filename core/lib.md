# core/lib.sh
Functions for importing and handling shell scripts like libraries

For more information on this tome, see </docs/libs.md>


## conjure

Invoke a function a single time, without altering the regular environment (relative to the library dir).

## Usage
- `conjure [--force] LIB/PATH_TO_TOME COMMAND...`
- `conjure [--force] LIB/PATH_TO_FILE.sh COMMAND...`
- `conjure [--force] LIB/[PATH/]* COMMAND...`
- `conjure [--force] LIB/[PATH/]** COMMAND...`


## find_bin

Search all directories in $PATH for the given file.


## lib_paths

Print a colon-separated list of paths considered by SHELDRITCH for use.

### Usage
- `lib_paths`


## path_add

Idempotently add each given path to the end of PATH

### Usage
- `path_add PATHS`


## path_add

Idempotently add each given path to the end of PATH

### Usage
- `path_add_end PATHS`


## path_search

For each path in PATHS, search the directories in PATH_STRING and print any matches.

### Usage
- path_search [option] PATH_STRING PATHS...

### Legend
- PATH_STRING: a colon-separated list of paths.

### Options
- -0 --zero — output zero-delimited matches
- -d --delimiter=DELIMITER — specify the delimiter used in output
- -1 --first — Only print the first match (with no delimiter)


## source_is_cached

Given an absolute path, return true iff the path has previously been sourced via `source_once`.


## source_once

Source the given file if it has not already sourced via source_once


## sources_sync

Re-source all cached paths in their original source order.

## summon

Imports the given tome/file (relative to the library dir).

See `docs/libs.md` for more information.

## Usage
- `summon [--force] LIB/PATH_TO_TOME    COMMAND...`
- `summon [--force] LIB/PATH_TO_FILE.sh COMMAND...`
- `summon [--force] LIB/[PATH/]*        COMMAND...`
- `summon [--force] LIB/[PATH/]**       COMMAND...`

## tome_find

Print the absolute path for a given tome.

### Usage
- `lib_find TOME`


## tome_use

Imports a tome by absolute paths (or relative to working dir).

### Usage
- `tome_use [--force] PATH_TO_TOME`

