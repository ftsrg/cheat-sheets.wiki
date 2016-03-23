### Atom Text Editor

* Remove the thin vertical line: disable the `wrap-guide` package.

### Hungarian keyboard layout

If you cannot type `[` and `{` because the default key bindings already use them:
* Install https://atom.io/packages/keyboard-localization package and select `HU_hu` in package settings
* Alternatively, edit your keymap: 
  1. open your keymap file (`keymap.cson`) through `File`, `Keymap...`
  1. add the following to the end:
```cson
'.workspace .editor':
  'ctrl-alt-f': 'unset!'
  'ctrl-alt-b': 'unset!'
'.platform-win32, .platform-linux':
   'ctrl-alt-f': 'unset!'
```
