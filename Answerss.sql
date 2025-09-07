import os
import requests
from urllib.parse import urlparse

# Prompt the user for an image URL
url = input("Enter the image URL: ")

# Create directory for storing images (Ubuntu principle: organize for sharing)
folder_name = "Fetched_Images"
os.makedirs(folder_name, exist_ok=True)

try:
    # Send request to fetch the image
    response = requests.get(url, timeout=10)
    response.raise_for_status()  # Check for HTTP errors

    # Extract filename from URL (Respect: make use of community resources properly)
    parsed_url = urlparse(url)
    filename = os.path.basename(parsed_url.path)

    # If filename is empty, generate one
    if not filename:
        filename = "downloaded_image.jpg"

    # Full path to save the image
    file_path = os.path.join(folder_name, filename)

    # Save the image in binary mode
    with open(file_path, "wb") as f:
        f.write(response.content)

    print(f"✅ Image successfully downloaded and saved as: {file_path}")

except requests.exceptions.MissingSchema:
    print("❌ Invalid URL. Please provide a valid URL starting with http or https.")

except requests.exceptions.ConnectionError:
    print("❌ Connection failed. Please check your internet connection.")

except requests.exceptions.Timeout:
    print("❌ Request timed out. Please try again later.")

except requests.exceptions.HTTPError as e:
    print(f"❌ HTTP Error: {e}")

except Exception as e:
    print(f"❌ An unexpected error occurred: {e}")
