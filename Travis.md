## How to deploy to GitHub pages

1. Install Ruby.
1. Install Travis: `gem install travis`
1. Go to GitHub Settings, [Personal access tokens](https://github.com/settings/tokens) and generate a token with the following scopes: **repo** (`repo:status`, `repo_deployment`, `public_repo`). **Make sure you also tick** `repo`**.**
1. Navigate to the repository. Create the `.travis.yml` configuration file if it does not exist.
1. Issue the following command: `travis encrypt GH_TOKEN=your_token -add` (note the quotes)
1. Commit the `.travis.yml` configuration file and push.

### Example

For an example, see the [`deploy.sh` script](https://github.com/FTSRG/remo-jegyzet/blob/master/deploy.sh) and the [`.travis.yml` configuration](https://github.com/FTSRG/remo-jegyzet/blob/master/.travis.yml) of the lecture notes for the System Modeling course.

### Troubleshooting

The `secure:` string for the GitHub token is interpreted by Travis as `$ export GH_TOKEN=[secure]`. If Travis does not evaluate the secure string, you should check the repository endpoints of the `~/.travis/config.yml` configuration file. For example, if a public repository was made private, the endpoint should be 1) changed from `api.travis-ci.org` to `api.travis-ci.com` or 2) simply removed (the `travis` command will ask you and add the proper one instead).
