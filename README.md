# polars-parquet-format

This crate contains an implementation of Thrift and generated Rust code
associated to Parquet's thrift definition.

- the read API is panic free
- the read API has a bound on the maximum number of possible bytes read, to avoid OOM.

`src/thrift` is a trimmed copy of the Rust runtime of [Apache Thrift](https://github.com/apache/thrift)
(Apache-2.0, see `LICENSE-APACHE`) with a varint implementation derived from
`integer-encoding` (MIT, see `LICENSE-MIT`).

## Regenerating `src/parquet_format.rs`

The code is generated from `parquet.thrift`
([apache/parquet-format](https://github.com/apache/parquet-format) at rev `4f208158dba80ff4bff4afaa4441d7270103dff6`)
by Apache Thrift's compiler with the `rs:vendored` option, which targets the runtime in `src/thrift`.
That option lives on the `tpf` branch of <https://github.com/Aidavdw/thrift>, at commit `0515112249b3f884c98d21dfa2b20ffec4e4b8f8`.

Build the compiler (needs CMake, a C++ compiler, bison and flex):

```bash
git clone -b tpf https://github.com/Aidavdw/thrift
cmake -S thrift/compiler/cpp -B thrift-build -DCMAKE_BUILD_TYPE=Release
cmake --build thrift-build
```

Then regenerate:

```bash
THRIFT=thrift-build/bin/thrift ./generate.sh
```
