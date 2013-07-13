# s3-website-build-server

A 2013 experiment: a worker that polls an Amazon SQS queue for repository
update notifications and rebuilds the matching static site with
[s3-website-uploader](https://github.com/kabaka/s3-website-uploader), carried
here as a submodule.

It was never finished, and never committed at the time. This is the tree as it
was recovered from a 2013 backup. `lib/inbound.rb` receives and validates a
notification but does not yet run a build, and no entry-point script
survived.

Copy `config.yaml.dist` to `config.yaml` and fill it in. `config.yaml` is
ignored by git.
