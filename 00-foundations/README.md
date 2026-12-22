# 00 Foundations

The ideas everything else builds on, with the commands I use most.

| Topic | Key points |
|---|---|
| Computers, servers, operating systems | CPU, RAM, storage, network card; a server is a computer that answers requests; Linux runs most servers; kernel vs user space |
| Networking | IP addresses (public / private), subnets and CIDR, DNS, ports (22 SSH, 80 HTTP, 443 HTTPS, 3306 MySQL), TCP vs UDP, client-server, HTTP status codes |
| Cloud computing | On-premises vs IaaS / PaaS / SaaS and who manages what in each; regions and Availability Zones; pay as you go |
| Software applications | Frontend, backend and database tiers; APIs and JSON; why apps are split into tiers |
| DevOps and CI/CD | Continuous integration (build and test every change), continuous delivery / deployment, automation over manual steps |
| Virtualization | Hypervisors and virtual machines vs containers (containers share the host kernel, start in seconds) |
| Security and encryption | Symmetric vs asymmetric keys, hashing, TLS for HTTPS, SSH key pairs, least privilege |
| Scripting and programming | Bash for automating the system, Python for tools and apps |
| SDLC | Plan, design, build, test, deploy, maintain; where DevOps fits in every step |
| Git and GitHub | Repositories, commits, branches, merges, pull requests, remotes |

## Git commands I use

```bash
git init / git clone <url>
git status
git add <file> && git commit -m "message"
git log --oneline --graph
git branch feature-x && git switch feature-x
git merge feature-x
git remote add origin <url> && git push -u origin main
git pull --rebase
git restore <file>            # undo local changes to a file
```
