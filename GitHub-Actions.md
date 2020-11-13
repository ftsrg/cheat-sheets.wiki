## Introduction

[Here](https://docs.github.com/en/free-pro-team@latest/actions/quickstart)

## Use commit hash instead of tags for actions in untrusted repos

In case of third-party GitHub Actions (not the official [`actions/...`](https://github.com/actions)) use commit hash instead of tag names. This way the author cannot change the behaviour unnoticed and it can be reviewed before usage.
```yaml
uses: maxheld83/ghpages@68f783a4f5313d776c1599e18479607e71c9c738  # v0.3.0
```
[Official guide](https://docs.github.com/en/free-pro-team@latest/actions/learn-github-actions/security-hardening-for-github-actions#using-third-party-actions)

Or fork the repository to have control over the tags. ([src](https://julienrenaux.fr/2019/12/20/github-actions-security-risk/))

## Do not use your Personal Access Token (PAT) in CI

Personal access token grants access to all of your repository. Consider using deploy key for Git operations or PAT of a new machine user for API calls.

[Official guide](https://docs.github.com/en/free-pro-team@latest/actions/learn-github-actions/security-hardening-for-github-actions#considering-cross-repository-access)

## Debugging

Possible (untested) solution: <https://github.com/peter-evans/create-pull-request/blob/0fd77ba8cc62a99a51b9c5596ca941a84442bd41/docs/examples.md#debugging-github-actions>

## Cross-repository triggers

Possible (untested) solutions:
- <https://github.community/t/github-workflow-trigger-from-another-repository/17461>
- <http://blog.marcnuri.com/triggering-github-actions-across-different-repositories/>
- <https://github.com/peter-evans/create-pull-request/blob/0fd77ba8cc62a99a51b9c5596ca941a84442bd41/docs/examples.md#call-the-github-api-from-another-github-actions-workflow>