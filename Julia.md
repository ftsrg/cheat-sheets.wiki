### Books

* [Think Julia: How to Think Like a Computer Scientist](https://github.com/BenLauwens/ThinkJulia.jl)
* [Julia 1.0 Programming Cookbook](https://github.com/PacktPublishing/Julia-1.0-Programming-Cookbook)

### Tutorials

* [Cheat sheet](https://github.com/JuliaDocs/Julia-Cheat-Sheet)
* [The Julia Express](http://bogumilkaminski.pl/files/julia_express.pdf)
* [A Comprehensive Tutorial to Learn Data Science with Julia from Scratch](https://www.analyticsvidhya.com/blog/2017/10/comprehensive-tutorial-learn-data-science-julia-from-scratch/)

### Linux packages

There is no official PPA/deb package, the "recommended" approach is to use the [asdf package manager](https://github.com/asdf-vm/asdf-plugins) and install with the following commands:

```console
export VERSION=1.1.1
asdf plugin-add julia
asdf install julia $VERSION
asdf global julia $VERSION
```

It's easiest to keep track of the releases [on GitHub](https://github.com/JuliaLang/julia/releases).

### Some popular packages

```
Convex.jl.
CuArrays.jl
CUDAnative.jl
Cxx.jl
DataFrames.jl
DifferentialEquations.jl
Distributions.jl
Documenter.jl
FFTW.jl
Flux.jl
ForwardDiff.jl
Gadfly.jl
GLM.jl
IJulia.jl
Images.jl
JavaCall.jl
JuliaDB.jl
JuMP.jl
Knet.jl
LightGraphs.jl
Makie.jl
MKL.jl
OnlineStats.jl
Optim.jl
PackageCompiler.jl
Pardiso.jl
Plots.jl
PyCall.jl
RCall.jl
Revise.jl
StatsPlots.jl
StatsFuns.jl
TensorFlow.jl
TensorOperations.jl
Turing.jl
UnicodePlots.jl
Zygote.jl
```

### Snippets

Print arrays and vectors vertically from code (similar to how the REPL does it):

```julia
julia> A = [1, 2, 3]
3-element Array{Int64,1}:
 1
 2
 3

julia> print(A)
[1, 2, 3]
julia> display(A)
3-element Array{Int64,1}:
 1
 2
 3
```