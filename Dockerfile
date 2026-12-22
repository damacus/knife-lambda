FROM ruby:3.4-alpine

ENV FUNCTION_DIR="/function"
RUN mkdir ${FUNCTION_DIR}
COPY Gemfile Gemfile.lock ${FUNCTION_DIR}
WORKDIR ${FUNCTION_DIR}
RUN apk add --no-cache bash && apk add --no-cache --virtual .build-deps alpine-sdk cmake linux-headers\
  && bundle install\
  && apk del .build-deps
ENTRYPOINT ["bash"]

# # Install bundler
# RUN gem install bundler
# # Copy function code
#
# COPY app.rb ${FUNCTION_DIR}
# RUN bundle install

# ENTRYPOINT ["/usr/local/bin/aws_lambda_ric"]
# CMD ["app.App::Handler.process"]
