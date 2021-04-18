### Resources

#### Books and courses
* [Functional Programming Principles in Scala (Coursera)](https://www.coursera.org/course/progfun)
* [Scala by Example](http://www.scala-lang.org/docu/files/ScalaByExample.pdf)

#### Tutorials
* [Scala for Java Refugees](http://www.codecommit.com/blog/scala/roundup-scala-for-java-refugees)
* [Scala School!](https://twitter.github.io/scala_school/)

#### Performance
* [Benchmarking Scala Collections](http://www.lihaoyi.com/post/BenchmarkingScalaCollections.html)

#### Exercises
* [S-99: Ninety-Nine Scala Problems](http://aperiodic.net/phil/scala/s-99/)

#### Blog posts
* [Transitioning to Scala](https://blog.redelastic.com/transitioning-to-scala-d1818f25b2b7)

### Using Scala collections from Java

```java
// for Scala 2.10
scala.collection.immutable.Stack$.MODULE$.empty();
// for Scala 2.11 
scala.collection.immutable.Stack.empty();
```

### Troubleshooting

#### SBT Eclipse
* With `sbt eclipse`, Eclipse displays `The type scala.Serializable cannot be resolved. It is indirectly referenced from required .class files`.
* Solution: install the [Scala IDE](http://scala-ide.org/) either as a plug-in or as a separate IDE.

#### SBT error
* Problem: `sbt.librarymanagement.ResolveException: unresolved dependency: io.get-coursier#sbt-coursier;2.0.0-RC6-26: not found`
* A (rather brute force) solution: `rm -rf ~/.sbt`
