FROM python:3.11-slim
RUN apt update && apt install git openssh-client jq -y && rm -rf /var/lib/apt/lists/* && pip install \
    --no-cache-dir ansible && ansible-galaxy collection install infisical.vault && pip install infisicalsdk
WORKDIR /ansible
ENV ANSIBLE_HOME=/ansible