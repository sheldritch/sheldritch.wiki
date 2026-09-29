# workflow/search/search.sh


## fzf_json

Use FZF to search a JSON array for a particular field match

### Usage
- # allows - or no argument to read stdin
- fzf_json [options] [JSON...]

### Options
- -k, --key=KEY — The key of the JSON field to search within
- -i, --id=ID — a json field which identifies each object in the array
- -q, --jq, --query=QUERY — A pre-processing query of the JSON



