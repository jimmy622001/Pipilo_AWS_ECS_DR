Perfect — here’s a step-by-step implementation plan to get the sample app working with just:


website = frontend


core-api = backend
Goal
Make the two services:
build cleanly
run locally
run in containers
talk to each other through a simple API contract
stay sample-safe and non-confidential

Step 1: define the sample boundary
Decide this now:
website is the public/sample frontend
core-api is the only backend
all other microservices are out of the sample scope
This keeps the architecture simple and avoids accidental dependency creep.

Step 2: remove or ignore extra services
For the sample version:
remove/archive admin-portal
remove/archive demo-service
do not wire new features into them
If you still need them later, they can be restored, but they should not be part of the first working sample.

Step 3: make core-api the sample backend
Keep the backend very small and predictable.
It should provide:
GET /health
GET /api/status
GET /api/sample-items
GET /api/sample-items/{id}
It should:
return fake/sample data only
require no confidential integrations
use environment config for host/port
log requests in a simple, readable format
It should not:
depend on private services
contain business-specific logic
require hidden credentials to start

Step 4: make website call core-api
The frontend should call the backend through one configurable base URL.
It should:
load a base API URL from env
fetch one small data set from core-api
render a simple page with the returned data
show loading and error states
It should not:
hardcode backend URLs
depend on real business data
fail completely if the API is temporarily unavailable

Step 5: standardize local development
Make both services runnable locally in a very boring, predictable way.
For each service:
one command to install dependencies
one command to run locally
one command to build
one command to test if applicable
Also:
document the ports
document the required environment variables
keep sample values in .env.example or equivalent
never require real secrets for the sample

Step 6: standardize container behavior
Both services should behave consistently in Docker.
For both:
consistent port exposure
clear startup command
health check path
logs to stdout/stderr
no dependency on local-only files
For core-api specifically:
expose a health endpoint
return sample JSON quickly
fail fast if config is invalid
For website specifically:
build static/frontend assets cleanly
read API base URL at build or runtime, whichever your stack supports best
render gracefully if the API is unreachable

Step 7: simplify configuration
Keep configuration minimal.
Use environment variables for:
frontend API base URL
service port
runtime mode
sample feature flags if needed
Keep out of code:
credentials
endpoints tied to real systems
secrets
private domain names

Step 8: make the sample visible in docs
Add a short README for the sample app that explains:
what website is
what core-api is
how they talk
how to run locally
how to run in Docker
what sample endpoints exist
This matters because a sample app without docs is still a mystery box.

Step 9: keep AWS deployment simple
If you deploy to AWS/ECS:
core-api
one service
one task definition
one health check
one log group
one set of alarms
website
one service
one task definition or static hosting path
one health check if applicable
one log/monitoring path
Both
tagged with pipilo
environment-specific config via tfvars or safe env injection
no secret leakage
simple scaling rules

Step 10: test the integration
Before calling it done, verify:
core-api starts
website starts
website can call core-api
sample data renders
health checks pass
container startup is clean
no confidential references remain

Recommended order of work
If you want the fastest path, do it in this order:
Strip the repo down to website + core-api
Add a tiny API contract
Wire the frontend to the backend
Make both run locally
Make both run in Docker
Document the sample app
Then deploy through ECS if needed

Definition of done
The sample app is “done” when:
the frontend works
the backend works
the frontend talks to the backend
no secrets are needed
no confidential business meaning remains
the setup is easy to understand and repeat