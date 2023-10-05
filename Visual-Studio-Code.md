## Open Dialog issues

On Fedora 35 and GNOME 41.4, VS Code's "Open File" Dialog (<kbd>Ctrl</kbd> + <kbd>O</kbd>) does not get focus, i.e. it falls behind the window (one has to <kbd>Alt</kbd> + <kbd>Tab</kbd> to get it). Interestingly, it works for the first time but from the second time on, it is out of focus.

The usual tricks (changing from Wayland to Xorg, reinstalling VS Code, settings its configuration to default, rebooting, tinkering window focus/auto-raise settings with the GNOME Tweak Tool and the dconf Editor, etc.) have no effect.

Alternative solutions include removing the VS Code installed from the official Fedora repository (`sudo dnf remove code`). Then:

* Installing VS Code from an RPM gives the same result as installing it from the Fedora repository.
* Installing VS Code from Snap with `sudo snap install code --classic` solves the problem. However, file type associations have to be adjusted. On Fedora, this means editing `~/.config/mimeapps.list` and performing `s/code.desktop/code_code.desktop/g` (make sure you don't end up with `code_code_code.desktop` entries!)
* Installing VS Code from Flatpak solves the problem, however, it uses heavy sandboxing, so getting some extensions such as the [LaTeX Workshop is tricky](https://github.com/James-Yu/LaTeX-Workshop/wiki/FAQ#problems-with-snap-and-flatpak-versions-of-vs-code).

## LaTeX Workshop

[LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) is an extension to handle LaTeX documents.

### Installation

See the documentation of [LaTeX Workshop](https://github.com/James-Yu/LaTeX-Workshop/wiki/Install).

If you want, you can put a LaTeX docker image on your local machine and configure LaTeX Workshop to use that, eliminating the need of installing LaTeX. Tested on Windows+WSL2 (using remote wsl and remote container plugins), see [documentation](https://github.com/James-Yu/LaTeX-Workshop/wiki/Install#using-docker).

> NOTE: If syntax highlighting does not work, change the color scheme.

### Spell Check

If working in English use the `Code Spell Checker` vs code extension. This extension does not support Hungarian, an alternative extension: `Spell Right`. This uses the dictionaries of your operating system.

Recommended workspace settings for `Spell Right`

```json
{
    "spellright.language": [
        "en",
        "hu"
    ],
    "spellright.documentTypes": [
        "plaintext",
        "markdown",
        "latex"
    ]
}
```

### Navigation between TeX code and PDF:

Open the internal PDF preview by pressing <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>V</kbd> and selecting **VSCode tab**.
Then, you can navigate between the code and the PDF with the following hotkeys:

* code to PDF preview: <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>J</kbd>
* PDF preview to code: <kbd>Ctrl</kbd> + click

### Auto-formatting tables

Tables can be formatted using the `latexindent` Perl scripts. It's recommended to test it in the command line and fix missing dependencies. On Ubuntu 18.04, these were sufficient:

```bash
sudo cpan Unicode::GCString 
sudo cpan App::cpanminus
sudo cpan YAML::Tiny
sudo perl -MCPAN -e 'install "File::HomeDir"'
sudo cpan -fi Log::Log4perl #-fi might not be required?
sudo cpan Log::Dispatch
sudo cpan -fi File::HomeDir #-fi might not be required?
sudo cpan Log::Dispatch::File #?
```

On Fedora 32, this feature worked out-of-the-box with `texlive-scheme-full` installed.

On macOS:

```bash
sudo cpan Unicode::GCString
sudo cpan App::cpanminus
sudo cpan YAML::Tiny
sudo perl -MCPAN -e 'install "File::HomeDir"'
```

See [this issue](https://github.com/James-Yu/LaTeX-Workshop/issues/376) for installation on other platforms.

### Magic comment (e.g. `pdflatex`) overrides recipe

To use the recipe instead set the following in `settings.json`:
```json
"latex-workshop.latex.build.forceRecipeUsage": true
```

### The latexmk recipe fails to build the bibliography

* **Problem:** When using the `latexmk` recipe, the build fails with the following message in the log (but there are no explicit errors in the **Problems** panel):

   ```console
   bibtex: Not writing to /my/document.blg (openout_any = p).
   I couldn't open file name `/my/document.blg'
   ```

   Meanwhile, building the document from the command line with `latexmk -pdf documentx.tex` works.

* **Solution:** Edit the TeX Live configuration file as [suggested](https://github.com/gallandarakhneorg/autolatex/issues/83):

   ```bash
   sudo vim /usr/share/texlive/texmf-dist/web2c/texmf.cnf
   ```

   Change
   ```console
   openout_any = p
   ```
   to
   ```console
   openout_any = a
   ```

### Use XeLaTeX as the default build engine

To use XeLaTeX as the default build engine, set the following configuration in the `settings.json` file:

```json
"latex-workshop.latex.recipe.default": "latexmk (xelatex)"
```

## Troubleshooting

### Cannot run Python files

**Problem:**

* Running the file using the play button stalls
* Using the "Run python file in terminal" command results in error "The active file is not a Python source file"

**Solution:** Go to **Settings** (<kbd>Ctrl</kbd>+<kbd>,</kbd>), and check whether the terminal is configured correctly. For me, the problem was caused by the `"terminal.integrated.inheritEnv": false` setting. Interestingly, this setting if [offered by the Python extension](https://github.com/microsoft/vscode-python/issues/7607).

According to [Stack Overflow](https://stackoverflow.com/a/59648420/3580502), the `terminal.integrated.shell.*` properties are also worth checking out.

### Set terminal font

* **Problem:** Changing tabs does not work with <kbd>Ctrl</kbd> + <kbd>Page Up</kbd> or <kbd>Ctrl</kbd> + <kbd>Page Down</kbd>.
* **Solution:** The problem was that I have left the **Drop Down Terminal** open in another window. Seriously.

## Settings

### Set terminal font

Go to **Settings** (<kbd>Ctrl</kbd>+<kbd>,</kbd>), and set the **Terminal** | **Integrated: Font Family** key to e.g. `Inconsolata-dz for Powerline`. Alternatively, add the following entry to the `settings.json` file:
```json
"terminal.integrated.fontFamily": "Inconsolata-dz for Powerline"
```

### The text moves left and right while typing

When word wrap (default: <kbd>Alt</kbd> + <kbd>Z</kbd>) is activated and typing, the horizontal scrolling moves a bit left and right. To fix this, the relevant [Stack Overflow page]() has two answers:

* [one](https://stackoverflow.com/a/56609824/3580502): the problem might be caused by GitLens, set the `gitlens.currentLine.scrollable` setting to `false`.
* [two](https://stackoverflow.com/a/60785531/3580502): set the `editor.scrollBeyondLastColumn` value to `0` (the default value is `5`).

## Smaller plugins

- [advanced-new-file](https://marketplace.visualstudio.com/items?itemName=patbenatar.advanced-new-file): <kbd>Ctrl<kbd> + <kbd>Alt<kbd> + <kbd>N<kbd> for a new file
- Unicode characters
  - [Insert Unicode](https://marketplace.visualstudio.com/items?itemName=brunnerh.insert-unicode)
  - [Unicode Latex](https://marketplace.visualstudio.com/items?itemName=oijaz.unicode-latex)

## Privacy

- [documentation](https://code.visualstudio.com/docs/getstarted/telemetry)
- [VSCodium](https://vscodium.com/)

## Persistent tmux sessions for remote SSH connections

You can configure VS Code such that it (re)attaches to a `tmux` session when joining a remote server via SSH. This is useful for working on unstable connections.

```json
"terminal.integrated.profiles.linux": {
    "bash": null,
    "tmux": {
        "path": "bash",
        "args": ["-c", "tmux new -ADs ${PWD##*/}"],
        "icon": "terminal-tmux",
    },
},
"terminal.integrated.defaultProfile.linux": "tmux",
```

Source: <https://george.honeywood.org.uk/blog/vs-code-and-tmux/>


## Do not seed search string from the text around the cursor

**Problem:** When pressing <kbd>Cmd</kbd> + <kbd>F</kbd> (<kbd>Ctrl</kbd> + <kbd>F</kbd>), the text appears in the search box. This is often not desired. For example, when performing a long manual search-and-replace sequence, the user often wants to keep the search string the same during the entire operation.

**Solution:** In `settings.json`, add the following configuration option.

```json
"editor.find.seedSearchStringFromSelection": "never",
```

For the GUI setting, see the comment on the [VS Code issue tracker](https://github.com/microsoft/vscode/issues/20768#issuecomment-1146015487).

## Send current line or selection to the terminal running in VS Code

From the command palette (<kbd>ctrl</kbd>/<kbd>cmd</kbd> + <kbd>shift</kbd> + <kbd>P</kbd>), select **Preferences: Open Keyboard Shortcuts (JSON)** and add the following entity to the JSON file:

```json
{
    "key": "cmd+enter",
    "command": "workbench.action.terminal.runSelectedText"
}
```
