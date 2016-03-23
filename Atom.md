### Atom Text Editor

* Remove the thin vertical line: disable the `wrap-guide` package.

### Hungarian keyboard layout

* If you cannot type `[` and `{` because the default key bindings already use them:
  * open your keymap file (`keymap.cson`) through Settings, Keybindings, "your keymap file" link in the first line of description"
  * add the following to the end:
```cson
'.workspace .editor':
  'ctrl-alt-f': 'unset!'
  'ctrl-alt-b': 'unset!'
'.platform-win32, .platform-linux':
   'ctrl-alt-f': 'unset!'
```