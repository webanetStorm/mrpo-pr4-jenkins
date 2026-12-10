pipeline {
    agent any

    options {
        skipDefaultCheckout()
    }

    stages {
        stage('Preparation') {
            steps {
                checkout scm
                sh 'git rev-parse HEAD'
            }
        }
        stage('Build') {
            steps {
                sh '''
                    rm -rf build
                    mkdir build
                    cp index.html styles.css build/
                '''
            }
        }
        stage('Test') {
            steps {
                sh 'sh test.sh'
            }
        }
        stage('Package') {
            steps {
                sh 'tar -czf mrpo-pr4-site.tar.gz -C build index.html styles.css'
                archiveArtifacts artifacts: 'mrpo-pr4-site.tar.gz', fingerprint: true
            }
        }
    }

    post {
        success {
            echo 'Build, tests and artifact archival completed.'
        }
        failure {
            echo 'Pipeline failed. See Console Output for the failed stage.'
        }
    }
}
