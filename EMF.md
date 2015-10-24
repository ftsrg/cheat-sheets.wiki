### Generate model code with good package names

Let's `MM` (metamodel) denote the properties of the second level root (package) in the created model.
Let's `GM` (genmodel) denote the properties of the second level root in the created genmodel.

* The package name of the generated Java code will be `<GM.BasePackage>.<MM.Name>`
* --> make sure `MM.Name` is smallcase and doesn't contain any whitespaces!
* There is no settable postfix after `MM.Name`...
* `GM.Prefix` will be the prefix of the Package, Factory, AdapterFactory, etc. classes (case sensitive)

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

Export to SVG and convert the SVG to PDF. Inkscape may not open the SVG files properly -- a good alternative is to use a web browser and print the SVG to PDF.

### EMF-IncQuery

#### Check expressions

**Problem:** EMF-IncQuery displays the following for `check` expressions: `Check expressions must return boolean instead of Object`

**Solution:** Add the `org.eclipse.xtext.xbase.lib` bundle to the dependencies.

### Initializing EMF models

Instead of initializing the EMF model with `MyPackage.eINSTANCE.eClass()`, you can invoke `MyPackageImpl.init()` (actually, this is what happens in the background).

### Literature

On the performance of EMF: <http://www.slideshare.net/kenn.hussey/performance-and-extensibility-with-emf>