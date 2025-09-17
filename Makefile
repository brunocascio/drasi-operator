.PHONY: build load kind-create deploy apply-sample clean

IMAGE_NAME=drasi-operator:latest
KIND_CLUSTER_NAME=drasi-operator-dev

build:
	docker build -t $(IMAGE_NAME) .

load: build
	kind load docker-image $(IMAGE_NAME) --name $(KIND_CLUSTER_NAME)

kind-create:
	kind create cluster --name $(KIND_CLUSTER_NAME)

install-drasi:
	drasi env kube
	drasi init

deploy: load
	kubectl apply -f k8s/
	kubectl replace --force -f k8s/30-deployment.yaml

apply-sample:
	kubectl apply --force -f samples/source-postgres.yaml

delete-sample:
	kubectl delete -f samples/source-postgres.yaml

clean:
	kind delete cluster --name $(KIND_CLUSTER_NAME)
