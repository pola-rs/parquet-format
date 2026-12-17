#!/bin/sh
# Regenerate src/parquet_format.rs from parquet.thrift.
# Needs the TPF compiler (see README.md); set THRIFT if it is not `thrift` on PATH.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
"${THRIFT:-thrift}" -out "$out" --gen rs:vendored parquet.thrift
mv "$out/parquet.rs" src/parquet_format.rs
