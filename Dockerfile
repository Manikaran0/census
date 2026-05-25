# Use an official Python runtime as a parent image

FROM public.ecr.aws/docker/library/python:3.11-slim
 
# Set the working directory in the container

WORKDIR /app
 
# Update and upgrade packages in the image, and install gcc, g++ and necessary tools for building sqlite

RUN apt-get update && \

    apt-get upgrade -y && \

    apt-get install -y gcc g++ wget build-essential && \

    apt-get install -y curl
 
# Copy the current directory contents into the container at /app

COPY . /app
 
# Copy api_script.sh into the container at /app

COPY entrypoint.sh /app/
 
# Install any needed packages specified in requirements.txt

RUN pip install --no-cache-dir -r requirements.txt
 
# Make port 5005 available to the world outside this containers

EXPOSE 5005
 
# Make api_script.sh executable

RUN chmod +x /app/entrypoint.sh
 
# Run app.py when the container launches

#CMD ["python", "app.py"]
 
# Set the entry point to the shell script#

ENTRYPOINT ["bash","/app/entrypoint.sh"]
 
