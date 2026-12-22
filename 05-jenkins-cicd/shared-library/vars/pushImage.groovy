// Shared library step: pushImage(repo: 'myuser/app', tag: '42', credentialsId: 'dockerhub')
def call(Map args) {
    withCredentials([usernamePassword(credentialsId: args.credentialsId,
            usernameVariable: 'REG_USER', passwordVariable: 'REG_TOKEN')]) {
        sh 'echo "$REG_TOKEN" | docker login -u "$REG_USER" --password-stdin'
        sh "docker push ${args.repo}:${args.tag}"
    }
}
