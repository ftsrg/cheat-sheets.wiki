## Install and setup microk8s

``` bash
sudo apt update
sudo apt install snapd --fix-missing
sudo snap install microk8s --classic --channel=1.28
sudo usermod -a -G microk8s $USER
sudo chown -f -R $USER ~/.kube
exit # relogin
```

## Optional step for clustering

head node:
``` bash
microk8s add-node
sudo ufw allow from <worker-ip> # repeat
```

worker nodes:
``` bash
microk8s join <output of add-node>  --worker # rerun add-node for every new node
sudo ufw allow from <head-ip>
```

##  Starting the services

Contents of `runnerdeployment.yml`:
``` yaml
apiVersion: actions.summerwind.dev/v1alpha1
kind: RunnerDeployment
metadata:
  name: <name>
spec:
  replicas: 10
  template:
    spec:
      organization: <org>
```
``` bash
micork8s kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.8.2/cert-manager.yaml

while ! microk8s kubectl apply -f https://github.com/actions/actions-runner-controller/releases/download/v0.27.4/actions-runner-controller.yaml --server-side; do echo "retrying..."; sleep 10; done

microk8s create secret generic controller-manager -n actions-runner-system --from-literal=github_token=<TOKEN> # For TOKEN, see https://docs.github.com/en/actions/hosting-your-own-runners/managing-self-hosted-runners-with-actions-runner-controller/authenticating-to-the-github-api#authenticating-arc-with-a-github-app

while ! minikube kubectl apply -f runnerdeployment.yaml; do echo "retrying..."; sleep 10; done
```