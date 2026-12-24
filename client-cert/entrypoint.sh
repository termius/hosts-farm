#!/bin/bash

create_user() {
    groupadd remote
    useradd -s /bin/bash -d /home/$1 -G remote -m $1
    passwd -d $1
}

mkdir /var/run/sshd

create_user $ADMIN

touch /var/log/auth.log
chmod 666 /var/log/auth.log

/usr/sbin/syslog-ng -F &

echo 'Start daemon'
/usr/sbin/sshd -D
