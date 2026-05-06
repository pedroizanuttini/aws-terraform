FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       curl \
       unzip \
       jq \
    && TERRAFORM_VERSION=$(curl -sL https://checkpoint-api.hashicorp.com/v1/check/terraform | jq -r .current_version) \
    && curl -fsSL "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" -o /tmp/terraform.zip \
    && unzip /tmp/terraform.zip -d /usr/local/bin \
    && chmod +x /usr/local/bin/terraform \
    && rm -rf /var/lib/apt/lists/* /tmp/* \
    && apt-get purge -y --auto-remove curl unzip jq

WORKDIR /workspace

ENTRYPOINT ["terraform"]