# util/test.sh


## expect_array_eq

Given an array variable name, compare its elements with ELEMENTS

### Usage
- `expect_array_eq ARRAY ELEMENTS...`


## expect_error

Check if COMMAND fails and outputs text matching the given regex pattern.

If COMMAND succeeds, print an error and exit with status code 2.
If COMMAND's output does not match PATTERN succeeds, print an error and exit with status code 3.
Otherwise return status code 0.

### Usage
- `expect_error PATTERN COMMAND...`


## expect_fail

Succeed if COMMAND fails, otherwise exit with status code 2.

### Usage
- expect_fail COMMAND...


## expect_return

Run COMMAND and ensure its exit code matches the given value.
Otherwise, print an error and fail with status code 2.

### Usage
- `expect_return EXIT_CODE COMMAND...`

## test_init

Set up the test running environment.
