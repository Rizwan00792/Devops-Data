ONFIG_FILE.bak"

# Use sed to update the SystemdCgroup value to true
sed -i '/\[plugins\."io\.containerd\.grpc\.v1\.cri"\.containerd\.runtimes\.runc\.options\]/,/\[/ s/SystemdCgroup = .*/SystemdCgroup = true/' "$CONFIG_FILE"

# Restart containerd to apply changes
systemctl restart containerd

echo "Updated SystemdCgroup to true and restarted containerd."


# Restart and enable containerd
systemctl restart containerd
systemctl enable containerd

# Install required packages
yum install -y wget git vim-enhanced curl

# Add Kubernetes repository
cat <<EOF | sudo tee /etc/yum.repos.d/kubernetes.repo
[kubernetes]
name=Kubernetes
baseurl=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/
enabled=1
gpgcheck=1
gpgkey=https://pkgs.k8s.io/core:/stable:/v1.36/rpm/repodata/repomd.xml.key
EOF


# Update packages
dnf update -y

# Install Kubernetes components
sudo yum install -y kubelet kubeadm kubectl --disableexcludes=kubernetes

# Enable kubelet service
systemctl enable kubelet
