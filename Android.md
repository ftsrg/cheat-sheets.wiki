### Rotate video

You did not [turn your phone 90 degrees](https://www.youtube.com/watch?v=AqHZJe6306k) and what's worse, the 

On a Linux system:

1. Install ffmpeg from <https://launchpad.net/~mc3man/+archive/ubuntu/trusty-media>:

    ```bash
    sudo add-apt-repository ppa:mc3man/trusty-media
    sudo apt-get install ffmpeg    
    ```

1. Transform the video:

    ```bash
    ffmpeg -i in.mp4 -vf "transpose=1" out.mp4
    ```


