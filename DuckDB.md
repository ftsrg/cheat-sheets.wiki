## Build and test the JDBC driver

1. Use the [Ninja](https://ninja-build.org/) build system and set `BUILD_JDBC=1`:

    ```bash
    GEN=ninja BUILD_JDBC=1 make
    ```

2. Run the tests:

    ```bash
    java -cp ./build/release/tools/jdbc/duckdb_jdbc.jar org.duckdb.test.TestDuckDBJDBC
    ```

## Profiling queries

```sql
pragma enable_profiling;
```

Then, simply run the query. No additional keyword is required.

See also [the documentation on runtime profiling](https://duckdb.org/docs/dev/profiling).

## Building on Windows 7

Use Visual Studio. [Building with Cygwin and GCC does not work](https://github.com/duckdb/duckdb/issues/3079) (at least not out of the box).
