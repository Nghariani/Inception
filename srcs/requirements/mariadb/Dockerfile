FROM debian:bookworm

RUN apt update -y && apt upgrade -y 

RUN	apt-get install mariadb-server -y

COPY conf/mariadb.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/mysql_setup.sh /tmp/mysql_setup.sh

RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

ENTRYPOINT ["bash", "/tmp/mysql_setup.sh"]