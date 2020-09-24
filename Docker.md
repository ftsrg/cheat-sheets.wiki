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

1. Stop the service with `sudo service docker stop` 
1. Create a file if it does not exist under `/etc/docker/daemon.json`. 
1. Add the following content
   ```json
   { 
      "data-root": "/path/to/new/docker/data/dir" 
   }
   ```
1. [Prior to Docker 17](https://medium.com/developer-space/how-to-change-docker-data-folder-configuration-33d372669056), `graph` should be used instead of `data-root`.
1. Copy the contents `sudo rsync -aP /var/lib/docker/ /path/to/your/docker-data`
1. Restart the service `sudo service docker start`

[The steps are from this article.](https://www.guguweb.com/2019/02/07/how-to-move-docker-data-directory-to-another-location-on-ubuntu/)

## Tips

### [Running without sudo](http://askubuntu.com/a/477554)

```
sudo gpasswd -a $USER docker
newgrp docker
```

The previous approach was to use `sudo usermod -aG docker $USER` but it required a restart (even with `newgrp`).

### [Remove unused images](http://jimhoskins.com/2013/07/27/remove-untagged-docker-images.html)

```
docker rmi -f $(docker images | grep "<none>" | awk '{print $3}')
```

### [Getting into a container](http://askubuntu.com/a/543057)

```
docker exec -it $CONTAINER bash
```

### [Get short container ID from inside](https://stackoverflow.com/questions/20995351/how-can-i-get-docker-linux-container-information-from-within-the-container-itsel#comment101196644_38983893)

```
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

## Links

* [Tutorial](http://blog.flux7.com/blogs/docker/docker-tutorial-series-part-1-an-introduction)
* [Dockerfile](https://docs.docker.com/articles/dockerfile_best-practices/)
* [Image cache](http://thenewstack.io/understanding-the-docker-cache-for-faster-builds/)
* [Networking](https://docs.docker.com/articles/networking/)