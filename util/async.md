# util/async.sh


## async_batch

async_batch - run a command asyncronously for each given element, ensuring that only a certain number
of commands are running at any given time

### Usage
- async_batch [options] COMMAND ELEMENTS...
- async_batch [options] --file=COMMAND_FILE ELEMENTS...
- async_batch [options] --for=VAR COMMAND_CONTAINING_$VAR ELEMENTS...

### Options
- -n, -t, --threads=THREADS — The max number of commands to run in parallel
- -s, --stagger=SECONDS — Decimal. During the initial run, wait the given
  number of seconds in between each execution.
- -v, --for, --variable=VARIABLE — The variable name to assign to the given element
- -i, --index=INDEX_VARIABLE — The variable name to assign the index of the given execution.

Note that this only indexes the parameters of this command, not every
item in the queue.
- -f, --file=COMMAND_FILE — read commands to run out of the given file
- -e, --exit — Exit as soon as possible after any command execution fails
- -q, --queue, --semaphore=QUEUE_ID — Use an existing semaphore queue, specified by its ID.
- -v, --verbose — produce verbose output


## async_cat

async_cat - Safely concatenate the output of asyncronous tasks

### Usage
- async_cat [options] COMMAND ELEMENTS...
- async_cat [options] --file=COMMAND_FILE ELEMENTS...
- async_cat [options] --for=VAR COMMAND_CONTAINING_$VAR ELEMENTS...

### Options
- -n, -t, --threads=THREADS — The max number of commands to run in parallel
- -s, --stagger=SECONDS — Decimal. During the initial run, wait the given
  number of seconds in between each execution.
- -v, --for, --variable=VARIABLE — The variable name to assign to the given element
- -i, --index=INDEX_VARIABLE — The variable name to assign the index of the given execution.

Note that this only indexes the parameters of this command, not every
item in the queue.
- -f, --file=COMMAND_FILE — read commands to run out of the given file
- -e, --exit — Exit as soon as possible after any command execution fails
- -q, --queue, --semaphore=QUEUE_ID — Use an existing semaphore queue, specified by its ID.
- -v, --verbose — produce verbose output
- -o, --preserve-order, --ordered — produce output in order of job dispatch
- --json — output is a stream of json objects (one per line)


## async_close

Close the given semaphore

### Usage
- `async_close SEMAPHORE_ID`


## async_done

Release a semaphore lock.

### Usage
- `async_done SEMAPHORE_ID`


## async_sem

Initialise a semaphore with a given number of tokens in its queue.

### Usage
- `async_sem QUEUE_SIZE`
Returns: the semaphore ID (also in REPLY variable)
Returns: the semaphore ID (also in REPLY variable)


## async_wait

Wait for the given semaphore to be freed.

### Usage
- `async_wait SEMAPHORE_ID`


## flock

This is Sheldritch's poor fellow's flock implementation.
You really should install a real one instead.

### Usage
- `flock FILE COMMAND`
- `flock FILE -c 'COMMAND'`



