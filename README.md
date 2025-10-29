
# Healthcare Claims API (Rails 6, Redis, Sidekiq, JWT with Refresh)

[![Deploy](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy)

Simulates healthcare **claim submission → review → settlement**. Shows scalable Ruby backend architecture, Redis caching, Sidekiq jobs, and JWT (access + refresh).

## Endpoints
POST   /signup
POST   /login
POST   /refresh_token
POST   /claims
GET    /claims/:id
PUT    /claims/:id/review    # decision=approved|rejected
PUT    /claims/:id/settle
GET    /health

## Local Setup
bundle install
rails db:create db:migrate db:seed

export JWT_SECRET=dev_access_secret
export REFRESH_SECRET=dev_refresh_secret
export REDIS_URL=redis://localhost:6379/0

redis-server &
bundle exec sidekiq -C config/sidekiq.yml &
rails s

## Swagger / OpenAPI
Open docs/openapi.yml at https://editor.swagger.io/

## Author
Anusha Reddy Kunta
GitHub: https://github.com/anushakunta
LinkedIn: https://www.linkedin.com/in/anusha-reddy-kunta
