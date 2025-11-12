.PHONY: build load kind-create deploy apply-sample clean

IMAGE_NAME=drasi-operator:latest
KIND_CLUSTER_NAME=drasi-operator-dev

build:
	docker build -t $(IMAGE_NAME) .

load: build
	kind load docker-image $(IMAGE_NAME) --name $(KIND_CLUSTER_NAME)

kind-create:
	kind create cluster --name $(KIND_CLUSTER_NAME)

install-dapr:
	helm repo add dapr https://dapr.github.io/helm-charts/
	helm repo update
	helm upgrade --install dapr dapr/dapr --version 1.16.0  --namespace dapr-system --create-namespace --set global.registry=docker.io/daprio --set dapr_operator.watchInterval=10s

install-drasi:
	kubectl apply -f k8s/drasi/kubernetes-resources.yaml

install-drasi-providers:
	kubectl apply -f k8s/drasi/kubernetes-drasi-resources.yaml

install-drasi-operator: load
	kubectl apply -f k8s/
	kubectl replace --force -f k8s/30-deployment.yaml

apply-sample:
	kubectl apply --force -f samples/

delete-sample:
	kubectl delete -f samples/

clean:
	kind delete cluster --name $(KIND_CLUSTER_NAME)
