FROM serversideup/ansible-core:2.19.11-alpine3.22-python3.13-v2.0.0@sha256:69b2c6f7bd664d546bbe9c3bdfed38a8e67c15ea50833ee2ba88020da0f82628

COPY entrypoint.sh /entrypoint.sh
COPY envsubst.py /usr/local/bin/envsubst
COPY ansible.cfg /etc/ansible/ansible.cfg

RUN chmod +x /entrypoint.sh /usr/local/bin/envsubst

ENTRYPOINT ["/entrypoint.sh"]
