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

## Tips

### [Running without sudo](http://askubuntu.com/a/477554)

`usermod -aG docker $USER`

### [Remove unused images](http://jimhoskins.com/2013/07/27/remove-untagged-docker-images.html)

`docker rmi -f $(docker images | grep "<none>" | awk "{print \$3}")`

### [Getting into a container](http://askubuntu.com/a/543057)

`docker exec -it $CONTAINER bash`

## Links

* [Tutorial](http://blog.flux7.com/blogs/docker/docker-tutorial-series-part-1-an-introduction)
* [Dockerfile](https://docs.docker.com/articles/dockerfile_best-practices/)
* [Image cache](http://thenewstack.io/understanding-the-docker-cache-for-faster-builds/)
* [Networking](https://docs.docker.com/articles/networking/)