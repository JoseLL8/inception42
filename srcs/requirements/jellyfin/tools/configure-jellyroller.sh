#!/usr/bin/expect -f

set timeout 2

spawn /bin/jellyroller reconfigure

expect "Please enter your Jellyfin URL:"
send "http://localhost:8096\r"

expect "Please enter your Jellyfin username:"
send "$env(JELLYFIN_ROOT_USER)\r"

expect "Please enter your Jellyfin password:"
send "$env(JELLYFIN_NEW_PASS)\r"

expect eof

#exit with script status
catch wait result
exit [lindex $result 3]