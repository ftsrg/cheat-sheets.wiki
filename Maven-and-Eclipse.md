### Building Eclipse projects with Maven

While building simple Java projects is quite straightforward, building Eclipse projects is a complicated task. There is a number of factors you should consider while designing your build process. This page is intended to discuss the basic concepts and provide some tips for choosing the solution fits your project the best.

#### Tycho

"[Tycho](https://www.eclipse.org/tycho/) is a set of Maven plugins and extensions for building Eclipse plugins and OSGi bundles with Maven."

#### m2e

The [m2e](https://www.eclipse.org/m2e/) project is part of the **Eclipse IDE for Java Developers** and the **Eclipse for RCP and RAP Developers** packages, however, it has to be installed to the **Eclipse Modeling Tools** package.

Using m2e is a double-edged sword as it may introduce some problems:
* Compiled JAR files are cached in the local Maven repository (the `.m2` directory in the home folder).
  * Suppose you have two projects: project X, a plug-in project with a dependency on project Y, an EMF-IncQuery project. If you edit the patterns (`eiq` files) in project Y, the Java source files are regenerated (in the `src-gen` directory) but project X still uses the JAR file in the local Maven repository. You have to issue the `install` Maven command to regenerate the JAR files in the local repository.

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