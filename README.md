# docker-sonarr

Builds a [Sonarr](https://github.com/Sonarr/Sonarr) container image from the `build` branch of [bakerboy448/Sonarr](https://github.com/bakerboy448/Sonarr) and publishes it to `ghcr.io/bakerboy448/sonarr` for `linux/amd64` and `linux/arm64`. Derived from [mynameisbogdan/docker-sonarr](https://github.com/mynameisbogdan/docker-sonarr).

This is a personal build with changes that are not in upstream Sonarr. Do not report problems with it to the Sonarr project.

## Usage

```bash
docker run -d --name sonarr \
  --user 1000:1000 \
  -e UMASK=022 \
  -e TZ=Etc/UTC \
  -p 8989:8989 \
  -v /path/to/config:/config \
  ghcr.io/bakerboy448/sonarr:develop
```

The image runs as `nobody:nogroup` unless you set `--user`. It does not read `PUID` or `PGID`. `UMASK` defaults to `022`. Sonarr's own updater is removed, so update by pulling a new image.

| Tag | Contents |
| --- | --- |
| `develop` | Latest build of the `build` branch |
| `develop-<version>` | One build, by Sonarr version |
| `branch-<name>` | Manual build of another branch |

Version tags older than a week are pruned weekly; the most recent ones are kept.

## Builds

- `build.yml` runs weekly, on changes to the `Dockerfile`, `build.yml`, `patches/`, or `root/`, and by hand with a branch name. `build_scheduler.yml` also starts a build when Sonarr publishes a new `develop` version.
- The version number comes from the upstream `develop` release feed; the code comes from the fork's branch.
- A build fails if the branch adds a database migration that `Sonarr/Sonarr` `develop` does not have.
- `versions.yml` writes the packages in the image to `package_versions.txt` after each successful build.
- `trivy.yml` scans the image weekly.

## Patches

`build.yml` applies every file in `patches/` when it builds the `build` branch. Manual builds of other branches skip them.

| Patch | Effect |
| --- | --- |
| `001` | Turns off the server-side notification health check |
| `002` | Turns off the system time health check |
| `003` | Turns off update checks |
| `004` | Turns off Sentry error reporting |
| `005` | Sorts the series index by date added, newest first, as the second sort key |
| `006` | Renames episodes of series tagged `rename` even when "Rename Episodes" is off |
| `007` | Treats `[SubsPlease]` releases as WEB-DL |
