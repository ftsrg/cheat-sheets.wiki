### Using Java 1.7

If you use Maven with its default settings, chances are that you will get an error message like these:

* `[...] not supported in -source 1.3`
* `[...] not supported in -source 1.5`

To use Java 1.7, add the following element to the `pom.xml` file:
```xml
<properties>
	<maven.compiler.source>1.7</maven.compiler.source>
	<maven.compiler.target>1.7</maven.compiler.target>
</properties>
```

In you develop in Eclipse and use the m2e plug-in, you can update the project's `.classpath` file by right clicking the project and choosing **Maven** | **Update Project...**.

### Specify the main class

Add the following:
```xml
<build>
	<plugins>
		<plugin>
			<groupId>org.apache.maven.plugins</groupId>
			<artifactId>maven-jar-plugin</artifactId>
			<version>2.4</version>
			<configuration>
				<archive>
					<manifest>
						<addClasspath>true</addClasspath>
						<classpathPrefix>lib/</classpathPrefix>
						<mainClass>fully.qualified.name.of.main.class</mainClass>
						<useUniqueVersions>false</useUniqueVersions>
					</manifest>
				</archive>
			</configuration>
		</plugin>
	</plugins>
</build>
```

The following part adds the `lib` directory to the classpath:

```xml
<addClasspath>true</addClasspath>
<classpathPrefix>lib/</classpathPrefix>
```

