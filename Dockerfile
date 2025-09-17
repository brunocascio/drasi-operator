ARG REGISTRY_URL=docker.io

FROM ${REGISTRY_URL}/python:3-alpine

# Copy drasi binary (replace with correct download/URL)
RUN apk --no-cache add bash kubectl && adduser --disabled-password kopf

ARG DRASI_VERSION=0.6.1

RUN wget https://raw.githubusercontent.com/drasi-project/drasi-platform/main/cli/installers/install-drasi-cli.sh -O install-drasi-cli.sh && \
  chmod +x install-drasi-cli.sh && \
  bash install-drasi-cli.sh ${DRASI_VERSION} && \
  rm install-drasi-cli.sh && \
  chown kopf:kopf /usr/local/bin/drasi && \
  drasi version

USER kopf

WORKDIR /app

ENV PATH="/home/kopf/.local/bin:${PATH}"

RUN pip install --user --no-cache-dir kopf==1.38.0

# Copy operator
COPY src/ ./

ENTRYPOINT [ "bash", "entrypoint.sh" ]

CMD ["kopf", "run", "--standalone", "--all-namespaces", "--liveness=http://0.0.0.0:8080/healthz", "handler.py"]
