# Compile error

Problem:

```console
make[3]: *** No rule to make target '/usr/lib/gcc/x86_64-linux-gnu/8/libgomp.so', needed by 'libgraphblas.so.3.0.1'.  Stop.
```

Solution: clean the directory and start over with `cmake . && make`.