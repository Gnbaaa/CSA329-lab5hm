FROM python:3.12-slim

# Update package lists and install basic tools
RUN apt update && apt -y install vim

# Install Python packages
RUN python -m pip install DateTime

# Copy your test scripts
COPY ./test/test.py /home

# Set the default command
CMD ["python", "/home/test.py"]