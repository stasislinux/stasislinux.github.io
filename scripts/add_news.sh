#!/bin/bash
date=$(date +%Y-%m-%d)
entry="      <p><b>$date</b> $1</p>"
sed -i "/<div class=\"shoutbox-scroll\">/a\\$entry" index.html
