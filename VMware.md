## Renaming a VMware virtual machine

There is an [official VMware tutorial](https://kb.vmware.com/selfservice/microsites/search.do?language=en_US&cmd=displayKC&externalId=1029513), which recommends using the `vmkfstools`, which is not installed by default. Instead of using that, simply rename files and perform some search-and-replacing. For example, to rename the `Rete-Lab-2017` image to `IVT-Lab-2017`, follow this guide:

1. Use the dry run (`-n`) switch for testing and remove it for the final run:

    ```bash
    rename -n "s/Rete-/IVT-/" *
    ```

1. Similarly, edit the `vmx` and `vmdk` files:

    ```bash
    sed -i "s/Rete-/IVT-/" Rete-Lab-2017.vmx
    sed -i "s/Rete-/IVT-/" Rete-Lab-2017.vmdk
    ```
