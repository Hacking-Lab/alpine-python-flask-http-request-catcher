FROM hackinglab/alpine-python-flask-hl:latest@sha256:a09e2a438aed8db08b0b95eda2628f7e1c20f101021acc00154a0f41fa9b61ab
LABEL maintainer="Ivan Buetler <ivan.buetler@hacking-lab.com>"

# Add the files
ADD root /

WORKDIR /opt/app
RUN pip install --no-index -r requirements.txt && pip check && chown flask:flask /opt/app

# Expose the ports for Flask app
EXPOSE 8080
