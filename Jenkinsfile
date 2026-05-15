def getVersion() {
    def version = sh(returnStdout: true, script: 'git rev-parse --short HEAD').trim()
    return version
}

pipeline {
    agent any

    environment {
        DOCKER_TAG = getVersion()
    }

    stages {
        stage('Clone Stage') {
            steps {
                git 'https://gitlab.com/jmlhmd/datacamp_docker_angular.git'
            }
        }

        stage('Docker Build') {
            steps {
                sh "docker build -t jmlhmd/angular-app:${DOCKER_TAG} ."
            }
        }

        stage('DockerHub Push') {
            steps {
                withCredentials([string(credentialsId: 'mydockerhubpassword', variable: 'DOCKER_PASSWORD')]) {
                    sh "docker login -u jmlhmd -p ${DOCKER_PASSWORD}"
                }
                sh "docker push jmlhmd/angular-app:${DOCKER_TAG}"
            }
        }
    }
}
