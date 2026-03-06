#!/bin/bash

Help() {
  echo "This script creates a simple maven-based Java project."
  echo
  echo "Syntax: createJavaProjects.sh [-h|v|V]"
  echo "options:"
  echo "h     Print this Help."
  echo "v     Verbose mode."
  echo "V     Print software version and exit."
  echo
}

while getopts ":hvV" option; do
  case $option in
  h) # display Help
    Help
    exit
    ;;
  v) # set verbose flag
    VERBOSE=1
    ;;
  V) # display version
    echo "1.0.0"
    exit
    ;;
  \?) # Invalid option
    echo "Error: Invalid option"
    echo
    Help
    exit
    ;;
  esac
done

echo "Creating a new Java Project ..."
if [ "$VERBOSE" == "1" ]; then
  echo "Please wait a moment until the questions appear."
  echo
fi

mvn archetype:generate -q -DarchetypeGroupId=org.apache.maven.archetypes \
  -DarchetypeArtifactId=maven-archetype-quickstart \
  -DarchetypeVersion=1.5 \
  -DjavaCompilerVersion=21 \
  -DjunitVersion=5.13.4

mkdir src/main/resources
mkdir src/test/resources