# data/types.sh


## :+

If $1 is non-empty, echo $2, otherwise echo $3


## ?:

Evaluate $1. If true, echo $2, otherwise echo $3


## alias_funcs

For all defined functions matching the given regex pattern, create an alias
replacing the pattern with the given match.

### Usage
- `alias_funcs FUNCTION_MATCH REPLACEMENT`


## alias_print

Print the contents of the given alias. Useful for nesting aliases.

### Usage
- `alias_print ALIAS_NAME`


## anyTrue

iff any argument is the string "true", return successfully


## array_for

### Usage
- array_for [options] ARRAY_NAME ACTION...

### Options
- --stdin — action takes element via standard input instead of an argument


## array_map

### Usage
- array_map [options] ARRAY_NAME FILTER...

### Options
- --stdin — filter takes element via standard input instead of an argument


## array_sort

Sort positional arguments. First argument is a function name that takes two arguments and compares them.

Return value is written to REPLY_ARRAY.


## contains

Return true iff the first argument is equal to any of the remaining arguments


## contains_glob

Return true iff the first argument matches any of the remaining arguments as a glob.


## disable_previous_aliases

Temporarily unset aliases, so they don't interfere with a sourced script.
You must run enable_previous_aliases once required work is complete.


## enable_previous_aliases

Must be run at the end of a script that disabled previous aliases


## eq

Return true if all arguments are equal.


## filter_if

Pipe stdin through EVAL_IF_TRUE or EVAL_IF_FALSE, depending on the truthe value of EVAL_EXPRESSION.

### Usage
- `filter_if EVAL_EXPRESSION [EVAL_IF_TRUE] [EVAL_IF_FALSE]`


## for_permutations

Run the given function once for every permutation of the given array.

### Usage
- for_permutations [options] FUNCTION ARRAY...

### Options
- --fail-early — Fail as soon as FUNCTION returns a failure.


## func_source_file

Print the source file that most recently defined FUNCTION.

### Usage
- func_source_file FUNCTION


## funcname

Print the name of the currently executing function.
Use the -p N flag, where N is the Nth parent function up the call chain.


## funcs

Print all declared functions.

### Usage
- `funcs`


## funcs_in_file

List function names that appear in FILE, or from standard input when FILE is -.

### Usage
- funcs_in_file FILE


## ifdef

If $1 is non-empty, echo $2, otherwise echo $3


## iif

Evaluate $1. If true, echo $2, otherwise echo $3


## isNull

Return true iff every given argument is the string 'null'. Fails if no arguments are given.


## isTrue

Return true iff every given argument is the string 'true'. Fails if no arguments are given.

Prints a loud error and returns 9 if values other than 'true', 'false, or '' are given.


## is_function

print true iff the given function is a defined function


## is_type

returns true iff every argument in VALUES is of type TYPE.

### Usage
- `is_type TYPE VALUES...`

### Options
- --or-null — Allow arguments to be an empty string ('') and still return true.

## item

Perform a check or operation of a single value against a given list.

### Usage
- `item ITEM [not] OPERATOR ELEMENTS...`
- `item ITEM in ELEMENTS...`
- `item ITEM glob_in ELEMENTS...`

## join_by

Join ELEMENTS into a string, with each element seperated by DELIMITER.

### Usage
- `join_by DELIMITER ELEMENTS...`


## key

Returns the key for a given key value pair

### Usage
- `key [-d DELIMITER] KEY_VALUE_PAIR`


## range_intersects

given two ranges (A and B), return true if and only if
some integer x appears in both ranges.

### Usage
- `range_intersects MIN_A MAX_A MIN_B MAX_B`


## safe_set

Given a variable and a value, assign VALUE to VARIABLE_NAME, but only after checking that the following hold true:
- the variable has previously been scoped using local, declare, typeset, etc.
- the variable does not currently have another value
- VARIABLE_NAME is not in the given list of reserved variabled names.

This function is intended to help construct shell APIs where a variable is
passed in and set by another variable. It's kind of a goofy concept, and
it's not a secure way to ensure variable scope is enforced. I'd probably
avoid using it and just stick to using REPLY like we do throughout this
project.

### Usage
- `safe_set VARIABLE_NAME VALUE [RESERVED_VARIABLE_NAMES...]`


## ternary

Evaluate $1. If true, echo $2, otherwise echo $3


## value

### Usage
- `value [-d DELIMITER] KEY_VALUE_PAIR`


## yesNoToBool

Convert a string yes/no-like string to either "true", "false" or "null".


