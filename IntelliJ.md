### Troubleshooting

#### Gradle import issues

**Problem:** while trying to open a Gradle project, IntelliJ throws an error: `Unable to load class 'org.slf4j.LoggerFactory'.`

**Solution:** instead of the **local gradle distribution**, choose the **use gradle wrapper task configuration** option.

#### Lombok

**Problem:** Lombok projects do not work with Gradle.

**Solution:** check **Enable annotation processing** in **Settings** | **Compiler** | **Annotation Processors** ([source](http://stackoverflow.com/questions/9424364/cant-compile-project-when-im-using-lombok-under-intellij-idea))

#### Despite changing the keyboard layout, the physical <kbd>Ctrl</kbd>+<kbd>Z</kbd> key does the Undo operation

Go to the keymap and simply remap the Undo operation to <kbd>Ctrl</kbd>+<kbd>Y</kbd>.