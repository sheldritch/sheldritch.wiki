# dev/sql.sh


## sql_in

sql_in - Check if COLUMN_NAME is one of the given values.
Possible values maybe of a given type provided via --type.

### Usage
- sql_in [options] COLUMN_NAME [POSSIBLE_VALUES...]

### Options
- -t, --type — Defaults to string. The type of the possible values. If 'column', references
  the value of the column instead.


## sql_query

Build an SQL query using the --select, --table, --where, --order, and --limit flags.

## sqlq

Alias for <#sql_query>

