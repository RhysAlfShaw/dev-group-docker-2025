
## Two ways to run this.

manually build and the run the container

build: 
    docker build -t astro-analysis:1.0 .  
run:
    docker run astro-analysis:1.0 3C192.fits

Use docker compose to create the service.
``` docker compose up```
``` docker compose up -d ```
``` docker exec -it <cintainer-name> bash ```
``` docker compose down ```