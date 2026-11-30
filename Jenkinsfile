
pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'dhanyasathasivam/trend-app'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
                echo 'GitHub repository checked out successfully'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $DOCKER_IMAGE:$BUILD_NUMBER .'
                sh 'docker tag $DOCKER_IMAGE:$BUILD_NUMBER $DOCKER_IMAGE:latest'
            }
        }

        stage('Login to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'trend-dockerhub',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_TOKEN'
                )]) {
                    sh '''
                        echo "$DOCKER_TOKEN" | docker login \
                        -u "$DOCKER_USER" --password-stdin
                    '''
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                sh 'docker push $DOCKER_IMAGE:$BUILD_NUMBER'
                sh 'docker push $DOCKER_IMAGE:latest'
            }
        }
	
	stage('Deploy to EKS') {
    	     steps {
        	sh '''
            	kubectl set image deployment/trend-app \
            	trend-app=$DOCKER_IMAGE:$BUILD_NUMBER \
            	--namespace default

            	kubectl rollout status deployment/trend-app \
                --namespace default \
                --timeout=180s
                '''
              }
         }

    }

    post {
        success {
            echo 'Trend application Docker image pushed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the Jenkins console output.'
        }
        always {
            sh 'docker logout || true'
        }
    }
}
