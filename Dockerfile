ARG REGISTRY_URL=docker.io

FROM ${REGISTRY_URL}/python:3-alpine

# Copy drasi binary (replace with correct download/URL)
RUN apk --no-cache add bash kubectl && adduser --disabled-password kopf

RUN wget https://raw.githubusercontent.com/drasi-project/drasi-platform/0.6.1/cli/installers/install-drasi-cli.sh -O install-drasi-cli.sh && \
  chmod +x install-drasi-cli.sh && \
  bash install-drasi-cli.sh && \
  rm install-drasi-cli.sh

USER kopf

ENV PATH="/home/kopf/.local/bin:${PATH}"

WORKDIR /app

RUN pip install --user --no-cache-dir kopf==1.38.0

# Copy operator
COPY src/ ./

ENTRYPOINT [ "bash", "entrypoint.sh" ]

CMD ["kopf", "run", "--standalone", "--all-namespaces", "--liveness=http://0.0.0.0:8080/healthz", "handler.py"]
