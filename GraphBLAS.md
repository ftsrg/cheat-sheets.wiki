# Compilation

## GCC

### Troubleshooting

* **Problem:**

   ```console
   make[3]: *** No rule to make target '/usr/lib/gcc/x86_64-linux-gnu/8/libgomp.so', needed by 'libgraphblas.so.3.0.1'. Stop.
   ```

* **Solution:** clean the directory and start over with `cmake . && make`.

## ICC

1. Download the [Intel System Studio](https://software.intel.com/en-us/c-compilers/choose-download) and get a license.

1. Configure the `silent.cfg` file to point to your license and run:

   ```bash
   sudo ./install.sh  -s silent.cfg.
   ```

1. [Specify the location of the compiler components](https://software.intel.com/en-us/cpp-compiler-developer-guide-and-reference-specifying-the-location-of-compiler-components-with-compilervars):

   ```
   . /opt/intel/system_studio_2019/bin/compilervars.sh -arch intel64
   ```

1. On my configuration, the `compilervars_arch.sh` script wasn't readable by the user, so I fixed that using:

   ```bash
   $ chmod 755 /opt/intel/system_studio_2019/compilers_and_libraries_2019/linux/pkg_bin/compilervars_arch.sh
   ```

1. Build GraphBLAS with the following command:

   ```bash
   $ make CC=icc JOBS=$(nproc)
   ```

1. Install GraphBLAS and run the `ldconfig` tool:

   ```bash
   $ sudo make install
   $ sudo ldconfig
   ```