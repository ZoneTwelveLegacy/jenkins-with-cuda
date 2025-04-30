FROM nvidia/cuda:12.4.1-devel-ubuntu22.04

# Install dependencies
RUN apt-get update && \
    apt-get install -y \
        curl \
        gnupg2 \
        ca-certificates \
        lsb-release \
        openjdk-17-jdk \
	wget

# Add Jenkins repository and key
RUN curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | tee \
        /usr/share/keyrings/jenkins-keyring.asc > /dev/null && \
    echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
        https://pkg.jenkins.io/debian-stable binary/ > \
        /etc/apt/sources.list.d/jenkins.list

# Install Jenkins
RUN apt-get update && \
    apt-get install -y jenkins

# Download jenkins war
RUN wget https://get.jenkins.io/war-stable/2.504.1/jenkins.war -O /usr/share/jenkins/jenkins.war

# Expose Jenkins port
EXPOSE 8080

# Start Jenkins
CMD ["java", "-jar", "/usr/share/jenkins/jenkins.war"]