#!/usr/bin/env sh
set -e

DIR="$( cd "$( dirname "$0" )" && pwd )"

chart="$1"
shift

cd $DIR/$chart

# Forward everything to helmfile
exec helmfile "$@"

cd $DIR
