## Concepts
* container
* image
* volume

## Tips

### Remove unused images

`docker rmi -f $(docker images | grep "<none>" | awk "{print \$3}")`

## Links
* [Tutorial](http://blog.flux7.com/blogs/docker/docker-tutorial-series-part-1-an-introduction)
* [Dockerfile](https://docs.docker.com/articles/dockerfile_best-practices/)
* [Image cache](http://thenewstack.io/understanding-the-docker-cache-for-faster-builds/)
* [Networking](https://docs.docker.com/articles/networking/)
* [Running without sudo](http://askubuntu.com/a/477554)
* [Getting into a container](http://askubuntu.com/a/543057)