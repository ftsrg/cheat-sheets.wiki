### Maven

To use JDT from Maven, add the following the repository and dependencies:

```xml
<dependencies>
	<dependency>
		<groupId>com.google.code.maven-play-plugin.org.eclipse.jdt</groupId>
		<artifactId>org.eclipse.jdt.core</artifactId>
		<version>3.10.0.v20140604-1726</version>
	</dependency>

	<dependency>
		<groupId>org.eclipse.core</groupId>
		<artifactId>runtime</artifactId>
		<version>3.10.0-v20140318-2214</version>
	</dependency>

	<dependency>
		<groupId>org.eclipse.core</groupId>
		<artifactId>org.eclipse.core.resources</artifactId>
		<version>3.9.1.v20140825-1431</version>
	</dependency>
</dependencies>

<repositories>
	<repository>
		<id>acceleo</id>
		<url>https://repo.eclipse.org/content/groups/acceleo</url>
	</repository>
</repositories>
```

### Build JDT from code

<http://git.eclipse.org/c/jdt/eclipse.jdt.core.git/>