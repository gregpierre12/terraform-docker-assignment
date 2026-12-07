# Automated Infrastructure Validation — Option 4

Terraform deploys Nginx and an Alpine test client on one Docker network.
Nginx serves a read-only bind-mounted page. The test checks that the client
can reach Nginx by its Docker hostname and that the expected page is served.
Teams can use this kind of smoke test to catch routing or configuration errors
after a deployment.

Run from this directory with Docker running:

    terraform init
    terraform fmt
    terraform validate
    terraform plan
    terraform apply
    docker ps
    docker network inspect pierre19-iac-net
    docker exec test-client wget -qO- http://web
    bash test.sh
    echo "Test exit code: $?"
    terraform plan
    terraform destroy

Capture the HTTP test and the second plan before destroying the resources.
