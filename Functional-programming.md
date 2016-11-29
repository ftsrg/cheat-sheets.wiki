### Functional programming constructs in popular languages

|   | Haskell | Java | Scala | Groovy | Python | R | 
|---|---------|------|-------|--------|--------|---|
| map | [`map`](http://hackage.haskell.org/package/base-4.9.0.0/docs/Prelude.html#v:map) |  |  | [`collect`](http://docs.groovy-lang.org/latest/html/groovy-jdk/java/util/Collection.html#collect()) |  | 
| flatMap | ? | [`flatMap`](https://docs.oracle.com/javase/8/docs/api/java/util/stream/Stream.html#flatMap-java.util.function.Function-)  |  |  |  | 
| filter | [`filter`](http://hackage.haskell.org/package/base-4.9.0.0/docs/Prelude.html#v:filter) | [`filter`](https://docs.oracle.com/javase/8/docs/api/java/util/stream/Stream.html#filter-java.util.function.Predicate-) | | [`findAll`](http://docs.groovy-lang.org/latest/html/groovy-jdk/java/util/Collection.html#findAll()) | |
| reduce | [`fold`](http://hackage.haskell.org/package/base-4.9.0.0/docs/Data-Foldable.html#v:fold) | [`reduce`](https://docs.oracle.com/javase/8/docs/api/java/util/stream/Stream.html#reduce-java.util.function.BinaryOperator-) | | [`inject`](http://docs.groovy-lang.org/latest/html/groovy-jdk/java/util/Collection.html#inject(groovy.lang.Closure)) | | |
| zip | [`zip`](http://hackage.haskell.org/package/base-4.9.0.0/docs/Prelude.html#v:zip) | | | [`transpose`](http://docs.groovy-lang.org/latest/html/api/groovy/util/GroovyCollections.html#transpose(java.util.List)) | | [`transpose`](https://github.com/hadley/purrr/) |
| unzip | [`unzip`](http://hackage.haskell.org/package/base-4.9.0.0/docs/Prelude.html#v:unzip) | | | | |