### Turning off the banner

By default, Blazegraph starts with a large wall of text:

```
BlazeGraph(TM) Graph Engine

                   Flexible
                   Reliable
                  Affordable
      Web-Scale Computing for the Enterprise

Copyright SYSTAP, LLC DBA Blazegraph 2006-2016.  All rights reserved.

[...]
```

To turn off the banner, using the `blazegraph.properties` file is not sufficient. Instead, you have to either provide a VM argument (`-Dcom.bigdata.Banner.quiet=true`) or set it manually from code before instantiating Blazegraph's classes:

```java
System.getProperties().setProperty("com.bigdata.Banner.quiet", "true");
```
