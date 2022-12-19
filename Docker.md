## Concepts
* container
* image
* volume

## Docker cannot access networks

* **Problem**: neither DNS resolution, nor ping works
* **Solution**:  check the accepted answer at https://stackoverflow.com/a/23811974/3580502:

  ```
  sudo vim /etc/NetworkManager/NetworkManager.conf
  # comment the "dns=dnsmasq" line
  sudo service network-manager restart
  ```

## Move Docker data folder to a different location

1. Stop the service with `sudo service docker stop`.
1. Create or edit the file `/etc/docker/daemon.json`.
1. Add the following content
   ```json
   { 
      "data-root": "/path/to/new/docker/data/dir" 
   }
   ```
1. Copy the contents `sudo rsync -aP /var/lib/docker/ /path/to/your/docker-data`
1. Restart the service `sudo service docker start`

[The steps are from this article.](https://www.guguweb.com/2019/02/07/how-to-move-docker-data-directory-to-another-location-on-ubuntu/)

## Tips

### Installing Docker on Ubuntu 20.04

As of March 2021, you can install a not-too-ancient version of Docker, 19.03.8, on Ubuntu 20.04 by simply issuing:

```bash
sudo apt install -y docker.io
```

### [Running without sudo](http://askubuntu.com/a/477554)

```bash
sudo gpasswd -a ${USER} docker
```

There are two options: either reboot the machine (which is often impractical/slow on a big machine) or run the following command in each shell session:

```bash
newgrp docker
```

The previous approach was to use `sudo usermod -aG docker $USER` but it required a restart (even with `newgrp`).

### [Remove unused images](http://jimhoskins.com/2013/07/27/remove-untagged-docker-images.html)

```bash
docker rmi -f $(docker images | grep "<none>" | awk '{print $3}')
```

### [Getting into a container](http://askubuntu.com/a/543057)

```bash
docker exec -it $CONTAINER bash
```

### [Get short container ID from inside](https://stackoverflow.com/questions/20995351/how-can-i-get-docker-linux-container-information-from-within-the-container-itsel#comment101196644_38983893)

```bash
echo $HOSTNAME
```

### [Detach from container without stopping it](https://stackoverflow.com/a/25268154) then attach to the same console

- <kbd>Ctrl</kbd>+<kbd>P</kbd>, <kbd>Ctrl</kbd>+<kbd>Q</kbd>
- `docker attach «CONTAINER ID»`

### Save all local Docker images then load

```bash
docker save $(docker images --format "{{.Repository}}:{{.Tag}}" | grep -v "<none>" ; docker images -qa) | pv | zstd -10 -T0 -o docker.zst
zstdcat docker.zst | pv | docker load
```
Change these if needed:
- remove `pv` if showing progress is not needed
- use other compression

### Permissions in mounted volumes

By default, Docker containers running on Linux write to mounted volumes as the `root` user. (Note that this problem does not occur on [Mac OS](https://stackoverflow.com/a/61009413/3580502) due to osxfs remapping the owner in the background.)

The recommended package to use depends on the system running in the container:
* On Debian/Ubuntu, use `gosu`.
* On Alpine Linux, use `su-exec`.

Fedora images can be based on the `gosu/fedora` image.

Using an Alpine Linux setup, both `gosu` and `su-exec` are displayed in [a PR to the LDBC SNB Datagen](https://github.com/ldbc/ldbc_snb_datagen/pull/280/files) (which deprecated the usage of `gosu` in favour of `su-exec`).

For a more comprehensive example, see the [Neo4j Docker container's entrypoint](https://github.com/neo4j/docker-neo4j/blob/17e6c7eb0d202a9e857c4eeb952035ad47a09a41/docker-image-src/4.2/docker-entrypoint.sh#L275-L289).

See also the [Jupyter Docker stack's workaround](https://github.com/jupyter/docker-stacks/blob/7debeb6894d168abf036d619fddb00049c31a43a/base-notebook/fix-permissions).

#### `chown`
Recursive chown might be slow and it blocks others accessing the mounted files while the container is running. In these cases try to avoid it.

Options:
- `sudo chown -R $USER:$USER folder`
- `docker run <image> /bin/chown -R $(stat -c '%u' ..):$(stat -c '%g' ..) .`
  - Pros: no need for sudoer password
  - Instead of the regular `<image>` used in your workflow, you can also use another simple image where the entrypoint has root privileges.

### Podman

If you only have Podman, considering adding a soft symlink (for a global alias) to `/usr/bin/docker` that points to the `podman` binary.

## Debian/Ubuntu 20.04+: `apt install` prompts for timezone information

**Problem:** `apt install` prompts for timezone data and then times out.

```console
debconf: falling back to frontend: Readline
Configuring tzdata
------------------
Please select the geographic area in which you live. Subsequent configuration
questions will narrow this down by presenting a list of cities, representing
the time zones in which they are located.
  1. Africa      4. Australia  7. Atlantic  10. Pacific  13. Etc
  2. America     5. Arctic     8. Europe    11. SystemV
  3. Antarctica  6. Asia       9. Indian    12. US
```

**Solution:**

Add the following environment variable to the Dockerfile:

```bash
ENV DEBIAN_FRONTEND noninteractive
```

**Remark:** This is also listed on the [[Linux]] page but it also commonly occurs in Docker.

## Ubuntu 22.04.2+: `apt` prompts for restarting services

**Problem:** `apt upgrade` and `apt install` may prompt for restarting services, causing it to hang in non-interactive environments.

```console
Scanning processes...
Scanning candidates...
Scanning linux images...

Running kernel seems to be up-to-date.

Restarting services...
```

**Solution:**

Add the following environment variable to the Dockerfile:

```bash
ENV NEEDRESTART_SUSPEND a
```

**Remark:** This is also listed on the [[Linux]] page but it also commonly occurs in Docker.


## Docker Hub

### List all tags

```bash
wget -q https://registry.hub.docker.com/v1/repositories/$REPOSITORY/tags -O - | jq -r '.[].name'
# or
curl -s https://registry.hub.docker.com/v2/repositories/$REPOSITORY/tags?page_size=10000 | jq -r '.results[].name'
```
(sources: [1](https://stackoverflow.com/questions/28320134/how-can-i-list-all-tags-for-a-docker-image-on-a-remote-registry/39454426#comment88461130_39454426), [2](https://stackoverflow.com/a/68612009))

### Check availability of Docker Hub image
<https://github.com/TransformationToolContest/ttc2018liveContest/blob/a10e9f59324d3a7efd1e1b9471078ffa9519a34d/docker/check-docker-hub-tags.sh>

Scheduled cron jobs in GitHub Actions are disabled when no repository activity has occurred in 60 days. Repo admin receives e-mail notification.
([docs](https://docs.github.com/en/actions/managing-workflow-runs/disabling-and-enabling-a-workflow))

### Running Docker images on Apple Silicon (M1, etc.)

For some containers, the user needs to specifically request the ARM64-specific container.

```bash
$ docker run -it --name ubuntu-default ubuntu:20.04 /bin/bash
WARNING: The requested image's platform (linux/amd64) does not match the detected host platform (linux/arm64/v8) and no specific platform was requested
$ docker run -it --platform linux/arm64 --name ubuntu-arm64 ubuntu:20.04 /bin/bash
# runs the ARM64 variant
$ for i in `docker ps --format "{{.Image}}"` ; do docker image inspect $i --format "$i -> {{.Architecture}} : {{.Os}}" ;done
# lists the architecture of the running containers
```

Docker caches whether there is an Arm64 variant available for a given image. So subsequent launches of Ubuntu with the default platform will also launch Arm64 containers.

## Links

* [Tutorial](http://blog.flux7.com/blogs/docker/docker-tutorial-series-part-1-an-introduction)
* [Dockerfile](https://docs.docker.com/articles/dockerfile_best-practices/)
* [Image cache](http://thenewstack.io/understanding-the-docker-cache-for-faster-builds/)
* [Networking](https://docs.docker.com/articles/networking/)
