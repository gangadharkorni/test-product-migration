pipeline {
    agent any
 
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build') {
            steps {
                bat 'mvn clean package -DskipTests'
            }
        }
        stage('Test') {
            steps {
                bat 'mvn test'
            }
        }
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t myapp:latest .'
            }
        }
        stage('Deploy (Print only in local)') {
            steps {
                echo 'Deploy stage would go here'
            }
        }
    }
}
