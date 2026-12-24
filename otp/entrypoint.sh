#!/bin/bash

create_user() {
    groupadd remote
    useradd -s /bin/bash -d /home/$1 -G remote -m $1
}

add_credential() {
    mv /tmp/otpw /home/$1/.otpw
    chown $1: /home/$1/.otpw
    chmod 600 /home/$1/.otpw

    if [[ (-n "$1") || (-n "$2") ]]; then
        echo "$1:$2" | chpasswd
    fi
}

mkdir /var/run/sshd

create_user $ADMIN
add_credential $ADMIN $ADMIN_PASS

touch /var/log/auth.log
chmod 666 /var/log/auth.log
/usr/sbin/syslog-ng -F &

echo 'Start daemon'
/usr/sbin/sshd -D
