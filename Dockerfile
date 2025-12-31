# Base our image on an official, minimal image of our preferred Ruby
FROM ruby:3.3-alpine

# Install essential Linux packages
# build-base: for compiling gems
# postgresql-dev: for pg gem
# tzdata: for timezone
# file: useful for file type detection
# imagemagick: for image processing
# git: for bundle install from git sources
# gcompat: sometimes needed for compatibility
RUN apk update && apk upgrade && \
    apk add --no-cache build-base postgresql-dev postgresql-client tzdata file imagemagick git gcompat

# Define where our application will live inside the image
ENV RAILS_ROOT /pixnyannyan

# Create application home
RUN mkdir -p $RAILS_ROOT/tmp/pids

# Set our working directory inside the image
WORKDIR $RAILS_ROOT

# Use the Gemfiles as Docker cache markers.
COPY Gemfile Gemfile
COPY Gemfile.lock Gemfile.lock

# Install bundler and gems
RUN gem install bundler
RUN bundle install

# Copy the Rails application into place
COPY . .

# Expose port
EXPOSE 3000

# Define the script we want run once the container boots
CMD ["./app_cmd.sh"]
