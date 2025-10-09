pipeline {
    agent any
    tools {
        maven 'M3'
    }
    stages {
        stage('Build') {
            steps {
                bat '"${tool "M3"}\\bin\\mvn" clean package -DskipTests'
            }
        }
        stage('Test') {
            steps {
                bat '"${tool "M3"}\\bin\\mvn" test'
            }
        }
        stage('Build Docker Image') {
            steps {
                // docker build commands
            }
        }
        stage('Deploy (Print only in local)') {
            steps {
                echo 'Deploying...'
            }
        }
    }
}
