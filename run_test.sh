#!/bin/bash

# Function to find java command
find_java() {
    if [ -n "$JAVA_HOME" ] && [ -x "$JAVA_HOME/bin/java" ]; then
        echo "$JAVA_HOME"
        return
    fi
    
    # Try finding via /usr/libexec/java_home (standard macOS)
    if [ -x "/usr/libexec/java_home" ]; then
        JH=$(/usr/libexec/java_home 2>/dev/null)
        if [ -n "$JH" ]; then
            echo "$JH"
            return
        fi
    fi

    # Try common Homebrew paths
    POSSIBLE_PATHS=(
        "/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
        "/usr/local/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
        "/Library/Java/JavaVirtualMachines/openjdk.jdk/Contents/Home"
    )

    for p in "${POSSIBLE_PATHS[@]}"; do
        if [ -d "$p" ]; then
            echo "$p"
            return
        fi
    done
}

export JAVA_HOME=$(find_java)

if [ -z "$JAVA_HOME" ]; then
    echo "ERROR: Could not find JAVA_HOME. Please install Java."
    exit 1
fi

echo "DEBUG: Using JAVA_HOME=$JAVA_HOME"
JAVAC_CMD="$JAVA_HOME/bin/javac"
JAVA_CMD="$JAVA_HOME/bin/java"

echo "Compiling TestRunner..."
"$JAVAC_CMD" -cp "lib/*:src" src/project/TestRunner.java

if [ $? -eq 0 ]; then
    echo "Running TestRunner..."
    "$JAVA_CMD" -cp "lib/*:src" project.TestRunner
else
    echo "Compilation Failed!"
fi
