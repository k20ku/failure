#!/bin/bash

set -e

echo "enableing go fail..."
gofail enable ./monkey

# necessarily disable gofail
# https://man7.org/linux/man-pages/man1/trap.1p.html
trap 'gofail disable ./monkey; echo "gofail disabled."' EXIT

# don't use build cache with -a option
go build -a -o ./bin/monkey

GOFAIL_FAILPOINTS='FallFromTree=return("falls from the tree!")' ./bin/monkey

gofail disable
