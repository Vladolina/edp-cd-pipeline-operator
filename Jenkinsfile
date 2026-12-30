pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        IMAGE_NAME = 'vladolina/cicd-pipeline'
        DOCKER_PLATFORM = 'linux/amd64'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build application') {
            steps {
                sh 'chmod +x scripts/build.sh scripts/test.sh'
                sh './scripts/build.sh'
            }
        }

        stage('Run tests') {
            steps {
                sh './scripts/test.sh'
            }
        }

        stage('Build Docker image') {
            steps {
                sh '''
                    docker build \
                        --platform="$DOCKER_PLATFORM" \
                        --build-arg TARGETARCH=amd64 \
                        --tag "$IMAGE_NAME:$BUILD_NUMBER" \
                        --tag "$IMAGE_NAME:latest" \
                        .
                '''
            }
        }

        stage('Push Docker image') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub',
                        usernameVariable: 'DOCKERHUB_USERNAME',
                        passwordVariable: 'DOCKERHUB_PASSWORD'
                    )
                ]) {
                    sh '''
                        set -eu
                        trap 'docker logout >/dev/null 2>&1 || true' EXIT
                        echo "$DOCKERHUB_PASSWORD" | docker login \
                            --username "$DOCKERHUB_USERNAME" \
                            --password-stdin
                        docker push "$IMAGE_NAME:$BUILD_NUMBER"
                        docker push "$IMAGE_NAME:latest"
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Pushed both Docker image tags successfully.'
        }
    }
}
