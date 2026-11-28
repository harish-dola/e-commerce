pipeline {
    agent any

    options {
        // Prevent the pipeline from hanging indefinitely
        timeout(time: 1, unit: 'HOURS')
    }

    stages {
        stage('Checkout') {
            steps {
                echo '--- Stage 1: Checkout ---'
                echo 'Checking out source code from repository...'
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
                echo 'Staging deployment complete. Ready for verification.'
            }
        }

        stage('Production Approval') {
            steps {
                echo '--- Stage 5: Production Approval ---'
                echo 'Pausing pipeline. Waiting for manual sign-off to deploy to Production...'
                
                // Timeout prevents holding up a Jenkins executor if nobody responds
                timeout(time: 30, unit: 'MINUTES') {
                    input(
                        message: 'Approve deployment to Production?',
                        ok: 'Deploy to Prod'
                        // Optional: Restrict approval to specific Jenkins users or groups
                        // submitter: 'admin,release-manager'
                    )
                }
                echo 'Production deployment approved!'
            }
        }

        stage('Deploy to Production') {
            steps {
                echo '--- Stage 6: Deploy to Production ---'
                echo 'Deploying approved build artifact to Production environment...'
                echo 'Production deployment completed successfully!'
            }
        }
    }

    post {
        success {
            echo 'Pipeline finished: Application is live in Production.'
        }
        aborted {
            echo 'Pipeline aborted: Production deployment was rejected or timed out.'
        }
        failure {
            echo 'Pipeline failed: Check stage logs for errors.'
        }
    }
}
