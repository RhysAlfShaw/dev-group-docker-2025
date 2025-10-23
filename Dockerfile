# base image
FROM python:3.9-slim
# make /app the working dir
WORKDIR /app
# install astropy with the default python3.9 environment
RUN pip install astropy
# move analysis.py and 3C192.fits into /app in the image.
COPY analysis.py .
COPY 3C192.fits .
# this describes what should happend now when the container is run.
ENTRYPOINT ["python", "analysis.py"]