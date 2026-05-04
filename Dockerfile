FROM ubuntu

RUN apt-get update && \
apt-get -y install python3 python3-pip vim htop && \
pip3 install flask

COPY app.py /opt/
COPY templates/ /opt/templates/

WORKDIR /opt

ENTRYPOINT FLASK_APP=/opt/app.py flask run --host=0.0.0.0
