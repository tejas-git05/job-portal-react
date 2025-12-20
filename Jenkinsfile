pipeline {
    agent any

    tools {
        nodejs 'node20'
    }

    environment {
        VITE_CLERK_PUBLISHABLE_KEY = credentials('pk_test_cmVzb2x2ZWQtZG9iZXJtYW4tODEuY2xlcmsuYWNjb3VudHMuZGV2JA')
        VITE_SUPABASE_URL = credentials('https://wdscuyctbnhqofrypqcn.supabase.co')
        VITE_SUPABASE_ANON_KEY = credentials('eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Indkc2N1eWN0Ym5ocW9mcnlwcWNuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI4OTU5MDksImV4cCI6MjA3ODQ3MTkwOX0.9A27Jpj_zXG27Cer2vAyqoW6e9in_ktt5vjxscTCztU')
    }

    stages {

        stage('Checkout Code') {
            steps {
                git 'https://github.com/tejas-shewale/job-portal-react.git'
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }

        stage('Build React App') {
            steps {
                sh 'npm run build'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t job-portal-react .'
            }
        }

        stage('Run Container Test') {
            steps {
                sh '''
                docker rm -f job-portal-test || true
                docker run -d --name job-portal-test -p 8081:80 job-portal-react
                '''
            }
        }
    }

    post {
        success {
            echo 'CI Pipeline Successful'
        }
        failure {
            echo 'Pipeline Failed'
        }
    }
}
