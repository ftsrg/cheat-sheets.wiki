### Installing Protege 4 on Windows

* In the installer, set the Java executable's path appropriately, e.g. to `C:\Program Files\Java\jdk1.8.0_65\bin`
* In the `C:\Program Files\Protege_4.3\bin` directory, replace Apache Felix's `felix.jar` with the latest one from the [Felix website](http://felix.apache.org/downloads.cgi) ([StackOverflow Q&A](http://stackoverflow.com/questions/30388132/how-to-open-protege-4-3-after-installing-jdk1-8-0-45))

### Excel plug-in

#### Installing the Excel plug-in

The Excel plug-in (also called Spreadsheet importer) is named `org.clinicalescience.csv.jar`. The **Download** link on the [Protege wiki](http://protegewiki.stanford.edu/wiki/Excel_Import_1.0.3) is broken.

However, the plug-in is available from <http://www.antepedia.com/Detail/p/co-ode-owl-plugins.html> (click **See more releases (2)**). Copy the JAR file to `C:\Program Files\Protege_4.3\plugins` and restart Protege.

#### Using the Excel plug-in

Go to **Window** | **Tabs** and click **Spreadsheet Importer**.

An example CSV can be found [here](https://bitbucket.org/rcantonialli/csvmapping/raw/7379d8d0ebe1f856f36f5367380f616724b512b5/CSVtoRDFMapping/dataSource/TempSensor1.csv).
