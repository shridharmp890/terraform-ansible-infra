pipeline {
    agent any
    environment {
        AWS_ACCESS_KEY_ID     = credentials('aws-access-key')
        AWS_SECRET_ACCESS_KEY = credentials('aws-secret-key')
    }
    stages {
        stage('Clone') {
            steps {
                git 'https://github.com/shridharmp890/terraform-ansible-infra'
            }
        }
        stage('Terraform Init') {
            steps {
                sh 'cd terraform && terraform init'
            }
        }
        stage('Terraform Plan') {
            steps {
                sh 'cd terraform && terraform plan'
            }
        }
        stage('Terraform Apply') {
            steps {
                sh 'cd terraform && terraform apply -auto-approve'
            }
        }
        stage('Ansible Configure') {
            steps {
                sh 'ansible-playbook -i ansible/inventory.ini ansible/playbook.yml'
            }
        }
    }
    post {
        success {
            echo 'Infrastructure provisioned and configured successfully!'
        }
        failure {
            echo 'Pipeline failed. Running terraform destroy to clean up...'
            sh 'cd terraform && terraform destroy -auto-approve'
        }
    }
}
