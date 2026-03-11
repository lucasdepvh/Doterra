#!/bin/bash

cd /raridade
rm -fr /raridade/tmp/*
gem install bundler
bundle update
RAILS_ENV=production 

rails assets:precompile
rails s -b 0.0.0.0 -e production