If you intend to use dependencies (and you do, that's the main advantage of Maven), you have to copy them to the `lib` directory. To do so, add the following to the `<plugins>` element:

```xml
<plugin>
	<groupId>org.apache.maven.plugins</groupId>
	<artifactId>maven-dependency-plugin</artifactId>
	<executions>
		<execution>
			<id>copy-dependencies</id>
			<phase>package</phase>
			<goals>
				<goal>copy-dependencies</goal>
			</goals>
			<configuration>
				<outputDirectory>${project.build.directory}/lib</outputDirectory>
				<overWriteReleases>false</overWriteReleases>
				<overWriteSnapshots>false</overWriteSnapshots>
				<overWriteIfNewer>true</overWriteIfNewer>
			</configuration>
		</execution>
	</executions>
</plugin>
```

### Building Xtend code

First, you should start by creating an Xtend archetype: <https://www.eclipse.org/xtend/download.html#MavenSupport>

If the Tycho compiler fails with the following error after the xtend maven builder completes successfully:

```
[ERROR] Failed to execute goal org.eclipse.tycho:tycho-compiler-plugin:0.18.1:compile (default-compile) on project X: Compilation failure: Compilation failure:
[ERROR] MyClass.java:[X,0]
[ERROR] MyXtendClass _var = new MyXtendClass();
[ERROR] ^^^^^^^^^^^^
[ERROR] MyXtendClass cannot be resolved to a type
```

Check the following:
* The character encoding is correct (`UTF-8`), and opening the generated Java code in `xtend-gen` seems okay.
* The `xtend-gen/` directory  is added to the list of source folders in `build.properties`.
 * This is normally a warning, but sometimes Eclipse does not display it correctly.
 * Tycho looks for sources based on this configuration. Hence, as a general rule of thumb, warnings in the `build.properties` file should be treated as an error.

### Unexpected end of ZLIB input stream or error in opening zip file

```text
[ERROR] Internal error: org.eclipse.tycho.core.osgitools.OsgiManifestParserException: 
Exception parsing OSGi MANIFEST /home/szarnyasg/.m2/repository/p2/osgi/bundle/org.eclipse.core.resources/3.8.1.v20121114-124432/org.eclipse.core.resources-3.8.1.v20121114-124432.jar: 
error in opening zip file -> [Help 1]
org.apache.maven.InternalErrorException: Internal error: org.eclipse.tycho.core.osgitools.OsgiManifestParserException: Exception parsing OSGi MANIFEST /home/szarnyasg/.m2/repository/p2/osgi/bundle/org.eclipse.core.resources/3.8.1.v20121114-124432/org.eclipse.core.resources-3.8.1.v20121114-124432.jar: error in opening zip file
	at org.apache.maven.DefaultMaven.execute(DefaultMaven.java:168)
        [...]
	at org.codehaus.plexus.classworlds.launcher.Launcher.main(Launcher.java:352)
Caused by: org.eclipse.tycho.core.osgitools.OsgiManifestParserException: Exception parsing OSGi MANIFEST /home/szarnyasg/.m2/repository/p2/osgi/bundle/org.eclipse.core.resources/3.8.1.v20121114-124432/org.eclipse.core.resources-3.8.1.v20121114-124432.jar: error in opening zip file
	at org.eclipse.tycho.core.osgitools.DefaultBundleReader.doLoadManifest(DefaultBundleReader.java:74)
        [...]
	at org.apache.maven.DefaultMaven.execute(DefaultMaven.java:156)
	... 11 more
Caused by: java.util.zip.ZipException: error in opening zip file
	at java.util.zip.ZipFile.open(Native Method)
        [...]
	at org.eclipse.tycho.core.osgitools.DefaultBundleReader.doLoadManifest(DefaultBundleReader.java:67)
	... 21 more
```

```text
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-shade-plugin:2.0:shade (make-shade) on project [...]: 
Error creating shaded jar: Unexpected end of ZLIB input stream -> [Help 1]
[...]
Caused by: java.io.EOFException: Unexpected end of ZLIB input stream
    at java.util.zip.ZipFile$ZipFileInflaterInputStream.fill(ZipFile.java:411)
    at java.util.zip.InflaterInputStream.read(InflaterInputStream.java:158)
    at java.io.FilterInputStream.read(FilterInputStream.java:107)
    at org.codehaus.plexus.util.IOUtil.copy(IOUtil.java:188)
    at org.codehaus.plexus.util.IOUtil.copy(IOUtil.java:174)
    at org.apache.maven.plugins.shade.DefaultShader.addRemappedClass(DefaultShader.java:259)
    at org.apache.maven.plugins.shade.DefaultShader.shade(DefaultShader.java:151)
    at org.apache.maven.plugins.shade.mojo.ShadeMojo.execute(ShadeMojo.java:484)
    ... 21 more
```

Possible cause: some files were downloaded with errors. Deleting the affected files or the whole local repository (the `~/.m2` directory) solves the problem.

### Generating Eclipse plug-ins
The `org.apache.maven.plugins:maven-source-plugin` does not work the `org.eclipse.tycho:tycho-maven-plugin`: it results in `No sources in project. Archive not created.` and `No product definitions found. Nothing to do.` erros. Instead of the `maven-source-plugin`, use the following configuration:

```xml
<plugin>
	<groupId>org.eclipse.tycho</groupId>
	<artifactId>tycho-maven-plugin</artifactId>
	<version>${tycho.version}</version>
	<extensions>true</extensions>
</plugin>
<plugin>
	<groupId>org.eclipse.tycho</groupId>
	<artifactId>tycho-source-plugin</artifactId>
	<version>${tycho.version}</version>
	<executions>
		<execution>
			<id>plugin-source</id>
			<goals>
				<goal>plugin-source</goal>
			</goals>
		</execution>
	</executions>
</plugin>
```


### The build runs but the program throws a NoClassDefFoundError

Source: <http://stackoverflow.com/questions/13090487/how-do-i-correctly-use-snapshots-dependencies-with-ears-and-ejbs>

You may get a `NoClassDefFoundError` caused by a `ClassDefNotFoundError` for classes in Maven artifact with a `SNAPSHOT` version. First, check the `MANIFEST.MF` file in the generated JAR file. In this case, it contains the following reference: `lib/org.eclipselabs.emfjson-0.7.0-20140221.135604-5.jar`. However, the file in the `lib` directory is actually called `org.eclipselabs.emfjson-0.7.0-SNAPSHOT.jar`. To resolve this, add the `<useUniqueVersions>false</useUniqueVersions>` to the configuration of the `maven-jar-plugin`:
```xml
<plugin>
	<groupId>org.apache.maven.plugins</groupId>
	<artifactId>maven-jar-plugin</artifactId>
	<version>2.4</version>
	<configuration>
		<archive>
			<manifest>
				<addClasspath>true</addClasspath>
				<classpathPrefix>lib/</classpathPrefix>
				<mainClass>[...]</mainClass>
				<useUniqueVersions>false</useUniqueVersions>
			</manifest>
		</archive>
	</configuration>
</plugin>
```

### Building Eclipse projects with Maven

While building simple Java projects is quite straightforward, building Eclipse projects is a complicated task. There is a number of factors you should consider while designing your build process.

#### Tycho

"[Tycho](https://www.eclipse.org/tycho/) is a set of Maven plugins and extensions for building Eclipse plugins and OSGi bundles with Maven."

#### m2e

m2e is part of the **Eclipse IDE for Java Developers** and the **Eclipse for RCP and RAP Developers** packages, however, it has to be installed to the **Eclipse Modeling Tools** package.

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
[ERROR] Internal error: java.lang.RuntimeException: "No solution found because the problem is unsatisfiable.": ["Unable to satisfy dependency from [...] to bundle com.mycompany.myproduct.preferences [...].", "No solution found because the problem is unsatisfiable."] -> [Help 1]
org.apache.maven.InternalErrorException: Internal error: java.lang.RuntimeException: "No solution found because the problem is unsatisfiable.": ["Unable to satisfy dependency from [...] to bundle [...].", "No solution found because the problem is unsatisfiable."]
        at org.apache.maven.DefaultMaven.execute(DefaultMaven.java:168)
```

"Tycho doesn't look in Maven repositories for resolving its dependencies (because Maven repositories don't have enough metadata to resolve the dependencies specified in an OSGi manifest). Instead, Tycho needs p2 repositories for artifacts that shall come from remote." (http://stackoverflow.com/questions/16236113/tycho-dependencies-to-other-plugins-of-the-project-cannot-be-resolved-when-buil)

You should add the appropriate p2 repositories to the `<repositories>` element.