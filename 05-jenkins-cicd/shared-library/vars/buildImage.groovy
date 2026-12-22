// Shared library step: buildImage(repo: 'myuser/app', tag: env.BUILD_NUMBER)
def call(Map args) {
    sh "docker build -t ${args.repo}:${args.tag} ${args.context ?: '.'}"
}
