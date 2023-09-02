This guide uses [ARC](https://github.com/actions/actions-runner-controller/) for self-hosted runners, using microk8s. 

``` sh
# all nodes:
sudo apt update
sudo apt install snapd --fix-missing
sudo snap install microk8s --classic --channel=1.28
sudo usermod -a -G microk8s $USER
sudo chown -f -R $USER ~/.kube
exit # relogin

# head node:
microk8s add-node
sudo ufw allow from <worker-ip> # repeat

# worker nodes:
microk8s join <output of add-node>  --worker
sudo ufw allow from <head-ip>


# head node:
micork8s kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.8.2/cert-manager.yaml

while ! microk8s kubectl apply -f https://github.com/actions/actions-runner-controller/releases/download/v0.27.4/actions-runner-controller.yaml --server-side; do echo "retrying..."; sleep 10; done

microk8s create secret generic controller-manager -n actions-runner-system --from-literal=github_token=<TOKEN>

while ! minikube kubectl apply -f runnerdeployment.yaml; do echo "retrying..."; sleep 10; done
```

Example runnerdeployment.yaml:

```yml
apiVersion: actions.summerwind.dev/v1alpha1
kind: RunnerDeployment
metadata:
  name: <NAME-PREFIX>
spec:
  replicas: 20
  template:
    spec:
      organization: <org>
      resources:
        limits:
          cpu: "1.0"
          memory: "2Gi"
        requests:
          cpu: "1.0"
          memory: "2Gi"
```

It is important that the token above has all repo and admin:org privileges.