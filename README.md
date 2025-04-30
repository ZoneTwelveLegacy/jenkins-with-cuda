# Jenkins on NVIDIA CUDA 12.4.1 (Ubuntu 22.04) Docker Image

This repository provides a Dockerfile to run [Jenkins](https://jenkins.io/) on top of the official [NVIDIA CUDA 12.4.1 development image](https://hub.docker.com/r/nvidia/cuda), based on Ubuntu 22.04. This setup is ideal for CI/CD pipelines that require GPU acceleration, such as machine learning, deep learning, or scientific computing workflows.

## Features

- **Jenkins 2.426.1** installed via official WAR file
- **CUDA 12.4.1** development libraries and tools
- **OpenJDK 11** for Jenkins compatibility
- Runs Jenkins as a non-root user for improved security
- Exposes ports **8080** (web UI) and **50000** (agent connections)
- Persistent Jenkins data via Docker volume
- Ready for GPU workloads (`--gpus all` support)

---

## Getting Started

### 1. Build the Docker Image

Clone this repository and build the image:

```bash
docker build -t jenkins-cuda .
```

### 2. Run the Container

Run Jenkins with GPU support and persistent data:

```bash
docker run -d \
  --name jenkins-cuda \
  --gpus all \
  -p 8080:8080 -p 50000:50000 \
  -v jenkins_data:/var/jenkins_home \
  jenkins-cuda
```

- `--gpus all` enables GPU access inside the container.
- `-v jenkins_data:/var/jenkins_home` persists Jenkins data.

### 3. Access Jenkins

Open your browser and navigate to:  
[http://localhost:8080](http://localhost:8080)

### 4. Retrieve the Initial Admin Password

To unlock Jenkins for the first time, get the admin password:

```bash
docker exec jenkins-cuda cat /root/.jenkins/secrets/initialAdminPassword
```

---

## Customization

- **Jenkins Version:** Change the `JENKINS_VERSION` variable in the Dockerfile as needed.
- **CUDA Version:** Use a different base image tag if you need another CUDA version.
- **Plugin Installation:** Use the Jenkins UI or modify the Dockerfile to pre-install plugins.

---

## Example Use Cases

- Deep learning model training and testing in CI pipelines
- Automated GPU-accelerated data processing
- Scientific computing workflows with Jenkins automation

---

## Security Notes

- Jenkins runs as a non-root user inside the container.
- Remember to secure your Jenkins instance after setup (set strong admin password, configure authentication, etc).

---

## License

This project is licensed under the Apache 2.0 License.

---

## References

- [Jenkins Documentation](https://www.jenkins.io/doc/)
- [NVIDIA CUDA Docker Hub](https://hub.docker.com/r/nvidia/cuda)
- [Docker Documentation](https://docs.docker.com/)

---

**Enjoy GPU-powered CI/CD with Jenkins!**