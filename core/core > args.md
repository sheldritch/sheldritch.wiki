# core/args.sh


## arg_bool

Outputs an argument flag for the given variable name, if and only if that variable is set to `true`

### Usage
- `arg_bool VARIABLE_NAME`


## args_gen

DEPRECATED


## args_gen_tail

DEPRECATED


## args_jinx

Create a jinx for the given global variable

### Usage
- `args_jinx alias_funcs JINX_NAME GLOBAL_VARIABLE_NAME`


## args_or_stdin

Output arguments, or if none are provided, the contents of stdin.

## args_quoted

No documentation available. If you need support, please create an issue.


## print_doc

No documentation available. If you need support, please create an issue.


## print_options

No documentation available. If you need support, please create an issue.


## print_usage

No documentation available. If you need support, please create an issue.


## usage_has

For each given TOKEN, check if the selected usage string has that token.
Useful for performing behaviour based on the selected usage string.

### Usage:
- `usage_has TOKENS`


## usage_has_glob

Same as <#usage_has>, but TOKENS may contain globs.

### Usage:
- `usage_has_glob TOKENS`
