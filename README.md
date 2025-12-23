# LicenseGuard (UI)

LicenseGuard is designed to help you easily understand the software licenses of your project's dependencies.

Here's what it offers:

- **Effortless License Checking**: Simply provide your project's `requirements.txt`, and LicenseGuard will analyze it for you.
- **Clear License Identification**: The system identifies the software licenses associated with your dependencies.
- **Understandable Reports**: Receive a straightforward report detailing the licenses found, any potential licensing conflicts, and potential next steps for license compliance.

LicenseGuard simplifies the process of checking software licenses, giving you a quick and clear picture of your project's licensing landscape.

---

## Quickstart

The fastest and easiest way to get this running on your machine is to use Docker.

### Requirements

In short:

- have Docker Desktop/Engine installed on your local machine
- have [the backend](https://github.com/cassiama/LicenseGuard-API), [AI agent](https://github.com/cassiama/LicenseGuard-AI), and [MCP server](https://github.com/cassiama/LicenseGuard-MCP) all running and accessible
- environment variables for [the backend API server](https://github.com/cassiama/LicenseGuard-API) and [the AI agent API server](https://github.com/cassiama/LicenseGuard-AI) (see below)

Make sure you have Docker Desktop (or Docker Engine) installed on your machine. If you don't, download it from [Docker's website](https://docs.docker.com/get-started/get-docker/).

Our application expects [the backend](https://github.com/cassiama/LicenseGuard-API), [AI agent](https://github.com/cassiama/LicenseGuard-AI), and [MCP server](https://github.com/cassiama/LicenseGuard-MCP) to be running and accessible by it. The frontend is the thing that sits on top of everything else, so you need to follow the instructions for getting all of those running before you try out the frontend.

#### Environment Variables

Due to the way that Vite (what was used to build this frontend) works, it is not really possible to change the environment variables when you run the Docker image.
> NOTE: See the [Building section](#building) to see instructions on how to change this.

Regardless, we'll explain which environment variables are "required" to run the application. Realistically, as long as you're running the backend and AI agent on the right defaults, you'll be fine.

- `VITE_API_HOST`: refers to the host that your backend API server is running on. Your host should be a HTTP/HTTPS domain (e.g. `http://localhost`). But you should probably just choose `http://localhost` since that's the default host for the backend API.
- `VITE_API_PORT`: refers to the port number that your MCP server is running on. Your port should be a number from 0 to 65535 (16-bit number) that **doesn't** conflict with a port already in use on the computer. But you should probably just choose `3000` since that's the default port number for the backend API.
- `VITE_AI_AGENT_HOST`: refers to the host that your AI agent microservice is running on. Your host should be a HTTP/HTTPS domain (e.g. `http://localhost`). But you should probably just choose `http://localhost` since that's the default host for the AI agent microservice.
- `VITE_AI_AGENT_PORT`: refers to the port number that your MCP server is running on. Your port should be a number from 0 to 65535 (16-bit number) that **doesn't** conflict with a port already in use on the computer. But you should probably just choose `8080` since that's the default port number for the AI agent microservice.

## Usage

For the purposes of this guide, we're going to assume that you want to pull the image from Docker Hub. However, you can also download the image from the GitHub Container Registry (GHCR) instead if you'd like.

### Downloading the Docker Image

Run the following command to download the image from Docker Hub on your machine:

```bash
docker pull licenseguard/license-guard:ai-latest
```

> NOTE: If you want a specific version, then pull the `licenseguard/license-guard:ai-v{x.y.z}` image instead (`x.y.z` refers to the [semantic verisoning number](https://semver.org/)).

> NOTE: For those who prefer GHCR, replace any reference to `licenseguard/license-guard` with `ghcr.io/cassiama/license-guard` for any of the commands below, and you'll be good. 👍🏿

### Running the Docker Image

Run the server by running the following command: `docker run -p 80:80 licenseguard/license-guard:ui-latest` in the terminal.

You can access the server at `http://localhost:80`.

## Building

Is the frontend hanging when you try to register/login an user? Is it hanging when you try to generate a license compliance report? This might because the URLs for the backend server or the AI agent microservice are pointing to something **OTHER** than the defaults.

LicenseGuard is intended to be a tool for developers, so it's expected that you would be running this on your local machine and not deploying it. However, if you *would* like to deploy it (e.g., you want to use it in a homelab or your own personal website), then you should know that the environment variables are ***baked into the Docker image***, so you cannot change them at runtime. This is a consequence of how Vite works.

The only want to set the environment variables to your liking to change them at **build-time**. Thankfully, this is fairly easy to do by running the following command:
`docker build --build-arg VITE_API_HOST=[value] --build-arg VITE_API_PORT=[value] --build-arg VITE_AI_AGENT_HOST=[value] --build-arg VITE_AI_AGENT_PORT=[value] -t licenseguard/license-guard:ui-v{x.y.z}`

Doing this will overwrite the defaults in the published Docker image.
