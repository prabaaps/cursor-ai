#!/bin/bash
yum update -y

amazon-linux-extras install -y java-openjdk11
yum install -y tomcat

systemctl enable tomcat
systemctl start tomcat

# Optionally deploy your application WAR here, e.g. from S3 or an artifact store.
