### Xcore and genmodels

Trying to open a `genmodel` file for generating code from Xcore produces the following error:
```
Problems encountered in file "platform:/resource/org.eclipse.emf.ecore.xcore.lib/model/XcoreLang.xcore"
Resource '/org.eclipse.emf.ecore.xcore.lib/model/XcoreLang.xcore' does not exist.
```

**Solution:** do not use a`genmodel` file to generate the code -- it is generated automatically in the (auto)build process.

### Export EMF models to PDF
