# Use a minimal base image to reduce image size
FROM alpine:3.18

# Install bash to enable the command to work as intended
RUN apk update && apk add bash python3

# Expose port 8080 to the outside world
EXPOSE 8080

# Set the command to run when the container starts
# The while loop ensures the server keeps running
CMD python3 -m http.server 8080
