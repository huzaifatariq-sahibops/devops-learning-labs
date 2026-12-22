# Jenkins agents

- The **controller** schedules jobs and stores configuration; **agents** run the builds, so the controller is not overloaded and each environment has its own machine.
- I connected EC2 agents over SSH: Java 17 + Docker installed on the agent, a `jenkins` user with an SSH key, the node added under *Manage Jenkins > Nodes* with a **label** (`dev-agent`, `staging-agent`, `prod-agent`, `docker`).
- Pipelines pick machines by label (`agent { label 'docker' }`, `node('prod-agent') { ... }`).
- Branch to environment mapping is in [Jenkinsfile.multibranch](pipelines/Jenkinsfile.multibranch).
- Set the controller's own executors to 0 so builds only run on agents.
