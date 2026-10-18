# data/json.sh

Utils for transforming JSON

## jbool

compute the truthiness of the given expression on the given JSON

### Usage
- `jbool JSON FILTER`


## jq_build

### Usage
- jq_build [options]

### Options
- --start, --start-var=VARIABLE — start a new object build at variable VARIABLE


## jqj

A wrapper around jq

### Usage
- `jqj jq JSON_INPUT JQ_ARGS...`


## json2vars

json2vars - Extract values from the given JSON object into the specified versions.

Arguments of form A=B will access the value of JSON key B and assign it to A.
Arguments of form A will use A both as the JSON key name and the assigned variable name.

TODO: document nested keys i.e. A=B.C

### Usage
- json2vars [options] JSON [VAR_NAME=]JSON_KEY...

### Options
- -A, --dict=DICT — Save variables into an associative array
- -E, --export — Export the variables created
- -f, --filter=FILTER — jq to apply to the JSON before retrieving values
- -c, --check — ensure that each variable is set


## json_array_flat

Combine input into a single flat JSON array.

### Usage
- `json_array_flat json_flat_array [JQ_ELEMENT_FILTER]`


## json_audit

Currently undefined behaviour.


## json_check

throw error if FILTER is not truthy

### Usage
- `json_check jbool JSON FILTER`


## json_extract_match

For each object in a JSON array (STDIN):

- Find a substring in value of SOURCE_FIELD matching REGEX
- Set DESTINATION_FIELD to that found value

### Usage
- json_extract_match SOURCE_FIELD REGEX DESTINATION_FIELD


## json_field

return the value for the given JSON object and key.

### Usage
- `json_field JSON FIELD`
- `json_field FIELD <"$JSON"`
- `json_field FIELD <"$JSON"`


## json_keys

Iterate over given JSON values. For example:

```bash
for i in $(json_keys "$json"); do
    Elem="$(jqj "$json" ".[$i]")"
    ...
```


## json_merge

return a merge of all given objects

### Usage
- `json_merge JSON_OBJECTS...`


## json_obj

Return a JSON object containing the given arguments as key-value pairs.

### Usage
- `json_obj [KEY VALUE]...`


## json_pop

Pops an attribute/index from JSON and create a matching variable.

Check if the given JSON contains attributes matching the args passed in. If the value exists, create a variable matching the atribute key with that values. If the argument is an integer, treat the JSON as an array, and create a variable arrN (where N is the int)

Does not set or modify dynamic variables if no attribute is found, unless -f is set. outputVar is always set.

### Usage
- json_pop [options] -j json keys...

### Options
- -j, --json — Required. The input JSON structure to pop content from
- -o, --output, --output-var — The variable to contain the input JSON with the popped attributes removed.
  Defaults to .
  Must not be a local variable in the scope json_pop is called from.
- -n, --no-clobber — keep existing values
- -f, --force — Don't error if a field isn't found


## json_read

Read a single JSON element from standard input.

Given any JSON element other than an object, a only a single argument is permitted. Store the JSON element in that variable.

Given a JSON object, for each argument extract the matching field and save it to a variable.

### Usage
- json_read [VARIABLE_NAME[=KEY_NAME]]...

### Example
```bash
while json_read fieldA fieldB fieldC=another_name; do
    ...
done < <(json_stream "$Json")
```

## json_stream

Take in JSON and unwrap it into a stream-friendly format (i.e JSONL).

### Usage
- # If JSON is '-', read from standard input
- json_stream JSON [ELEMENT_FILTER]


## jtype

Print the type of the given data according to jq.

If a second argument is given, silently succeed or fail based on if the
type of the given data matches the given type.

### Usage
- `jtype DATA [EXPECTED_TYPE]`



