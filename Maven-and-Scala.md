### Maven, Scala, Eclipse integration
Prerequisites:
* m2e
* Scala IDE
* m2e-scala (Maven for Scala)

If you experience compile errors when you pull Scala code from Git, run the Maven build from shell, it will download the neccessary libraries. After that clean the project in Eclipse.

To be able to add Scala source code to existing Java/Maven projects in Eclipse right click on the project, go to Configure and add Scala nature to the project.

### Class file is broken

```
[ERROR] /home/szarnyasg/git/incqueryd/hu.bme.mit.incqueryd.runtime/hu.bme.mit.incqueryd.core/src/main/java
[ERROR] /home/szarnyasg/git/incqueryd/hu.bme.mit.incqueryd.runtime/hu.bme.mit.incqueryd.core/src/main/scala
[ERROR] /home/szarnyasg/git/incqueryd/hu.bme.mit.incqueryd.runtime/hu.bme.mit.incqueryd.core/src/test/scala
[INFO] Compiling 50 source files to /home/szarnyasg/git/incqueryd/hu.bme.mit.incqueryd.runtime/hu.bme.mit.incqueryd.core/target/classes
[WARNING] warning: Class inventory.Inventory not found - continuing with a stub.
[WARNING] error: error while loading ArchUtil, class file '/home/szarnyasg/.m2/repository/hu/bme/mit/incqueryd/hu.bme.mit.incqueryd.arch.util/1.0.0-SNAPSHOT/hu.bme.mit.incqueryd.arch.util-1.0.0-SNAPSHOT.jar(hu/bme/mit/incqueryd/arch/util/ArchUtil.class)' is broken
[WARNING] (class java.lang.NullPointerException/null)
[WARNING] /home/szarnyasg/git/incqueryd/hu.bme.mit.incqueryd.runtime/hu.bme.mit.incqueryd.core/src/main/scala/hu/bme/mit/incqueryd/core/rete/actors/CoordinatorActor.scala:35: error: object ScalaChangeSet is not a member of package hu.bme.mit.incqueryd.core.rete.dataunits
[WARNING] import hu.bme.mit.incqueryd.core.rete.dataunits.ScalaChangeSet
[WARNING]        ^
[WARNING] one warning found
[WARNING] two errors found
```

It's not broken, its missing. Make sure that you add the transitive dependencies **manually** if you mix manifest-first and POM-first projects.

See also: <http://gracelessfailures.blogspot.hu/2008/07/class-file-is-broken.html>