ARG REGISTRY_URL=docker.io

FROM ${REGISTRY_URL}/python:3-slim

# Copy drasi binary (replace with correct download/URL)
RUN apt-get update && apt-get install -y bash wget curl && \
  curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
  chmod +x kubectl && mv kubectl /usr/local/bin/ && \
  adduser --disabled-password --gecos '' kopf && \
  apt-get clean && rm -rf /var/lib/apt/lists/*

ARG DRASI_VERSION=0.6.1

RUN wget https://raw.githubusercontent.com/drasi-project/drasi-platform/main/cli/installers/install-drasi-cli.sh -O install-drasi-cli.sh && \
  chmod +x install-drasi-cli.sh && \
  bash install-drasi-cli.sh ${DRASI_VERSION} && \
  rm install-drasi-cli.sh

USER kopf

WORKDIR /app

ENV PATH="/home/kopf/.local/bin:${PATH}"

RUN pip install --user --no-cache-dir kopf==1.38.0

# Copy operator
COPY src/ ./

ENTRYPOINT [ "bash", "entrypoint.sh" ]

CMD ["kopf", "run", "--standalone", "--all-namespaces", "--liveness=http://0.0.0.0:8080/healthz", "handler.py"]
