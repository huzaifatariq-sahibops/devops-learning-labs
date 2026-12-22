// Shared library step: deployContainer(name: 'app-dev', image: 'myuser/app:42', port: '8082:8080')
def call(Map args) {
    sh """
        docker rm -f ${args.name} || true
        docker run -d --name ${args.name} --restart unless-stopped -p ${args.port} ${args.image}
    """
}
