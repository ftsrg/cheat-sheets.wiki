There is no official PPA/deb package, the "recommended" approach is to use the [asdf package manager](https://github.com/asdf-vm/asdf-plugins):

```console
asdf plugin-add julia
asdf install julia 1.0.1
asdf global julia 1.0.1
```