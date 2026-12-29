pipeline {
  agent {
    kubernetes {
      yaml '''
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: kaniko
    image: gcr.io/kaniko-project/executor:debug
    command: ["/busybox/cat"]
    tty: true
    volumeMounts:
    - name: aws-secret
      mountPath: /root/.aws
  - name: git
    image: alpine/git:latest
    command: ["cat"]
    tty: true
  volumes:
  - name: aws-secret
    secret:
      secretName: aws-credentials
'''
    }
  }

  environment {
    AWS_REGION   = "us-west-2"
    ECR_REGISTRY = "294838217019.dkr.ecr.us-west-2.amazonaws.com"
    ECR_REPO     = "lesson-8-9-django-ecr"
    IMAGE_TAG    = "${env.BUILD_NUMBER}"
  }

  stages {
    stage('Build & Push with Kaniko') {
      steps {
        container('kaniko') {
          sh '''
            /kaniko/executor \
              --context=${WORKSPACE} \
              --dockerfile=${WORKSPACE}/Dockerfile \
              --destination=${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}
          '''
        }
      }
    }

    stage('Update Helm Chart Tag & Git Push') {
      steps {
        container('git') {
          withCredentials([usernamePassword(credentialsId: 'github-creds', usernameVariable: 'GIT_USER', passwordVariable: 'GIT_TOKEN')]) {
            sh '''
              git config user.email "jenkins@example.com"
              git config user.name "Jenkins CI"
              sed -i "s/tag: .*/tag: \\"${IMAGE_TAG}\\"/" charts/django-app/values.yaml
              git add charts/django-app/values.yaml
              git commit -m "chore: update image tag to ${IMAGE_TAG}"
              git push https://${GIT_USER}:${GIT_TOKEN}@github.com/lassandra85/devops-homeworks.git HEAD:lesson-8-9
            '''
          }
        }
      }
    }
  }
}
