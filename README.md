# cmatrix-web

## What it is
A containerized browser-accessible `cmatrix` workload that uses Xvfb, x11vnc, and noVNC.

## What it does
- Runs `cmatrix` inside an X11 virtual display.
- Exposes the session through VNC and websockify.
- Makes terminal graphics reachable in a browser at `/vnc.html`.

## Why it matters
It shows how to package and serve graphical Linux workloads in Kubernetes without requiring local desktop/X11 setup.

## Build and push to MicroK8s registry

```bash
docker build -t localhost:32000/cmatrix:novnc2 .
docker push localhost:32000/cmatrix:novnc2
```

## Deploy with microk8s kubectl

From `/home/dwetmore/git/argocd-apps`:

```bash
microk8s kubectl -n default set image deployment/cmatrix cmatrix=localhost:32000/cmatrix:novnc2
microk8s kubectl -n default rollout status deployment/cmatrix
microk8s kubectl -n default get svc cmatrix
```

Open:

```bash
http://172.17.93.185:30081/vnc.html
```
