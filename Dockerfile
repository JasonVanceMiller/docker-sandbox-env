# docker build -t sshd . 
# docker run -dit --rm  -p 443:443 --name sshd_c sshd
# docker kill sshd_c
# localhost:443/wetty

FROM debian:trixie-backports

WORKDIR /app

RUN apt update
# ssdh
RUN apt install ssh -y

# wetty deps
RUN apt install nodejs -y
RUN apt install npm -y

RUN apt install python3 -y
# Needed for dist utils to install wetty
RUN apt install pip -y
RUN pip install --break-system-packages setuptools

# wetty 
RUN npm -g i wetty@2.6.0

# vim for testing the terminal quality
RUN apt install vim -y 

# setting up the user
RUN useradd -m user
RUN echo "password" | passwd user --stdin

# sshd detaches itself

# http version
cmd /usr/sbin/sshd && wetty --ssh-host=localhost --ssh-port=22 -p 443

# # uncomment if you want to make a self signed cert and serve over https instead of http
# RUN apt install openssl 
# RUN openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -sha256 -days 3650 -nodes -subj "/C=XX/ST=StateName/L=CityName/O=CompanyName/OU=CompanySectionName/CN=CommonNameOrHostname"
# CMD /usr/sbin/sshd && wetty --ssl-key key.pem --ssl-cert cert.pem --ssh-host=localhost --ssh-port=22 -p 443
