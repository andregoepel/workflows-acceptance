# Repository instructions

- This repository holds acceptance evidence for `andregoepel/workflows`. Read `README.md` first.
- Never deploy its image, and never connect it to an operator repository or a host.
- Do not delete runs, artifacts, tags, releases or packages. They are the evidence.
- Change `main` only through a pull request, and link the tracking issue.
- Pin every action and reusable workflow to a full commit SHA, and every base image to a digest.
- A red CI on `main` can be intended. The pull request that causes it says so.
