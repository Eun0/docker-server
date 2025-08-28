# docker-server


### 실행
```
docker run -dit --gpus all -v $SRC:$TRG --network host --ipc host --shm-size 1T --privileged --name server_eun server_eun /usr/sbin/sshd -D -p 322
```
