# VPC peering: app VPC and tools VPC

1. VPC A `10.0.0.0/16` (Flask app, private subnet) and VPC B `10.1.0.0/16` (Jenkins). CIDRs must not overlap.
2. Create a peering connection from B to A and accept it.
3. Routes: in A's private route table `10.1.0.0/16 -> pcx-...`; in B's route table `10.0.0.0/16 -> pcx-...`.
4. Security group on the Flask server: allow SSH / 5000 from `10.1.0.0/16` (the Jenkins VPC), nothing from the internet.
5. Tested from the Jenkins server: `curl http://<flask-private-ip>:5000/health` works; the same from my laptop does not.

Peering is not transitive: if A peers with B and B with C, A still cannot reach C.
