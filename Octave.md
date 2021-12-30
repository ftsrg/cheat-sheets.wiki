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
