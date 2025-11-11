# 🧩 High-Availability Web Infrastructure with Apache & HAProxy (SSL)

This project demonstrates how to build a **high-performance, load-balanced web infrastructure** using:
- 🧱 **Apache HTTPD** (Backend Web Servers)
- ⚖️ **HAProxy with SSL Termination** (Frontend Load Balancer)
- ☁️ **AWS EC2 Instances** (Compute Layer)
- 🔐 **OpenSSL Certificates** (Custom SSL setup)

---

## 🧠 Architecture Overview


[ Client Browser ]
|
| HTTPS (443)
▼
[ HAProxy (Load Balancer) ]
|
├──> [ Apache bk1 (Port 81) ]
└──> [ Apache bk2 (Port 82) ]



---

## 🚀 Setup Steps

### 1️⃣ Install dependencies
```bash
sudo yum install -y apr* gcc wget net-tools pcre pcre-devel zlib zlib-devel openssl-devel redhat-rpm-config


2️⃣ Setup Apache Backend Servers

See scripts/install_apache_bk1.sh and scripts/install_apache_bk2.sh.

3️⃣ Setup HAProxy with SSL

See scripts/install_haproxy_ssl.sh.

4️⃣ Generate SSL Certificates

See scripts/generate_ssl.sh.


High-Traffic-Web-Infra/
├── README.md
├── scripts/
│   ├── install_apache_bk1.sh
│   ├── install_apache_bk2.sh
│   ├── install_haproxy_ssl.sh
│   └── generate_ssl.sh
├── configs/
│   ├── haproxy.cfg
│   └── httpd.conf.example
└── architecture.png



🧠 Author

👨‍💻 Pratik Rokde
DevOps Engineer | Cloud Infrastructure | Automation
📧 pratikrokde79@gmail.com




---

3. When done, **press `Esc` → type `:wq` → press Enter** to save and exit.

✅ You’ve now created your README.

---

## 🪜 Step 4 — Create scripts

Now, go inside the `scripts` folder:
```bash
cd scripts

