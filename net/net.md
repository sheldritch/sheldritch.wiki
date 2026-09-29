# net/net.sh


## curl_json

A wrapper around curl with the content type set to json.
Run `curl --help` to see all arguments and options available.


## ip_local

Print our best guess for your primary local IP address.


## ip_public

Print our best guess for your public IP address.


## port_publish

Expose PRIVATE_PORT on your local area network on port PUBLIC_PORT

### Usage
- `port_publish PRIVATE_PORT PUBLIC_PORT`

### Options
- -v --verbose -- output debug information.


## port_wait

Wait for a port to become available.

### Usage
- `port_wait [HOST] PORT`

### Legend
- HOST defaults to localhost.

### Options
- -t --timeout -- A set amount of time to wait before failing

