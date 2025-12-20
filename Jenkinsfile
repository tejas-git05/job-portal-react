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

        stage('Install Dependencies') {
            steps {
                bat 'npm install'
            }
        }

        stage('Build React App') {
            steps {
                bat '''
                    set VITE_CLERK_PUBLISHABLE_KEY=%VITE_CLERK_PUBLISHABLE_KEY%
                    set VITE_SUPABASE_URL=%VITE_SUPABASE_URL%
                    set VITE_SUPABASE_ANON_KEY=%VITE_SUPABASE_ANON_KEY%
                    npm run build
                '''
            }
        }

        stage('Docker Build') {
            steps {
                bat 'docker build -t job-portal-react .'
            }
        }

        stage('Run Container Test') {
            steps {
                bat '''
                docker rm -f job-portal-test || exit 0
                docker run -d --name job-portal-test -p 8085:80 job-portal-react
                '''
            }
        }
    }

    post {
        success {
            echo '✅ CI Pipeline executed successfully'
        }
        failure {
            echo '❌ CI Pipeline failed'
        }
    }
}
