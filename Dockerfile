# Step 1: Updated to match your VM's Python version
FROM python:3.14-slim

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy the requirements file into the container
COPY requirements.txt .

# Step 4: Install the Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy the rest of our application code into the container
COPY app.py .

# Step 6: Tell Docker which port the container should expose
EXPOSE 5001

# Step 7: Define the command to run our app when the container starts
CMD ["python", "app.py"]