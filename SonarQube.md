## Measuring JUnit unit test coverage

[Details](https://github.com/SonarSource/sonar-examples/tree/master/projects/languages/java/code-coverage/combined%20ut-it/combined-ut-it-multimodule-maven-jacoco)

```xml
<properties>
  <!-- One common coverage report for all submodules -->
  <sonar.jacoco.reportPath>${basedir}/../jacoco.exec</sonar.jacoco.reportPath>
</properties>
<build>
  <plugins>
    <plugin>
      <groupId>org.jacoco</groupId>
      <artifactId>jacoco-maven-plugin</artifactId>
      <version>0.7.6.201602180812</version>
      <configuration> 
        <!-- This is the unit test report file that SonarQube will pick up -->
        <destFile>${sonar.jacoco.reportPath}</destFile>
        <!-- Merge coverage report of submodules -->
        <append>true</append>
      </configuration>
      <executions>
        <!-- Measure coverage with JaCoCo -->
        <execution>
          <id>agent-for-unit-test</id>
          <goals>
            <goal>prepare-agent</goal>
          </goals>
        </execution>
      </executions>
    </plugin>
  </plugins>
</build>
```

## Measuring RCPTT integration test coverage

* Download [JaCoCo](http://search.maven.org/remotecontent?filepath=org/jacoco/jacoco/0.7.6.201602180812/jacoco-0.7.6.201602180812.zip), uncompress `lib/jacocoagent.jar` and specify it as the `javaagent` JVM argument to the AUT ([Details](https://www.eclipse.org/rcptt/blog/2015/06/17/code-coverage.html))
* Use RCPTT >= 2.1.0 ([Details](https://groups.google.com/forum/#!topic/sonarqube/fBXIHa6kXcU))

RCPTT test project POM:

```xml
<pluginRepositories>
	<pluginRepository>
		<id>rcptt-snapshots</id>
		<name>RCPTT Maven repository</name>
		<url>https://repo.eclipse.org/content/repositories/rcptt-snapshots/</url>
	</pluginRepository>
</pluginRepositories>
<build>
	<plugins>
		<plugin>
			<groupId>org.eclipse.rcptt</groupId>
			<artifactId>rcptt-maven-plugin</artifactId>
			<version>2.1.0-SNAPSHOT</version>
			<extensions>true</extensions>
			<configuration>
				<aut>
					<vmArgs>
						<vmArg>-javaagent:/tmp/jacocoagent.jar=destfile=../../../jacoco-it.exec</vmArg> <!-- Specify file in parent directory -->
					</vmArgs>
				</aut>
			</configuration>
		</plugin>
	</plugins>
</build>
```

* Specify `sonar.jacoco.itReportPath` in the parent POM so that the scope of the coverage is the whole project ([Details](https://groups.google.com/forum/#!topic/sonarqube/KvagaZ-L_ew))

Parent POM:

```xml
<properties>
	<sonar.jacoco.itReportPath>${basedir}/../jacoco-it.exec</sonar.jacoco.itReportPath> <!-- Points to destfile argument of jacocoagent -->
</properties>
```
