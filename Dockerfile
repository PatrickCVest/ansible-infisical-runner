FROM python:3.11-slim
RUN apt update && apt install git openssh-client jq -y && rm -rf /var/lib/apt/lists/* && \
    pip install --no-cache-dir ansible infisicalsdk && \
    ansible-galaxy collection install infisical.vault -p /usr/share/ansible/collections
WORKDIR /ansible