pipeline {
    agent any
    tools {
        maven 'M3'  // Your Maven tool name configured in Jenkins
        jdk 'JDK21'  // Your JDK tool name configured in Jenkins
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Test') {
            steps {
                // Run tests using Maven
                bat '"${tool "M3"}\\bin\\mvn" test'
            }
        }
    }
    post {
        success {
            echo 'Tests succeeded.'
        }
        failure {
            echo 'Tests failed!'
        }
    }
}
