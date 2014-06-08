TeXlipse plug-in: http://texlipse.sourceforge.net/ (this is also the address of the update site)

### Word wrap
* Word wrap fix (TeXlipse 1.5.0 contains a broken version of Ahtik word wrap):
 * Alternative 1: http://dev.cdhq.de/eclipse/word-wrap/ Adds a "Toggle Word Wrap" menu, I had problems with the key binding
 * Alternative 2: http://ahtik.com/blog/projects/eclipse-word-wrap/ Install newer version that works correctly. You still have to edit the plugin.xml of texlipse as described in Alternative 1 to avoid deactivation of wrapping.
 * (I just had a fight with this feature. Word wrapping worked, but once I changed to a different tab on the editor and back, it reverted to no word wrapping. After editing the `plugin.xml` file as descibe in Alternative 1, word wrapping only worked for a moment and changed back instantly. In the end, using both alternatives at the same time solved it. -- szarnyasg)
 * Line numbering is also buggy, installing the fix from "Alternative 1" above works with both alternatives
* Project explorer displays project names with a P/ prefix when JDT is not installed (probably), this is bug in the label provider of TeXlipse, I could not find any workaround (apart from installing JDT).

### Using a spell checker
