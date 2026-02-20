# cmatrix-web

Run `cmatrix` in a browser using `xterm + Xvfb + x11vnc + noVNC`.

## Build and push to MicroK8s registry

```bash
docker build -t localhost:32000/cmatrix:novnc1 .
docker push localhost:32000/cmatrix:novnc1
```

## Deploy with microk8s kubectl

From `/home/dwetmore/git/argocd-apps`:

```bash
microk8s kubectl -n default set image deployment/cmatrix cmatrix=localhost:32000/cmatrix:novnc1
microk8s kubectl -n default rollout status deployment/cmatrix
microk8s kubectl -n default get svc cmatrix
```

Open:

```bash
http://172.17.93.185:30081/vnc.html
```
