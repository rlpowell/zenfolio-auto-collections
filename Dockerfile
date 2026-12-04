FROM docker.io/library/ruby:3.4

# Needed for image/video handling
RUN apt-get update && apt-get install -y imagemagick ffmpeg findutils vim zsh moreutils make git wget curl

RUN gem install nokogiri -v 1.15.6
RUN gem install parallel

RUN mkdir /src /pics
WORKDIR /src
