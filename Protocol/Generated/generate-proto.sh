#!/bin/sh

BASEDIR=$(dirname $0)

PATH_TO_PROTO=$BASEDIR/../../tools.proto

cd $PATH_TO_PROTO && cargo build && cd -

cd $BASEDIR

SRCDIR=$BASEDIR/../Source

$PATH_TO_PROTO/target/debug/protoc -g swift $SRCDIR/*.json5

cd -
