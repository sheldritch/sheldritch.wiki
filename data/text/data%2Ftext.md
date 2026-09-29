# data/text/text.sh


## ansi2txt

No documentation available. If you need support, please create an issue.


## case_big_snake

No documentation available. If you need support, please create an issue.


## case_camel

No documentation available. If you need support, please create an issue.


## case_kebab

No documentation available. If you need support, please create an issue.


## case_pascal

No documentation available. If you need support, please create an issue.


## case_sep

No documentation available. If you need support, please create an issue.


## case_snake

No documentation available. If you need support, please create an issue.


## deindent

prints lines from stdin, deindented from the given first line

## glob

Matches wildcards against the paths supplied by STDIN. * matches 1 level, and ** matches any number of levels.
Will print paths in the order of input, and will not print a line twice if two globs match.

For paths containing newlines, use 'glob_args', which creates a REPLY array.
For many globs, this func is much faster though.

### Usage
- glob [options] GLOBS...

### Options
- -i, --insensitive, --case-insensitive, --no-case — allow globs to match case-insensitively


## glob_array

glob_array - Uses the first argument as a wildcard to test against all other arguments. * matches 1 level, and ** matches any number of levels.
The result is returned in the REPLY variable. Will print paths in the order of input. Duplicate arguments will result in duplicfate matches.

### Usage
- glob_array GLOB PATHS...


## lines

Print the number of lines in the given input. Any text past the final newline counts as a line, unlike raw `wc -l`

### Usage
- `lines [LINES...]`


## lines_eq

Exits with a success if and only if EXPECTED_COUNT matches the number of lines, according to `lines`

### Usage
- `lines_eq EXPECTED_COUNT [LINES...]`


## lines_gt

Exits with a success if and only if the number of given lines is greater than MINIMUM

### Usage
- `lines_gt MINIMUM [LINES...]`


## lines_lt

Exits with a success if and only if the number of given lines is less than MAXIMUM

### Usage
- `lines_lt MINIMUM [LINES...]`


## lines_multi

Exits with a success if and only if the number of given lines is greater than 1

### Usage
- `lines_multi [LINES...]`


## lines_none

Exits with a success if and only if one line is provided.

### Usage
- `lines_none [LINES...]`


## lines_one

Exits with a success if and only if one line is provided.

### Usage
- `lines_one [LINES...]`


## replace

A regex find and replace, optimised for short strings in the pure shell.

### Usage
- `replace STRING [PATTERN REPLACEMENT]...`


## s

Alias of <#replace>


## tgrep
Grep, but it always keeps the first line of content.

## url_decode

Decode a URL-encoded string.


## url_encode

URL-encode a string


