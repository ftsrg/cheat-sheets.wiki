### Troubleshooting

#### Gradle import issues

**Problem:** while trying to open a Gradle project, IntelliJ throws an error: `Unable to load class 'org.slf4j.LoggerFactory'.`

**Solution:** instead of the **local gradle distribution**, choose the **use gradle wrapper task configuration** option.

#### Lombok

**Problem:** Lombok projects do not work with Gradle.

**Solution:** check **Enable annotation processing** in **Settings** | **Compiler** | **Annotation Processors** [source](http://stackoverflow.com/questions/9424364/cant-compile-project-when-im-using-lombok-under-intellij-idea)