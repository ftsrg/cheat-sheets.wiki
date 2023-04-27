### Hosting
* [GitHub](http://github.com)
  * [GitHub Widescreen](https://chrome.google.com/webstore/detail/github-widescreen/elikdceclccjilahimjfceoalhdbndan) Chrome extension
  * [Wide GitHub](https://chrome.google.com/webstore/detail/wide-github/kaalofacklcidaampbokdplbklpeldpj) Chrome extension
* [BitBucket](http://bitbucket.org)
* [GitLab](https://gitlab.com/)
* [Gitea](https://gitea.io/): self-hosted

### Tutorials

#### Interactive
* [Try Git!](http://try.github.io/)
* [Learn Git Branching](http://pcottle.github.io/learnGitBranching/)
* [Git concepts visualized](http://onlywei.github.io/explain-git-with-d3/#)
* [A Grip on Git](https://agripongit.vincenttunru.com/)

#### Non-interactive
* [git - the simple guide](http://rogerdudler.github.io/git-guide/)
* [Think Like (a) Git](http://think-like-a-git.net/)
* [Git Immersion](http://gitimmersion.com/)
* [Basic Git tutorial with illustrations](https://www.atlassian.com/git/tutorial)
* [Bitbucket 101](https://confluence.atlassian.com/display/BITBUCKET/Bitbucket+101)
* [Pro Git Book](http://git-scm.com/book)

### Branching models
* [A successful Git branching model](http://nvie.com/posts/a-successful-git-branching-model/)
* [Git branching model for efficient development](http://www.slideshare.net/lemiorhan/git-branching-model)
* [Git workflows](https://www.atlassian.com/git/workflows)
* [Understanding the GitHub Flow](https://guides.github.com/introduction/flow/)

### Best practices
* [How to Write a Git Commit Message](https://chris.beams.io/posts/git-commit/)
* [Create useful .gitignore files for your project](https://www.gitignore.io/)

### Cheat sheets
* [Visual Git Cheatsheet](http://www.ndpsoftware.com/git-cheatsheet.html)
* [GitHub Git Cheat Sheet](https://training.github.com/kit/downloads/github-git-cheat-sheet.pdf)

### Visual summaries
* [Git Conceptual Model](https://www.dropbox.com/s/83ol1wgcxmpxdid/Git%20Conceptual%20Model.svg?dl=0)
* [Visual Git Reference](https://marklodato.github.io/visual-git-guide/index-en.html)
* [Escape a git mess, step-by-step](http://justinhileman.info/article/git-pretty/git-pretty.png)

### Git CLI clients
* [Git](https://git-scm.com/downloads) (the Windows edition includes a Bash emulator)

### Git GUI clients
* [GitKraken (Windows, Linux, OS X)](http://www.gitkraken.com/) (might slow down for really big repositories)
* [MSysGit (Windows)](https://git.wiki.kernel.org/index.php/MSysGit:Home)
* [SouceTree (Windows, Mac OS X)](http://sourcetreeapp.com/)
* [TortoiseGit (Windows)](https://tortoisegit.org/)
* [SmartGit (Windows, Linux)](http://www.syntevo.com/smartgit/)
* [Other GUI clients](http://git-scm.com/downloads/guis)

### Git in [[Eclipse]]
* EGit is available on the main Eclipse update site (since Juno)
* http://eclipse.github.io/

### Crash course for SVN users
* [Git/SVN crash course](https://git.wiki.kernel.org/index.php/GitSvnCrashCourse)

### Videos
* [Learn Git in 20 Minutes](https://www.youtube.com/watch?v=Y9XZQO1n_7c)
* [Git for Ages 4 and Up](https://www.youtube.com/watch?v=1ffBJ4sVUb4)
* [O'Reilly Webcast: Git in One Hour _– from 2009, terrible audio_](https://www.youtube.com/watch?v=OFkgSjRnay4)

### Tips
* Resolving a merge conflict
  * Edit it (optionally using EGit's Merge Tool)
  * Mark as merged by adding it to the index
* Set the execute permissions on the updated files
  * `git update-index --chmod=+x <file>`

#### Troubleshooting

* SmartGit requires a 32-bit JDK or JRE to work. Possible error messages include:
  * "The JAVA_HOEME environment variable does not point to a working 32-bit JDK or JRE"
  * The SMARTGIT_JAVA_HOME variable is not set properly.

    The solution is to simply install a 32-bit JDK and set the SMARTGIT_JAVA_HOME environment variable accordingly (e.g. `SMARTGIT_JAVA_HOME` to `c:\Program Files (x86)\Java\jdk1.8.0_111`.

## Trigger commit

```bash
git commit --allow-empty -m "Trigger build"
```

## Search in all commits

```bash
git grep <regexp> $(git rev-list --all)
```
([source](https://stackoverflow.com/a/2929502))

### Search in all commits changing a certain file

```bash
git grep <regexp> $(git log --pretty=format:"%H" README.md) -- README.md
```
([alternative](https://stackoverflow.com/a/19757493))

## Check out all revisions of file

```bash
FILE_BASE=README ; FILE_EXT=.md ; FILE="$FILE_BASE$FILE_EXT" ; i=0 ; for HASH in $(git log --oneline "$FILE" | awk '{print $1}') ; do git show $HASH:"$FILE" > "$FILE_BASE-$i-$HASH$FILE_EXT" ; ((++i)) ; done
```
([untested alternative](https://stackoverflow.com/questions/12850030/git-getting-all-previous-version-of-a-specific-file-folder))

## Find a certain file (e.g. README.md) at all remote branches

```bash
git branch -a | grep -oP "remotes/\K\S*" | xargs -n1 -I{} bash -c "git show {}:README.md 2>/dev/null | wc -l"
```
The file must contain LF for a non-zero result.

## Find tracked files that were force-added otherwise they would be ignored

```bash
git ls-files -i --exclude-standard -c
```
([source](https://stackoverflow.com/a/9370094))

## Beep upon failed push

The `git push` command often fails if the remote contains changes which have not yet been applied to the local branch.
To get a timely notification, add the following command to your `~/.bashrc` file (`play` is provided by SoX in the `sox` package on Fedora):

```bash
git() {
    if [ ${#} -gt 1 ] && [ ${1} = "push" ]; then
      /usr/bin/git ${@} || play -q -n synth 0.05 sin 480
    else
      /usr/bin/git "${@}"
    fi
}
```

Or, in `zsh` (needs SoX – `brew install sox`):

```zsh
function git {
    if [ ${#} -gt 1 ] && [ ${1} = "push" ]; then
      /usr/bin/git ${@} || play -q -n synth 0.05 sin 480
    else
      /usr/bin/git "${@}"
    fi
}
```

This example uses the `play` binary but other commands capable of producing a "beep" sound can also work.

## Diff: differentiate between moved and changed code

[`git diff --color-moved`](https://git-scm.com/docs/git-diff#Documentation/git-diff.txt---color-movedltmodegt)

Sources: [1](https://stackoverflow.com/a/58796396), [2](https://groups.google.com/g/git-users/c/kycBnxmmCcU/m/hPB3dUquCAAJ).

## Diffing Word documents

To create meaningful diffs between the binary `.doc` files, perform the following steps:

1. Install the `antiword` package with `apt`/`dnf`.

2. Add the following section to your `~/.gitconfig` file:

  ```ini
  [diff "word"]
	textconv = antiword
  ```

3. In the cloned repository, create the file `.git/info/attributes` and add the following:

  ```
  *.doc diff=word
  ```

4. Git diffs (`git show`, `git diff`, `git diff --staged`, etc.) should now show meaningful diffs for `.doc` files.

## Fetching branches from GitHub PRs

For PR 57, do:

```bash
git fetch origin pull/57/head:pull-57
git checkout pull-57
```

## Starring repositories on GitHub

Some assume starring repositories on GitHub is just a like. It also seems to serve another purpose: it allows keeping the contributions of the repositories you contributed to.

> We recommend starring any repositories you contribute to. That way, your commits to those repositories will remain in your contributions graph even if you leave the organization that owns the repository or delete your fork of the repository.

([source](https://github.community/t/getting-all-your-commits-in-your-contributions-graph/10186))
