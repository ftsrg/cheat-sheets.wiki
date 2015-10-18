### Tutorials
 - **Quick AST tutorial (with rewrite)** – http://www.eclipse.org/articles/article.php?file=Article-JavaCodeManipulation_AST/index.html
 - **Great presentation and tutorial on the workflow with JDT** –  [http://www.eclipsecon.org/2012/sites/eclipsecon.org.2012/files/How To Train the JDT Dragon combined.pdf](http://www.eclipsecon.org/2012/sites/eclipsecon.org.2012/files/How To Train the JDT Dragon combined.pdf)
 - **Report from 2007, summarizes the JDT AST structure and ASTRewrite** –
http://people.clarkson.edu/~dhou/courses/EE564-s07/AST-Report.pdf
 - Parts from the previous presentation:
   - http://www.eclipsecon.org/2004/EclipseCon_2004_TechnicalTrackPresentations/25_Baumer-Mulet.pdf
   - https://www.eclipsecon.org/2008/sub/attachments/JDT_fundamentals.ppt

### Maven

To use JDT from Maven, use the dependencies on <http://repo.eclipse.org>, see [[Maven and Eclipse]] for details.

```xml
<properties>
	<jdt.version>3.12.0.v20150913-1717</jdt.version>
</properties>

<dependencies>
	<dependency>
		<groupId>org.eclipse.jdt</groupId>
		<artifactId>org.eclipse.jdt.core</artifactId>
		<version>${jdt.version}</version>
	</dependency>
</dependencies>

<repositories>
	<repository>
		<id>eclipse-staging</id>
		<url>https://repo.eclipse.org/content/repositories/eclipse-staging/</url>
	</repository>
</repositories>
```
### Build JDT from code

<http://git.eclipse.org/c/jdt/eclipse.jdt.core.git/>