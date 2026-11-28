pipeline {
    agent any 
     environment {
        IMAGE_NAME = "java-maven-app"
        CONTAINER_NAME = "java-maven-container"
    }

    stages{
        stage('checkout'){
            steps{
                git branch:'main',url:'https://github.com/rohanshinde2004/Docker-Jenkins-Project.git'
            }
        }
        stage('Build'){
            steps{
               sh 'MAVEN_OPTS="-Xmx256m" mvn -B -ntp clean package -DskipTests'
            }
        }
        stage('Build Docker Image'){
            steps{
                sh 'docker build -t java-maven-app:v1 ./src'
            }
        }
        stage('Deploy Container'){
            steps{
                sh 'docker run -d --name java-maven-container -p 8085:8080  java-maven-app:v1'
            }
        }
        stage('Verify Application'){
            steps{
                sh '''
                sleep 10
                curl -f http://localhost:8085/
                '''
            }
        }
    }
    post {
        success{ echo "Java Maven application Deployed Succefully!!"}
        failure{ echo "Java Maven CI/CD Pipeline Failed!!"}
    }
}