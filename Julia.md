### Tutorials

* [The Julia Express](http://bogumilkaminski.pl/files/julia_express.pdf)
* [A Comprehensive Tutorial to Learn Data Science with Julia from Scratch](https://www.analyticsvidhya.com/blog/2017/10/comprehensive-tutorial-learn-data-science-julia-from-scratch/)

### Linux packages

There is no official PPA/deb package, the "recommended" approach is to use the [asdf package manager](https://github.com/asdf-vm/asdf-plugins) and install with the following commands:

```console
export VERSION=1.0.3
asdf plugin-add julia
asdf install julia $VERSION
asdf global julia $VERSION
```
