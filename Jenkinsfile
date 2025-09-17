pipeline {
  agent any

  environment {
    DOCKER_IMAGE = "solutions/drasi/operator"
  }

  options {
    disableConcurrentBuilds(abortPrevious: true)
  }
  
  stages {
    stage('Build & Push') {
      steps {
        script {
          env.APP_VERSION = sh(script: "cat VERSION.txt", returnStdout: true).trim()
          env.IMAGE_NAME = "${DOCKER_IMAGE}:${APP_VERSION}"
        }

        sh "docker build --build-arg REGISTRY_URL=${NEXUS_PROXY} -t ${IMAGE_NAME} ."

        script {
          if (env.BRANCH_NAME == 'master') {
            env.IMAGE_URI = "${NEXUS_REGISTRY_PERMANENT}/${IMAGE_NAME}"
          } else {
            env.IMAGE_URI = "${NEXUS_REGISTRY}/${IMAGE_NAME}-${GIT_COMMIT}"
          }
        }

        sh "docker tag ${IMAGE_NAME} ${IMAGE_URI}"

        sh "docker push ${IMAGE_URI}"
      }
    }
  }
}