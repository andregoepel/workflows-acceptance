# workflows-acceptance

Test repository for the verified image workflows of
[andregoepel/workflows](https://github.com/andregoepel/workflows). It proves on GitHub what the
offline tests there cannot: a build, a rerun, a release, its rerun and a refusal after failed CI.

The image, tags and releases contain no application. Do not deploy them.

| File | Purpose |
| --- | --- |
| `Dockerfile` | Minimal image with the non-root user that the deployment tools expect |
| `ci-result.txt` | `pass` lets the CI succeed, and any other text lets it fail |
| `.github/workflows/ci.yml` | The mandatory gate |
| `.github/workflows/build-main.yml` | Caller of the verified main build |
| `.github/workflows/release-image.yml` | Caller of the verified release association |

`main` accepts changes only through a pull request. The CI is deliberately not a required check,
because the refusal needs a commit on `main` whose CI failed.

## Reruns

Rerun only the job `image / build`, never the whole run. A rerun of all jobs removes the artifact of
the earlier attempt at GitHub, and the producer then refuses to reuse the image. Run
[51965927284](https://github.com/andregoepel/workflows-acceptance/actions/runs/51965927284) shows
this case.

Tracking issue: [andregoepel/andregoepel-dev#344](https://github.com/andregoepel/andregoepel-dev/issues/344)
