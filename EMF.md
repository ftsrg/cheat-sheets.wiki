### Xcore and genmodels

Trying to open a `genmodel` file for generating code from Xcore produces the following error:
```
Problems encountered in file "platform:/resource/org.eclipse.emf.ecore.xcore.lib/model/XcoreLang.xcore"
Resource '/org.eclipse.emf.ecore.xcore.lib/model/XcoreLang.xcore' does not exist.
```

**Solution:** do not use a`genmodel` file to generate the code -- it is generated automatically in the (auto)build process.

### Install EMF to the "Eclipse for Java Developers" distribution

* Add the EPP update site, e.g. <http://download.eclipse.org/technology/epp/packages/kepler>.
* Uncheck the **Group items by category** checkbox.
* Install the **Eclipse Modeling Tools** feature.

### Export ecore diagrams to a vector graphical representation

#### Eclipse 4.3 (Kepler)
