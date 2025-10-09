pipeline {
    agent any
 
    tools {
        maven 'M3'
    }
 
    stages {
        stage('Build') {
            steps {
             echo "build"
               //bat 'mvn clean package -DskipTests'
            }
        }
 
        stage('Test') {
            steps {
                echo "test"
                  bat 'mvn clean install -DskipTests'
            }
        }
 
        stage('Build Docker Image') {
            steps {
                echo "Building Image"
                //bat 'docker build -t myapp:latest .'
            }
        }
 
        stage('Deploy (Print only in local)') {
            steps {
                echo 'Deploy stage would go here'
            }
        }
    }
}