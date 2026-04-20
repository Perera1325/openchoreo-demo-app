FROM ballerina/ballerina:2201.8.0
USER root
COPY . /home/ballerina
RUN chown -R ballerina:ballerina /home/ballerina
USER ballerina
RUN bal build
EXPOSE 8080
CMD ["bal", "run", "target/bin/devops_demo.jar"]
