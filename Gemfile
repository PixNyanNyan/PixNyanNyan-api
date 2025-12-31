source 'https://rubygems.org'

git_source(:github) do |repo_name|
  repo_name = "#{repo_name}/#{repo_name}" unless repo_name.include?("/")
  "https://github.com/#{repo_name}.git"
end

# Rails 8.1.1
gem 'rails', '~> 8.0.1'

# Use pg as the database for Active Record
gem 'pg', '~> 1.1'

# Use Puma as the app server
gem 'puma', '~> 6.0'

# Serializer for JSON API (ActiveModelSerializers is not actively maintained, but we keep it for now or replace if broken.
# 0.10.x is old. Let's try to update to latest or use a fork if needed, but 0.10.13 is latest stable from 2022)
gem 'active_model_serializers', '~> 0.10.13'

# Active Storage dependencies (replaces Paperclip)
gem 'image_processing', '~> 1.2'

# Prevent bot
gem 'recaptcha'

# Account management
gem 'devise', '~> 4.9'

# Cryptography
gem 'rbnacl', '~> 7.1'
gem 'jwt'

# Error handling
gem 'rambulance'

# Request throttling
gem 'rack-attack'

# Use Redis for ActionCable and cache_store
gem 'redis', '>= 4.0'

# JSON encoder
gem 'oj'

# Authentication
gem 'bcrypt', '~> 3.1.7'

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS)
gem 'rack-cors'

# Bootsnap
gem 'bootsnap', require: false

group :development, :test do
  gem 'debug', platforms: %i[ mri mingw x64_mingw ]
  gem 'dotenv-rails'
  gem 'rspec-rails', '~> 6.0'
end

group :development do
  gem 'listen', '~> 3.0'
  gem 'spring'
  gem 'spring-watcher-listen', '~> 2.0.0'
end

group :test do
  gem 'simplecov', require: false
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]
