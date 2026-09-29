# data/random.sh

Random generation utilities

## random_base64

### Usage
- random_base64 [options]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of hexadecimal characters to generate
- --url — if true, use the base64url, where + and / are replaced with - and _


## random_char

### Usage
- random_char [options] [ALLOWED_CHARACTERS]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of characters to generate
- --safe — Use a safe subset of the allowed characters (based on URL escaping currently)


## random_digit

### Usage
- random_digit [options]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of words to generate


## random_hex

### Usage
- random_hex [options]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of hexadecimal characters to generate


## random_insert_char

### Usage
- random_insert_char insert_rand_char CHARACTER [STRING]
- random_insert_char insert_rand_char symbol [STRING]
- random_insert_char insert_rand_char digit [STRING]


## random_port

random_port - print a random port

### Usage
- random_port


## random_symbol

### Usage
- random_symbol [options]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of words to generate


## random_word

### Usage
- random_word [options]

### Options
- -c, --count=COUNT — integer, defaults to 1. the number of words to generate



