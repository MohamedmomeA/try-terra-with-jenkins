
pipeline {
    agent any

    environment {
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform version'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform-vpc') {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Format & Validate') {
            steps {
                dir('terraform-vpc') {
                    sh 'terraform fmt -check'
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform-vpc') {
                    withCredentials([
                        usernamePassword(
                            credentialsId: 'aws-credential',
                            usernameVariable: 'AWS_ACCESS_KEY_ID',
                            passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                        )
                    ]) {
                        sh 'terraform plan -out=tfplan'
                    }
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform-vpc') {
                    withCredentials([
                        usernamePassword(
                            credentialsId: 'aws-credential',
                            usernameVariable: 'AWS_ACCESS_KEY_ID',
                            passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                        )
                    ]) {
                        sh 'terraform apply -auto-approve tfplan'
                    }
                }
            }
        }

        stage('Show Outputs') {
            steps {
                dir('terraform-vpc') {
                    sh 'terraform output'
                }
            }
        }
    }
}
