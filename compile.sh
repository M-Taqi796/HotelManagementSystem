#!/bin/bash

if [ -d "/usr/local/opt/openjdk/bin" ]; then
    export PATH="/usr/local/opt/openjdk/bin:$PATH"
elif [ -d "/opt/homebrew/opt/openjdk/bin" ]; then
    export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
fi

mkdir -p bin
javac -cp "lib/mysql-connector-j.jar:lib/AbsoluteLayout.jar" -d bin $(find src -name "*.java")

# Copy resources
cp src/*.jpg src/*.png bin/ 2>/dev/null || :
mkdir -p bin/image
cp src/image/* bin/image/ 2>/dev/null || :
