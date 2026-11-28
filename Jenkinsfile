pipeline {
    agent any

    options {
        timeout(time: 1, unit: 'HOURS')
    }

    stages {
        stage('Checkout') {
            steps {
                echo '--- Stage 1: Checkout ---'
                echo "Checking out source code from branch: ${env.BRANCH_NAME ?: 'unknown'}..."
                // checkout scm
            }
        }

        stage('Build') {
            steps {
                echo '--- Stage 2: Build ---'
                echo 'Compiling source code and packaging application artifacts...'
            }
        }

        stage('Test') {
            steps {
                echo '--- Stage 3: Test ---'
                echo 'Running unit and integration tests...'
                echo 'All tests passed successfully.'
            }
        }

        stage('Deploy to Staging') {
            steps {
                echo '--- Stage 4: Deploy to Staging ---'
                echo 'Deploying build artifact to Staging environment...'
                echo 'Staging deployment complete.'
            }
        }

        stage('Production Approval') {
            when {
                // Matches relase/v1.0, relase/v2.1, etc. Skips 'main' and other branches.
                // Note: Change to 'release/v*' if your branch prefix has an 'e'
                branch 'release/v*'
            }
            steps {
                echo '--- Stage 5: Production Approval ---'
                echo "Release branch (${env.BRANCH_NAME}) detected. Waiting for manual Production sign-off..."
                
                timeout(time: 30, unit: 'MINUTES') {
                    input(
                        message: "Approve deployment of ${env.BRANCH_NAME} to Production?",
                        ok: 'Deploy to Prod'
                    )
                }
                echo 'Production deployment approved!'
            }
        }

        stage('Deploy to Production') {
            when {
                // Matches relase/v1.0, relase/v2.1, etc. Skips 'main' and other branches.
                branch 'relase/v*'
            }
            steps {
                echo '--- Stage 6: Deploy to Production ---'
                echo "Deploying ${env.BRANCH_NAME} build artifact to Production environment..."
                echo 'Production deployment completed successfully!'
            }
        }
    }

    post {
        success {
            echo "Pipeline finished successfully for branch: ${env.BRANCH_NAME ?: 'unknown'}."
        }
        aborted {
            echo 'Pipeline aborted: Production deployment was rejected or timed out.'
        }
        failure {
            echo 'Pipeline failed: Check stage logs for errors.'
        }
    }
}
