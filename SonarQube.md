## Measuring JUnit unit test coverage - multimodule Maven project

* https://github.com/SonarSource/sonar-examples/tree/master/projects/languages/java/code-coverage/combined%20ut-it/combined-ut-it-multimodule-maven-jacoco

```xml
      <properties>
        <sonar.jacoco.reportPath>${basedir}../jacoco.exec</sonar.jacoco.reportPath>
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

* https://www.eclipse.org/rcptt/blog/2015/06/17/code-coverage.html
* https://groups.google.com/forum/#!topic/sonarqube/fBXIHa6kXcU
* https://groups.google.com/forum/#!topic/sonarqube/KvagaZ-L_ew