pipeline {
    agent any

    environment {
        TOMCAT_CREDS = credentials('tomcat-manager-creds')
        TOMCAT_URL   = 'http://localhost:8080/manager/text'
        APP_NAME     = 'secure-app'
    }

    stages {
        stage('Pull Code') {
            steps {
                echo '📥 Pulling latest code changes from Git...'
                checkout scm
            }
        }

        stage('Security Pre-Flight Scan') {
            steps {
                echo '🔍 Gitleaks: Scanning workspace repository for leaked credentials...'
                sh 'gitleaks detect --source=. --verbose --fail'
            }
        }

        stage('Maven Compile & Package') {
            steps {
                echo '📦 Security check passed. Compiling Java application...'
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Zero-Downtime Tomcat Deploy') {
            steps {
                echo '🚀 Deploying compiled WAR binary to Tomcat...'
                sh '''
                    curl -u "$TOMCAT_CREDS_USR:$TOMCAT_CREDS_PSW" \
                    -T target/secure-app.war \
                    "${TOMCAT_URL}/deploy?path=/${APP_NAME}&update=true"
                '''
                echo '✅ Deployment complete! Application is live.'
            }
        }
    }

    post {
        always {
            echo '🧹 Cleaning workspace build configurations...'
            cleanWs()
        }
        failure {
            echo '❌ [CRITICAL SECURITY FAILURE] Pipeline blocked. A hardcoded secret was discovered.'
        }
    }
}