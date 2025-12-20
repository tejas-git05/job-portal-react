pipeline {
    agent any

    tools {
        nodejs 'node20'
    }

    environment {
        VITE_CLERK_PUBLISHABLE_KEY = credentials('VITE_CLERK_PUBLISHABLE_KEY')
        VITE_SUPABASE_URL          = credentials('VITE_SUPABASE_URL')
        VITE_SUPABASE_ANON_KEY     = credentials('VITE_SUPABASE_ANON_KEY')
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
