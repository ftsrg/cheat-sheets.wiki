* [Kotlin in Action](https://www.youtube.com/watch?v=EGVCnrMc1UE), an introductory video
* [Functional Programming with Kotlin](https://www.youtube.com/watch?v=AhA-Q7MOre0)
* [Why Kotlin is my next programming language](https://medium.com/@octskyward/why-kotlin-is-my-next-programming-language-c25c001e26e3)
* [Kotlin: The Good, The Bad, and The Ugly](https://medium.com/keepsafe-engineering/kotlin-the-good-the-bad-and-the-ugly-bf5f09b87e6f)

## Troubleshooting

### Gradle builds do not work

* **Problem:** Gradle Kotlin builds do not work:

   ```
   :compileKotlin
   Using kotlin incremental compilation
   Caught an exception trying to connect to Kotlin Daemon
   java.lang.ClassNotFoundException: com.sun.tools.javac.util.Context
   
   ...

   Could not perform incremental compilation: Could not connect to Kotlin compile daemon
   Could not connect to kotlin daemon. Using fallback strategy.
   java.lang.ClassNotFoundException: com.sun.tools.javac.util.Context
           at java.net.URLClassLoader.findClass(URLClassLoader.java:381)
   ```

* **Solution:** [terminate the Gradle daemon](https://github.com/xtext/xtext-gradle-plugin/issues/58#issue-167052300), e.g. use `./gradlew --stop`. If the problem persists, you might want to [disable Gradle daemons](https://docs.gradle.org/current/userguide/gradle_daemon.html#sec:disabling_the_daemon).