#!/bin/bash

#==================================#
#  This file is a local installer  #
#==================================#

# Detect operating system
OS_TYPE=$(uname)

if [[ "$OS_TYPE" == "Darwin" ]]; then
    # macOS - install to Library locations
    rsync -avh --force ./NoMoreNotebooks ~/Library/Wolfram/Applications/ --delete
    rsync -avh --force ./NoMoreNotebooks ~/Library/Mathematica/Applications/ --delete
elif [[ "$OS_TYPE" == "Linux" ]]; then
    # Linux - install to hidden directories
    rsync -avh --force ./NoMoreNotebooks ~/.Wolfram/Applications/ --delete
    rsync -avh --force ./NoMoreNotebooks ~/.Mathematica/Applications/ --delete
else
    echo "Unsupported operating system: $OS_TYPE"
    exit 1
fi

exit 0
