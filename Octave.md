## `mkoctfile` is missing

* **Problem:**

    ```matlab
    > mkoctfile 
    error: mkoctfile: unable to find the mkoctfile command, Octave installation is incomplete
    ```

* **Solution:** install the Octave developer package:

    ```bash
    sudo dnf install -y octave-devel
    ```

## Compiling Octave 7/8

Follow the instructions of the [official build guide](https://wiki.octave.org/Building).

On Fedora, the following dependencies are required:

```bash
sudo dnf install -y gperf librsvg2-tools icoutils
```
