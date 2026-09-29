# workflow/tools.sh

TODO: this file is broken. Use at your own risk.


## be_summoned_by

be_summoned_by - The opposite of the summon command. You are compelled to the location of a library (be it a file or directory).
(change working directory (via "cd") to the location of the given library.)

### Usage
- be_summoned_by LIBRARY_PATH


## bsb

alias for be_summoned_by

## tome_list

List the tomes under a path or something. I'm going to be honest, this function probably doesn't do what you want.


## transmute

transmute - mutate the essential being of a sheldritch library
(Find a file in one of your library directories and open it in your editor)

Also works with a unique file name, e.g. "transmute ldap.sh"

### Usage
- transmute [options] PATHS...

### Options
- -f, --function=FUNCTION — The name of the function to open
- -w, --workspace=WORKSPACE — Select a directory to run the editor from. Defaults to a library's root dir



