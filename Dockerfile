FROM apache/superset:latest

USER root
COPY startup.sh /usr/bin/startup.sh
RUN chmod +x /usr/bin/startup.sh

USER superset
CMD ["/usr/bin/startup.sh"]
