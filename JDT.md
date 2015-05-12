### Tutorials
 - **Report from 2007, summarizes the JDT AST structure and ASTRewrite** –
http://people.clarkson.edu/~dhou/courses/EE564-s07/AST-Report.pdf
 - **Great presentation and tutorial on the workflow with JDT** –  [http://www.eclipsecon.org/2012/sites/eclipsecon.org.2012/files/How To Train the JDT Dragon combined.pdf](http://www.eclipsecon.org/2012/sites/eclipsecon.org.2012/files/How To Train the JDT Dragon combined.pdf)
 - Parts from the previous presentation:
   - http://www.eclipsecon.org/2004/EclipseCon_2004_TechnicalTrackPresentations/25_Baumer-Mulet.pdf
   - https://www.eclipsecon.org/2008/sub/attachments/JDT_fundamentals.ppt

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