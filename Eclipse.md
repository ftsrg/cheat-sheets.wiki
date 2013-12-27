Tutorials:
* Lars Vogel's Eclipse IDE tutorial: http://www.vogella.com/articles/Eclipse/article.html
* Our tutorial used in Computer Science MSc education: https://svn.inf.mit.bme.hu/edu/trunk/mdsd/handout/public/eclipse_basics.pdf

### TeXlipse
* TeXlipse plug-in: http://texlipse.sourceforge.net/ (this is also the address of the update site)
* Word wrap fix: http://dev.cdhq.de/eclipse/word-wrap/

### Useful plug-ins
For legal reasons, Eclipse does not have the **Subversive** plug-in as standard. This can be installed from the Eclipse version's (e.g. Kepler's) update site.

If you use Eclipse's modeling framework (Ecore, EMF), the **Eclipse Modeling** distribution is recommended. Important note: unlike the **Eclipse IDE for Java Developers**, this does not have the **m2e - Maven Integration for Eclipse** plug-in.

### Eclipse icon is missing on Ubuntu/Mint
See http://askubuntu.com/questions/40380/how-to-set-an-icon-for-eclipse/. In short, go to Eclipse's directory and issue the following command:
```bash
sudo cp icon.xpm /usr/share/pixmaps/eclipse.xpm
```
