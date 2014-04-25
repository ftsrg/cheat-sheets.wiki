### Building Eclipse projects with Maven

While building simple Java projects is quite straightforward, building Eclipse projects is a complicated task. There is a number of factors you should consider while designing your build process.

#### Tycho

"[Tycho](https://www.eclipse.org/tycho/) is a set of Maven plugins and extensions for building Eclipse plugins and OSGi bundles with Maven."

#### m2e

[m2e](https://www.eclipse.org/m2e/) is part of the **Eclipse IDE for Java Developers** and the **Eclipse for RCP and RAP Developers** packages, however, it has to be installed to the **Eclipse Modeling Tools** package.

#### Building RCP applications

Tycho is capable of creating Eclipse binaries for different platforms according to the product file definition.

Examples:
* https://inf.mit.bme.hu/edu/courses/eat/materials (coming by mid-May)

#### Typical error messages
```
[ERROR] Cannot resolve project dependencies:
[ERROR]   Software being installed: [...]
[ERROR]   Missing requirement: [...] requires 'bundle [...]' but it could not be found
[ERROR] 
[ERROR] Internal error: java.lang.RuntimeException: "No solution found because the problem is unsatisfiable.": ["Unable to satisfy dependency from [...] to bundle [...].", "No solution found because the problem is unsatisfiable."] -> [Help 1]
org.apache.maven.InternalErrorException: Internal error: java.lang.RuntimeException: "No solution found because the problem is unsatisfiable.": ["Unable to satisfy dependency from [...] to bundle [...].", "No solution found because the problem is unsatisfiable."]
        at org.apache.maven.DefaultMaven.execute(DefaultMaven.java:168)
```

"Tycho doesn't look in Maven repositories for resolving its dependencies (because Maven repositories don't have enough metadata to resolve the dependencies specified in an OSGi manifest). Instead, Tycho needs p2 repositories for artifacts that shall come from remote." (http://stackoverflow.com/questions/16236113/tycho-dependencies-to-other-plugins-of-the-project-cannot-be-resolved-when-buil)

You should add the appropriate p2 repositories to the `<repositories>` element.