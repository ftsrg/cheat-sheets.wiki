### Packages

There is no official PPA/deb package, the "recommended" approach is to use the [asdf package manager](https://github.com/asdf-vm/asdf-plugins) and install with the following commands:

```console
export VERSION=1.0.3
asdf plugin-add julia
asdf install julia $VERSION
asdf global julia $VERSION
```

### Tutorials

* [The Julia Express](http://bogumilkaminski.pl/files/julia_express.pdf)