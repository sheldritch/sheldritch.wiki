# util/ui.sh


## confirm

confirm - prompt user for yes/no and return the response as an exit code.

If input is a pipe, will print input to user before asking.
If output is also a pipe, will pass on input iff confirm is true.

### Usage
- confirm [options]

### Options
- -q, --question, --query, --inquiry, --quiz, -p, --prompt=QUESTION — the question to print to the user to get a yes/no response for
- -d, --default=DEFAULT — yes or no. the default value to return.
- -e, --echo, -v, --verbose — print true/false based on response


## diff_confirm

A wrapper around around `diff`, which asks the user to confirm the changes marked in the diff.



