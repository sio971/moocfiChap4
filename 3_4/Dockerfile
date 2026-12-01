FROM docker:latest

# Use /usr/src/app as our workdir. The following instructions will be executes in this location
WORKDIR /usr/src/app


ENV DOCKER_USER="chrisbb971"
ENV DOCKER_PWD=chap4moocfi


# copy the builder.sh file from this directory to /usr/src/app creating /usr/src/app/hello.sh

COPY builder.sh .


# alternatively if we skipped chmod earlier, we can add execution permissons during the build

RUN chmod +x builder.sh


# when running docker run the command will be ./builder.sh
ENTRYPOINT ["./builder.sh"]

