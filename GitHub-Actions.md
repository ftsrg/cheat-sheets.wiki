## Introduction

[Here](https://docs.github.com/en/free-pro-team@latest/actions/quickstart)

## Use commit hash instead of tags for actions in untrusted repos

In case of third-party GitHub Actions (not the official [`actions/...`](https://github.com/actions)) use commit hash instead of tag names. This way the author cannot change the behaviour unnoticed and it can be reviewed before usage.
```yaml
uses: maxheld83/ghpages@68f783a4f5313d776c1599e18479607e71c9c738  # v0.3.0
```
[Official guide](https://docs.github.com/en/free-pro-team@latest/actions/learn-github-actions/security-hardening-for-github-actions#using-third-party-actions)

Or fork the repository to have control over the tags. ([src](https://julienrenaux.fr/2019/12/20/github-actions-security-risk/))

## Do not use your classic Personal Access Token (PAT) in CI

Personal access token grants access to all of your repository. Consider using deploy key for Git operations or PAT of a new machine user (bot) for API calls. You can try the new [fine-grained personal access token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token#creating-a-fine-grained-personal-access-token) (beta) if applicable.

[Official guide](https://docs.github.com/en/free-pro-team@latest/actions/learn-github-actions/security-hardening-for-github-actions#considering-cross-repository-access)

## Limit GITHUB_TOKEN permissions

By default GitHub Actions have a GITHUB_TOKEN with write permission to the repo (code, issues, PRs, etc.). ([source](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository#setting-the-permissions-of-the-github_token-for-your-repository))

- if possible, limit to read-only `contents` and `metadata` access in repo settings: [guide](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository#configuring-the-default-github_token-permissions)
- if not, set per workflow and per job permissions
  - limit the workflow to have only `read` access to `contents` by default ([example](https://docs.github.com/en/actions/security-guides/automatic-token-authentication#example-1-passing-the-github_token-as-an-input))
    ```yml
    permissions:
      contents: read
    ```
  - add extra permissions to jobs needing them
  - [`permissions` key syntax](https://docs.github.com/en/actions/learn-github-actions/workflow-syntax-for-github-actions#permissions)

## Deploy to GitHub Pages

If running on `master` branch, overwrite the content of `gh-pages` branch with the current `out` folder.

https://github.com/JamesIves/github-pages-deploy-action
```yml
    - name: Deploy 🚀
      uses: JamesIves/github-pages-deploy-action@ba1486788b0490a235422264426c45848eac35c6  # v4.4.1
      with:
        branch: gh-pages
        folder: out
        single-commit: true
      if: github.event_name == 'push' && github.ref == 'refs/heads/master'
```

Notes:
- You have to grant write permission to GitHub Actions. Go to repository settings: `Settings`/`Actions`/`General` and set `Workflow permissions` to `Read and write permissions`.
- GitHub Pages in the "Deploy from a branch" setting seems to use the person activated GH Pages as author for the deployment.
  - If this person loses access, turn off and on GH Pages by deleting `gh-pages` branch then push to the branch and configure Pages settings as previously. (Or try Build and deployment source: GitHub Actions.)

### Alternatives (not tested)
- [GitHub Pages action](https://github.com/marketplace/actions/github-pages-action)
- [Add & Commit](https://github.com/marketplace/actions/add-commit)
- [Git Auto Commit](https://github.com/marketplace/actions/git-auto-commit)
- Replace [maxheld83/ghpages@v0.3.0](https://github.com/maxheld83/ghpages/tree/v0.3.0) action as it is failing with "fatal: not in a git directory" error.

### Only run job on specific branch

```yml
if: github.event_name == 'push' && github.ref == 'refs/heads/master'
```

([source](https://stackoverflow.com/a/58227431/3580502))

## Run GitHub Actions locally

https://github.com/nektos/act  
(not tested)

## Docker images

### Cache Docker image layers

<https://github.com/TransformationToolContest/ttc2018liveContest/commit/aa4b6eb54aca939bf345827ca5e30d824b53600a>

### File permission denied when using Docker images

[Official manual](https://docs.github.com/en/actions/using-github-hosted-runners/about-github-hosted-runners#docker-container-filesystem) suggests avoiding `USER` instruction in Dockerfile and run as root inside the container to access `/github/workspace` folder.

When using [`jobs.<job_id>.container`](https://docs.github.com/en/actions/reference/workflow-syntax-for-github-actions#jobsjob_idcontainer)
you can set [`options: --user 1001`](https://github.com/actions/checkout/issues/47#issuecomment-536109176) like in the following [example](https://stackoverflow.com/a/58956931)
(cf. [1](https://github.com/xanantis/docker-file-ownership-fix),
[2](https://github.com/actions/checkout/issues/211#issuecomment-680125896),
[3](https://github.com/actions/runner/issues/434)).
```yml
    container:
      image: {hub-user}/{repo}:{tag}
      options: --user root
```

When using [`uses: docker://{hub-user}/{repo}:{tag}`](https://docs.github.com/en/actions/reference/workflow-syntax-for-github-actions#example-using-a-docker-hub-action)
a workaround could be changing permissions first, then restoring them:
```yml
      - name: Change permissions for Docker image
        run: sudo chown -R 1000:100 .
      - name: Run notebook
        uses: docker://jupyter/scipy-notebook
        with:
          entrypoint: /bin/bash
          args: -c "jupyter nbconvert --execute --to notebook notebook.ipynb"
      - name: Restore permissions
        run: sudo chown -R $(id -u):$(id -g) .
```

## Debugging

Possible solutions:
- <https://github.com/marketplace/actions/debugging-with-tmate> (worked)
- <https://github.com/peter-evans/create-pull-request/blob/0fd77ba8cc62a99a51b9c5596ca941a84442bd41/docs/examples.md#debugging-github-actions> (untested)

## Cross-repository triggers

Possible (untested) solutions:
- how to authenticate: [here](#do-not-use-your-personal-access-token-pat-in-ci)
- <https://github.community/t/github-workflow-trigger-from-another-repository/17461>
- <http://blog.marcnuri.com/triggering-github-actions-across-different-repositories/>
- <https://github.com/peter-evans/create-pull-request/blob/0fd77ba8cc62a99a51b9c5596ca941a84442bd41/docs/examples.md#call-the-github-api-from-another-github-actions-workflow>

## Running out of disk space (No space left on device)
Try out these:
- log disk space left: https://github.com/actions/virtual-environments/issues/1860#issuecomment-712957915
- build.yml step: https://github.com/actions/virtual-environments/issues/709#issuecomment-615370473
  - full script: https://github.com/apache/flink/blob/02d30ace69dc18555a5085eccf70ee884e73a16e/tools/azure-pipelines/free_disk_space.sh
- partial lists:
  - https://github.com/ros-industrial/industrial_ci/issues/648#issuecomment-805119646
  - https://github.com/actions/virtual-environments/issues/2840#issuecomment-790492173
  - https://github.com/scikit-hep/pyhf/pull/819#issuecomment-616055763
- relevant issue: https://github.com/actions/virtual-environments/issues/709
