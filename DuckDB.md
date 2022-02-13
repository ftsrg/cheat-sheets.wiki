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

Install Cygwin. Using its installer, install the following packages: `gcc-g++`, `cmake`, `gcc` (some extra packages may be required).

Then, run:

```bash
mkdir build
cd build
cmake ..
make -j6
```
