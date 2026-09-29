# util/dirstack.sh


## dirstack_get

get a directory at the given index in the directory stack
Indexed from 0.

### Usage

dirstack_get INDEX [COUNT]

# get all directories from INDEX
dirstack_get INDEX -1


## dirstack_replace

replace a given index in the directory stack with DIR


## dirstack_swap

replace a given index in the directory stack with DIR,
and change directory to the value in that index previously



