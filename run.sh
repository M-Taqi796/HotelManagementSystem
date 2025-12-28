#!/bin/bash

if [ -d "/usr/local/opt/openjdk/bin" ]; then
    export PATH="/usr/local/opt/openjdk/bin:$PATH"
elif [ -d "/opt/homebrew/opt/openjdk/bin" ]; then
    export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
fi

java -cp "lib/mysql-connector-j.jar:lib/AbsoluteLayout.jar:bin" Start
