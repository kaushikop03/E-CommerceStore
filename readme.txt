cat main.tf
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_compute_network" "vpc" {
  name                    = "ecom-vpc"
  auto_create_subnetworks = false
  depends_on              = [google_project_service.compute]
}

resource "google_compute_subnetwork" "public" {
  name          = "ecom-public-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_address" "ip" {
  name       = "ecom-ip"
  region     = var.region
  depends_on = [google_project_service.compute]
}

C:\Users\Shiva>cd \

C:\>gcloud init
Welcome! This command will take you through the configuration of gcloud.

Settings from your current configuration [default] are:
accessibility:
  screen_reader: 'True'
compute:
  region: asia-south1
  zone: asia-south1-a
core:
  account: kaushikop03@gmail.com
  disable_usage_reporting: 'False'
  project: heroviredacademics

Pick configuration to use:
 [1] Re-initialize this configuration [default] with new settings
 [2] Create a new configuration
Please enter your numeric choice:  1

Your current configuration has been set to: [default]

You can skip diagnostics next time by using the following flag:
  gcloud init --skip-diagnostics

Network diagnostic detects and fixes local network connection issues.
Checking network connection...done.
Reachability Check passed.
Network diagnostic passed (1/1 checks passed).

Choose the account you want to use for this configuration.
To use a federated user account, exit this command and sign in to the gcloud CLI with your login configuration file,
then run this command again.

Select an account:
 [1] kaushikop03@gmail.com
 [2] Sign in with a new Google Account
 [3] Skip this step
Please enter your numeric choice:  1

You are signed in as: [kaushikop03@gmail.com].

Pick cloud project to use:
 [1] bubbly-solution-429310-s3
 [2] cihsumona-webserver
 [3] ecom-project-518306
 [4] heroviredacademics
 [5] heroviredacadmics
 [6] rfidcigrcloud
 [7] silent-robot-737
 [8] sumona-iot-app
 [9] Enter a project ID
 [10] Create a new project
Please enter numeric choice or text value (must exactly match list item):  4

Your current project has been set to: [heroviredacademics].

Do you want to configure a default Compute Region and Zone? (Y/n)?  y

Which Google Compute Engine zone would you like to use as project default?
If you do not specify a zone via a command line flag while working with Compute Engine resources, the default is
assumed.
 [1] Do not set default zone
 [2] us-east1-b
 [3] us-east1-c
 [4] us-east1-d
 [5] us-east4-c
 [6] us-east4-b
 [7] us-east4-a
 [8] us-central1-c
 [9] us-central1-a
 [10] us-central1-f
 [11] us-central1-b
 [12] us-west1-b
 [13] us-west1-c
 [14] us-west1-a
 [15] europe-west4-a
 [16] europe-west4-b
 [17] europe-west4-c
 [18] europe-west1-b
 [19] europe-west1-d
 [20] europe-west1-c
 [21] europe-west3-c
 [22] europe-west3-a
 [23] europe-west3-b
 [24] europe-west2-c
 [25] europe-west2-b
 [26] europe-west2-a
 [27] asia-east1-b
 [28] asia-east1-a
 [29] asia-east1-c
 [30] asia-southeast1-b
 [31] asia-southeast1-a
 [32] asia-southeast1-c
 [33] asia-northeast1-b
 [34] asia-northeast1-c
 [35] asia-northeast1-a
 [36] asia-south1-c
 [37] asia-south1-b
 [38] asia-south1-a
 [39] australia-southeast1-b
 [40] australia-southeast1-c
 [41] australia-southeast1-a
 [42] southamerica-east1-b
 [43] southamerica-east1-c
 [44] southamerica-east1-a
 [45] africa-south1-a
 [46] africa-south1-b
 [47] africa-south1-c
 [48] asia-east2-a
 [49] asia-east2-b
 [50] asia-east2-c
Did not print [81] options.
Too many options [131]. Enter "list" at prompt to print choices fully.
Please enter numeric choice or text value (must exactly match list item):  38

Your project default Compute Engine zone has been set to [asia-south1-a].
You can change it by running [gcloud config set compute/zone NAME].

Your project default Compute Engine region has been set to [asia-south1].
You can change it by running [gcloud config set compute/region NAME].

The Google Cloud CLI is configured and ready to use!

* Commands that require authentication will use kaushikop03@gmail.com by default
* Commands will reference project `heroviredacademics` by default
* Compute Engine commands will use region `asia-south1` by default
* Compute Engine commands will use zone `asia-south1-a` by default

Run `gcloud help config` to learn how to change individual settings

This gcloud configuration is called [default]. You can create additional configurations if you work with multiple accounts and/or projects.
Run `gcloud topic configurations` to learn more.

Some things to try next:

* Run `gcloud --help` to see the Cloud Platform services you can interact with. And run `gcloud help COMMAND` to get help on any gcloud command.
* Run `gcloud topic --help` to learn about advanced features of the CLI like arg files and output formatting
* Run `gcloud cheat-sheet` to see a roster of go-to `gcloud` commands.

C:\>gcloud config set accessibility/screen_reader true
Updated property [accessibility/screen_reader].

C:\>gcloud auth list
Credentialed Accounts

ACTIVE: *
ACCOUNT: kaushikop03@gmail.com

To set the active account, run:
    $ gcloud config set account `ACCOUNT`


C:\>gcloud config list
[accessibility]
screen_reader = true
[compute]
region = asia-south1
zone = asia-south1-a
[core]
account = kaushikop03@gmail.com
disable_usage_reporting = False
project = heroviredacademics

Your active configuration is: [default]
[environment: untagged] Read more to tag: g.co/cloud/project-env-tag.


C:\>gcloud auth login
Your browser has been opened to visit:

    https://accounts.google.com/o/oauth2/auth?response_type=code&client_id=32555940559.apps.googleusercontent.com&redirect_uri=http%3A%2F%2Flocalhost%3A8085%2F&scope=openid+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fuserinfo.email+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fcloud-platform+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fappengine.admin+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fsqlservice.login+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fcompute+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Faccounts.reauth&state=HM4egEEhmLpAckWpi5zAjQDb2pzqTD&access_type=offline&code_challenge=LLGsYxXv3UqUGj7pZqemowXpp1hJurTXpV4T42b_5hw&code_challenge_method=S256


You are now logged in as [kaushikop03@gmail.com].
Your current project is [heroviredacademics].  You can change this setting by running:
  $ gcloud config set project PROJECT_ID

C:\>gcloud auth application-default login
Your browser has been opened to visit:

    https://accounts.google.com/o/oauth2/auth?response_type=code&client_id=764086051850-6qr4p6gpi6hn506pt8ejuq83di341hur.apps.googleusercontent.com&redirect_uri=http%3A%2F%2Flocalhost%3A8085%2F&scope=openid+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fuserinfo.email+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fcloud-platform+https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fsqlservice.login&state=oJU0mmXss0A2Hwnbg7XHFSH3CGwyeH&access_type=offline&code_challenge=Qi6yZh_4zS00VueKqISxIWIAsI_SyZ0kb5JOB5sRros&code_challenge_method=S256

You have consented to only few of the requested scopes, so some features may not work as expected. If you would like to give consent to all scopes, you can run the login command again. Requested scopes: ['openid', 'https://www.googleapis.com/auth/userinfo.email', 'https://www.googleapis.com/auth/cloud-platform', 'https://www.googleapis.com/auth/sqlservice.login'].
Scopes you consented for: ['https://www.googleapis.com/auth/userinfo.email', 'https://www.googleapis.com/auth/cloud-platform', 'openid'].
Missing scopes: ['https://www.googleapis.com/auth/sqlservice.login'].
Credentials saved to file: [C:\Users\Shiva\AppData\Roaming\gcloud\application_default_credentials.json]

These credentials will be used by any library that requests Application Default Credentials (ADC).

Quota project "heroviredacademics" was added to ADC which can be used by Google client libraries for billing and quota. Note that some services may still bill the project owning the resource.

C:\>docker login

USING WEB-BASED LOGIN

i Info → To sign in with credentials on the command line, use 'docker login -u <username>'


Your one-time device confirmation code is: RFMM-NNWL
Press ENTER to open your browser or submit your device code here: https://login.docker.com/activate

Waiting for authentication in the browser…

Login Succeeded
----------------------------------------------------------------------------------------------------------
step 2 creating directory structure for ecom-gcp/services
------------------------------------------------------------
mkdir -p ecom-gcp/services && cd ecom-gcp/services

# 4 backend services
port=3001
for s in user products orders cart; do
  mkdir $s
  cat > $s/server.js <<EOF
const express = require('express');
const app = express();
app.get('/', (req, res) => res.send('$s Service Running'));
app.get('/health', (req, res) => res.json({ service: '$s', status: 'ok' }));
app.listen($port, () => console.log('$s service listening on $port'));
EOF
  cat > $s/package.json <<EOF
{ "name": "$s-service", "version": "1.0.0", "dependencies": { "express": "^4.19.2" } }
EOF
  cat > $s/Dockerfile <<EOF
FROM node:18-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
EXPOSE $port
CMD ["node", "server.js"]
EOF
  port=$((port+1))
done

# Frontend
mkdir frontend
cat > frontend/server.js <<'EOF'
const express = require('express');
const app = express();
const backends = { user: 3001, products: 3002, orders: 3003, cart: 3004 };

app.get('/', (req, res) => res.send('<h1>Frontend is Live</h1><p><a href="/status">Check backend services</a></p>'));

app.get('/status', async (req, res) => {
  const out = {};
  for (const [name, port] of Object.entries(backends)) {
    try {
      const r = await fetch(`http://${name}-service:${port}/`);
      out[name] = await r.text();
    } catch (e) { out[name] = 'DOWN'; }
  }
  res.json(out);
});

app.listen(3000, () => console.log('frontend listening on 3000'));
EOF
cp user/package.json frontend/package.json
sed -i 's/user-service/frontend/' frontend/package.json
cat > frontend/Dockerfile <<'EOF'
FROM node:18-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]
EOF
-------------------------------------------------------------------------------------------
step 3 Docker building
=--------------------------------------------------------------------------------------------
export DH=your_dockerhub_username

for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done

# Quick local test
docker run -d --rm -p 3001:3001 --name t-user $DH/ecom-user:latest
curl localhost:3001        # → user Service Running
docker stop t-user

for s in user products orders cart frontend; do
  docker push $DH/ecom-$s:latest
done
---------------------------------------------------------------------------------------------
Step 4 Docker Image Pushing

-------------------------------------------------------------------------------------------------
(heroviredacademics)$ for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done
[+] Building 11.8s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.1s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.5s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      3.5s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => sha256:25ff2da83641908f65c3a74d80409d6b1b62ccfaab220b9ea70b80df5a2e0549 446B / 446B                                                                                                                                                   0.1s
 => => sha256:1e5a4c89cee5c0826c540ab06d4b6b491c96eda01837f430bd47f0d26702d6e3 1.26MB / 1.26MB                                                                                                                                               0.3s
 => => sha256:dd71dde834b5c203d162902e6b8994cb2309ae049a0eabc4efea161b2b5a3d0e 40.01MB / 40.01MB                                                                                                                                             1.0s
 => => sha256:f18232174bc91741fdf3da96d85011092101a032a93a388b79e99e69c2d5c870 3.64MB / 3.64MB                                                                                                                                               0.3s
 => => extracting sha256:f18232174bc91741fdf3da96d85011092101a032a93a388b79e99e69c2d5c870                                                                                                                                                    0.3s
 => => extracting sha256:dd71dde834b5c203d162902e6b8994cb2309ae049a0eabc4efea161b2b5a3d0e                                                                                                                                                    2.2s
 => => extracting sha256:1e5a4c89cee5c0826c540ab06d4b6b491c96eda01837f430bd47f0d26702d6e3                                                                                                                                                    0.1s
 => => extracting sha256:25ff2da83641908f65c3a74d80409d6b1b62ccfaab220b9ea70b80df5a2e0549                                                                                                                                                    0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 439B                                                                                                                                                                                                            0.0s
 => [2/5] WORKDIR /app                                                                                                                                                                                                                       0.7s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.0s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.5s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.3s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:a6330d5887f2973f28cf813b791912484745facdfa3f8120c4913813a9ab568b                                                                                                                                            0.0s
 => => exporting config sha256:0d8f28c5bbbd5279ac8a0d07abcbbbbe7a8c87dae85579dc08daa05469a2f759                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:0e96fe96dc4f21fd8d637837ded1a22a21d7546c79778dd2054fca0333e6c764                                                                                                                                0.0s
 => => exporting manifest list sha256:250977dff39f7a296161c543cb3ba75600a6218a4ce9d7a3720e93af323933c2                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                   0.5s
[+] Building 7.1s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 455B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.4s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.1s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:acadd25138731a8de1dabd90cb48d2a0bff7a798458280a409d5dce17d80b74a                                                                                                                                            0.0s
 => => exporting config sha256:d9e0d13c51b9836d37fdc16c02be3d2ab09006f1c5fc0b81eae816e5ef90eb16                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:b2c10750f4231f255fb8b1c7fc2a3d5bac4028e82489d5dc6f918bcb96340cf4                                                                                                                                0.0s
 => => exporting manifest list sha256:04afecc8f8c74e1daad89fa63df294d3d320f35de199ab856a749d395cf8532f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                               0.5s
[+] Building 6.8s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 447B                                                                                                                                                                                                            0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.1s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s 
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:968c4f56b7c8df38acd835286574f40c4ded17a313745cae2a03e87369a97e2c                                                                                                                                            0.0s
 => => exporting config sha256:fd476b14a07e7986cf1d9e5bf8914ad46ca704aac453cafe4b877dd6012d39b8                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:bacea12050f0d35cafdbb7c416131013db5b70bac19cc4f192ced79327bdaf13                                                                                                                                0.0s
 => => exporting manifest list sha256:31b0fbfd82a303b9de0b4a21a7fa313db686d25a6d1e045125566fd7be1e8f6f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                    0.0s
 => => unpacking to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                 0.5s
[+] Building 7.0s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 439B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.3s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:27ebc9601221c3408e8871a91199507492f4c3a9ef920610fe075bac186b0c15                                                                                                                                            0.0s
 => => exporting config sha256:f4996b46c6e408569ad854d99f2c757e96f8a78c44073d6caac212f43e1e82c9                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:2f0b8f4fa93704fce7828701d8ebe0f53b567e3dfdff17116148957fcd920105                                                                                                                                0.0s
 => => exporting manifest list sha256:8c39dd3d1f27a5ef1f0e7382062f9adb1e7bc54199d2a11d245ea712036ce9f0                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                   0.5s
[+] Building 7.2s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 775B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.6s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:73a99486907d6060507d2c99c296b3d3b33573f477344d8ba52e15bf06617062                                                                                                                                            0.0s
 => => exporting config sha256:2bd58751025c6972a8604e0289e87c685aaa3572dd5828bea2257a24e4e041ff                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:15e64e3b75d997e286bac13dd75b4ee884098582df176bd917c4adfe3648f786                                                                                                                                0.0s
 => => exporting manifest list sha256:d9d904610a0d431348222f3af81c5e1c550617a2f417e74d6e083fb7ddcb3133                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-frontend:latest       
-------------------------------------------------------------------------------------------------
step 5 clong git repo
-----------------------------------------------------------------------------------------------------
git clone https://github.com/kaushikop03/E-CommerceStore.git

cd E-CommerceStore

echo "===== BACKEND ====="
ls backend

echo "===== FRONTEND ====="
ls frontend

echo "===== PACKAGE CONFIGURATION ====="
cat backend/*/package.json | grep -E '"name"|"start"'

echo "===== MONGODB AND ENVIRONMENT VARIABLES ====="
grep -rn "MONGO\|process.env" backend --include="*.js" | grep -v node_modules
------------------------------------------------------------------------------------------------------
step 6 pushing images 
-----------------------------------------------------------------------------------------------------
kaushikop03@cloudshell:~ (heroviredacademics)$ pwd
/home/kaushikop03
kaushikop03@cloudshell:~ (heroviredacademics)$ nano create-services.sh
kaushikop03@cloudshell:~ (heroviredacademics)$ chmod +x create-services.sh
kaushikop03@cloudshell:~ (heroviredacademics)$ ./create-services.sh
kaushikop03@cloudshell:~ (heroviredacademics)$ cd ecom-gcp/
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ ls -l
total 4
drwxrwxr-x 7 kaushikop03 kaushikop03 4096 Dec 20 07:00 services
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd services/
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ls -l
total 20
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 cart
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 frontend
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 orders
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 products
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 user
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ ls ~/ecom-gcp/services
cart  frontend  orders  products  user
kaushikop03@cloudshell:~ (heroviredacademics)$ docker --version
Docker version 29.10.2, build 57d3ebd
kaushikop03@cloudshell:~ (heroviredacademics)$ export DH=kaushikop03
kaushikop03@cloudshell:~ (heroviredacademics)$ echo $DH
kaushikop03
kaushikop03@cloudshell:~ (heroviredacademics)$ docker login

i Info → Using web-based login. To sign in with credentials on the command line, use 'docker login -u <username>'
         
Your one-time device confirmation code is: DGNJ-SKJQ
Open this URL to authenticate: https://login.docker.com/activate?user_code=DGNJ-SKJQ

Press ENTER to open the URL in your browser, or Ctrl+C to cancel.


Opening browser…


WARNING! Your credentials are stored unencrypted in '/home/kaushikop03/.docker/config.json'.
Configure a credential helper to remove this warning. See
https://docs.docker.com/go/credential-store/

Login Succeeded
kaushikop03@cloudshell:~ (heroviredacademics)$ 
kaushikop03@cloudshell:~ (heroviredacademics)$ for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./user" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./products" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./orders" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./cart" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./frontend" not found
kaushikop03@cloudshell:~ (heroviredacademics)$ cd ~/ecom-gcp/services
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done
[+] Building 11.8s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.1s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.5s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      3.5s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => sha256:25ff2da83641908f65c3a74d80409d6b1b62ccfaab220b9ea70b80df5a2e0549 446B / 446B                                                                                                                                                   0.1s
 => => sha256:1e5a4c89cee5c0826c540ab06d4b6b491c96eda01837f430bd47f0d26702d6e3 1.26MB / 1.26MB                                                                                                                                               0.3s
 => => sha256:dd71dde834b5c203d162902e6b8994cb2309ae049a0eabc4efea161b2b5a3d0e 40.01MB / 40.01MB                                                                                                                                             1.0s
 => => sha256:f18232174bc91741fdf3da96d85011092101a032a93a388b79e99e69c2d5c870 3.64MB / 3.64MB                                                                                                                                               0.3s
 => => extracting sha256:f18232174bc91741fdf3da96d85011092101a032a93a388b79e99e69c2d5c870                                                                                                                                                    0.3s
 => => extracting sha256:dd71dde834b5c203d162902e6b8994cb2309ae049a0eabc4efea161b2b5a3d0e                                                                                                                                                    2.2s
 => => extracting sha256:1e5a4c89cee5c0826c540ab06d4b6b491c96eda01837f430bd47f0d26702d6e3                                                                                                                                                    0.1s
 => => extracting sha256:25ff2da83641908f65c3a74d80409d6b1b62ccfaab220b9ea70b80df5a2e0549                                                                                                                                                    0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 439B                                                                                                                                                                                                            0.0s
 => [2/5] WORKDIR /app                                                                                                                                                                                                                       0.7s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.0s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.5s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.3s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:a6330d5887f2973f28cf813b791912484745facdfa3f8120c4913813a9ab568b                                                                                                                                            0.0s
 => => exporting config sha256:0d8f28c5bbbd5279ac8a0d07abcbbbbe7a8c87dae85579dc08daa05469a2f759                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:0e96fe96dc4f21fd8d637837ded1a22a21d7546c79778dd2054fca0333e6c764                                                                                                                                0.0s
 => => exporting manifest list sha256:250977dff39f7a296161c543cb3ba75600a6218a4ce9d7a3720e93af323933c2                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                   0.5s
[+] Building 7.1s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 455B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.4s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.1s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:acadd25138731a8de1dabd90cb48d2a0bff7a798458280a409d5dce17d80b74a                                                                                                                                            0.0s
 => => exporting config sha256:d9e0d13c51b9836d37fdc16c02be3d2ab09006f1c5fc0b81eae816e5ef90eb16                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:b2c10750f4231f255fb8b1c7fc2a3d5bac4028e82489d5dc6f918bcb96340cf4                                                                                                                                0.0s
 => => exporting manifest list sha256:04afecc8f8c74e1daad89fa63df294d3d320f35de199ab856a749d395cf8532f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                               0.5s
[+] Building 6.8s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 447B                                                                                                                                                                                                            0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.1s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s 
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:968c4f56b7c8df38acd835286574f40c4ded17a313745cae2a03e87369a97e2c                                                                                                                                            0.0s
 => => exporting config sha256:fd476b14a07e7986cf1d9e5bf8914ad46ca704aac453cafe4b877dd6012d39b8                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:bacea12050f0d35cafdbb7c416131013db5b70bac19cc4f192ced79327bdaf13                                                                                                                                0.0s
 => => exporting manifest list sha256:31b0fbfd82a303b9de0b4a21a7fa313db686d25a6d1e045125566fd7be1e8f6f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                    0.0s
 => => unpacking to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                 0.5s
[+] Building 7.0s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 439B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.3s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:27ebc9601221c3408e8871a91199507492f4c3a9ef920610fe075bac186b0c15                                                                                                                                            0.0s
 => => exporting config sha256:f4996b46c6e408569ad854d99f2c757e96f8a78c44073d6caac212f43e1e82c9                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:2f0b8f4fa93704fce7828701d8ebe0f53b567e3dfdff17116148957fcd920105                                                                                                                                0.0s
 => => exporting manifest list sha256:8c39dd3d1f27a5ef1f0e7382062f9adb1e7bc54199d2a11d245ea712036ce9f0                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                   0.5s
[+] Building 7.2s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 775B                                                                                                                                                                                                            0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package.json .                                                                                                                                                                                                                0.1s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                         5.6s
 => [5/5] COPY server.js .                                                                                                                                                                                                                   0.1s
 => exporting to image                                                                                                                                                                                                                       1.2s
 => => exporting layers                                                                                                                                                                                                                      0.6s
 => => exporting manifest sha256:73a99486907d6060507d2c99c296b3d3b33573f477344d8ba52e15bf06617062                                                                                                                                            0.0s
 => => exporting config sha256:2bd58751025c6972a8604e0289e87c685aaa3572dd5828bea2257a24e4e041ff                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:15e64e3b75d997e286bac13dd75b4ee884098582df176bd917c4adfe3648f786                                                                                                                                0.0s
 => => exporting manifest list sha256:d9d904610a0d431348222f3af81c5e1c550617a2f417e74d6e083fb7ddcb3133                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                               0.5s
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker images
                                                                                                                                                                                                                              i Info →   U  In Use
IMAGE                              ID             DISK USAGE   CONTENT SIZE   EXTRA
kaushikop03/ecom-cart:latest       8c39dd3d1f27        197MB         47.4MB        
kaushikop03/ecom-frontend:latest   d9d904610a0d        197MB         47.4MB        
kaushikop03/ecom-orders:latest     31b0fbfd82a3        197MB         47.4MB        
kaushikop03/ecom-products:latest   04afecc8f8c7        197MB         47.4MB        
kaushikop03/ecom-user:latest       250977dff39f        197MB         47.4MB        
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker run -d --rm -p 3001:3001 --name t-user $DH/ecom-user:latest
03ff4d0d842ca789f83d4f2f41530a9867c4d291660be8f629cf561dea7080da
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ curl localhost:3001
user Service Runningkaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ curl localhost:3001
user Service Runningkaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker stop t-user
t-user
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ for s in user products orders cart frontend; do
  docker push $DH/ecom-$s:latest
done
The push refers to repository [docker.io/kaushikop03/ecom-user]
44136fa355b3: Pushed 
c1242abe3f35: Pushed 
f18232174bc9: Pushed 
dd71dde834b5: Pushed 
1e5a4c89cee5: Pushed 
d729ca850a64: Pushed 
25ff2da83641: Pushed 
5aa362fae969: Pushed 
51e06dd466da: Pushed 
520322578ebb: Pushed 
latest: digest: sha256:250977dff39f7a296161c543cb3ba75600a6218a4ce9d7a3720e93af323933c2 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-products]
dd71dde834b5: Mounted from kaushikop03/ecom-user 
2d1ff783ae99: Pushed 
44136fa355b3: Mounted from kaushikop03/ecom-user 
f18232174bc9: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
bfec511d1af2: Pushed 
d86ab97e53b7: Pushed 
37d1d357347b: Pushed 
latest: digest: sha256:04afecc8f8c74e1daad89fa63df294d3d320f35de199ab856a749d395cf8532f size: 856
The push refers to repository [docker.io/kaushikop03/ecom-orders]
57f4e2575ba6: Pushed 
f18232174bc9: Mounted from kaushikop03/ecom-user 
dd71dde834b5: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
6ce3ba3cd95d: Pushed 
5db620a47d62: Pushed 
6e9e87418ced: Pushed 
latest: digest: sha256:31b0fbfd82a303b9de0b4a21a7fa313db686d25a6d1e045125566fd7be1e8f6f size: 856
The push refers to repository [docker.io/kaushikop03/ecom-cart]
dd71dde834b5: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
bbe8e063fd24: Pushed 
f18232174bc9: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
7b503243c425: Pushed 
bfa0e85219c0: Pushed 
ecf97e98a497: Pushed 
latest: digest: sha256:8c39dd3d1f27a5ef1f0e7382062f9adb1e7bc54199d2a11d245ea712036ce9f0 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-frontend]
c32d880525ae: Pushed 
f18232174bc9: Mounted from kaushikop03/ecom-user 
dd71dde834b5: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
60c8c8c338be: Pushed 
107392e3bf0e: Pushed 
6d3bc60e5a3e: Pushed 
latest: digest: sha256:d9d904610a0d431348222f3af81c5e1c550617a2f417e74d6e083fb7ddcb3133 size: 856
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ git clone https://github.com/AtharvaAI/E-CommerceStore.git
Cloning into 'E-CommerceStore'...
remote: Enumerating objects: 72, done.
remote: Counting objects: 100% (25/25), done.
remote: Compressing objects: 100% (16/16), done.
remote: Total 72 (delta 9), reused 9 (delta 9), pack-reused 47 (from 1)
Receiving objects: 100% (72/72), 46.19 KiB | 5.77 MiB/s, done.
Resolving deltas: 100% (17/17), done.
kaushikop03@cloudshell:~ (heroviredacademics)$ cd E-CommerceStore/
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls -backend
ls: invalid option -- 'e'
Try 'ls --help' for more information.
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls -l
total 24
drwxrwxr-x 6 kaushikop03 kaushikop03 4096 Dec 20 07:29 backend
drwxrwxr-x 4 kaushikop03 kaushikop03 4096 Dec 20 07:29 frontend
-rw-rw-r-- 1 kaushikop03 kaushikop03 1066 Dec 20 07:29 LICENSE
-rw-rw-r-- 1 kaushikop03 kaushikop03 9635 Dec 20 07:29 README.md
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls backend
cart-service  order-service  product-service  user-service
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls frontend
package.json  public  src
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ cat backend/*/package.json | grep -E '"name"|"start"'
  "name": "cart-service",
    "start": "nodemon server.js",
  "name": "order-service",
    "start": "nodemon server.js",
  "name": "product-service",
    "start": "nodemon server.js",
  "name": "user-service",
    "start": "nodemon server.js",
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ grep -rn "MONGO\|process.env" backend --include="*.js" | grep -v node_modules
backend/user-service/routes/auth.js:35:      process.env.JWT_SECRET || 'fallback_secret',
backend/user-service/routes/auth.js:73:      process.env.JWT_SECRET || 'fallback_secret',
backend/user-service/server.js:9:const PORT = process.env.PORT || 3001;
backend/user-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_users', {
backend/user-service/middleware/auth.js:11:    const decoded = jwt.verify(token, process.env.JWT_SECRET || 'fallback_secret');
backend/cart-service/routes/cart.js:8:const PRODUCT_SERVICE_URL = process.env.PRODUCT_SERVICE_URL || 'http://localhost:3002';
backend/cart-service/server.js:9:const PORT = process.env.PORT || 3003;
backend/cart-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_carts', {
backend/order-service/routes/orders.js:8:const CART_SERVICE_URL = process.env.CART_SERVICE_URL || 'http://localhost:3003';
backend/order-service/routes/orders.js:9:const PRODUCT_SERVICE_URL = process.env.PRODUCT_SERVICE_URL || 'http://localhost:3002';
backend/order-service/routes/orders.js:10:const USER_SERVICE_URL = process.env.USER_SERVICE_URL || 'http://localhost:3001';
backend/order-service/server.js:9:const PORT = process.env.PORT || 3004;
backend/order-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_orders', {
backend/product-service/server.js:9:const PORT = process.env.PORT || 3002;
backend/product-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_products', {
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ rmdir E-CommerceStore
rmdir: failed to remove 'E-CommerceStore': Directory not empty
kaushikop03@cloudshell:~ (heroviredacademics)$ ^C
kaushikop03@cloudshell:~ (heroviredacademics)$ rm -rf E-CommerceStore
kaushikop03@cloudshell:~ (heroviredacademics)$ git clone https://github.com/kaushikop03/E-CommerceStore.git
Cloning into 'E-CommerceStore'...
remote: Enumerating objects: 115, done.
remote: Counting objects: 100% (115/115), done.
remote: Compressing objects: 100% (91/91), done.
remote: Total 115 (delta 46), reused 65 (delta 17), pack-reused 0 (from 0)
Receiving objects: 100% (115/115), 55.97 KiB | 5.09 MiB/s, done.
Resolving deltas: 100% (46/46), done.
kaushikop03@cloudshell:~ (heroviredacademics)$ cd E-CommerceStore/
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ cat backend/*/package.json | grep -E '"name"|"start"'
  "name": "cart-service",
    "start": "nodemon server.js",
  "name": "order-service",
    "start": "nodemon server.js",
  "name": "product-service",
    "start": "nodemon server.js",
  "name": "user-service",
    "start": "nodemon server.js",
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ grep -rn "MONGO\|process.env" backend --include="*.js" | grep -v node_modules
backend/user-service/routes/auth.js:35:      process.env.JWT_SECRET || 'fallback_secret',
backend/user-service/routes/auth.js:73:      process.env.JWT_SECRET || 'fallback_secret',
backend/user-service/server.js:9:const PORT = process.env.PORT || 3001;
backend/user-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_users', {
backend/user-service/middleware/auth.js:11:    const decoded = jwt.verify(token, process.env.JWT_SECRET || 'fallback_secret');
backend/cart-service/routes/cart.js:8:const PRODUCT_SERVICE_URL = process.env.PRODUCT_SERVICE_URL || 'http://localhost:3002';
backend/cart-service/server.js:9:const PORT = process.env.PORT || 3003;
backend/cart-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_carts', {
backend/order-service/routes/orders.js:8:const CART_SERVICE_URL = process.env.CART_SERVICE_URL || 'http://localhost:3003';
backend/order-service/routes/orders.js:9:const PRODUCT_SERVICE_URL = process.env.PRODUCT_SERVICE_URL || 'http://localhost:3002';
backend/order-service/routes/orders.js:10:const USER_SERVICE_URL = process.env.USER_SERVICE_URL || 'http://localhost:3001';
backend/order-service/server.js:9:const PORT = process.env.PORT || 3004;
backend/order-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_orders', {
backend/product-service/server.js:9:const PORT = process.env.PORT || 3002;
backend/product-service/server.js:16:mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/ecommerce_products', {
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls backend/
cart-service  order-service  product-service  user-service
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ls frontend/
Dockerfile  package.json  public  src
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ docker rmi kaushikop03/ecom-frontend:latest kaushikop03/ecom-cart:latest \
           kaushikop03/ecom-orders:latest kaushikop03/ecom-products:latest \
           kaushikop03/ecom-user:latest
Untagged: kaushikop03/ecom-frontend:latest
Deleted: sha256:d9d904610a0d431348222f3af81c5e1c550617a2f417e74d6e083fb7ddcb3133
Untagged: kaushikop03/ecom-cart:latest
Deleted: sha256:8c39dd3d1f27a5ef1f0e7382062f9adb1e7bc54199d2a11d245ea712036ce9f0
Untagged: kaushikop03/ecom-orders:latest
Deleted: sha256:31b0fbfd82a303b9de0b4a21a7fa313db686d25a6d1e045125566fd7be1e8f6f
Untagged: kaushikop03/ecom-products:latest
Deleted: sha256:04afecc8f8c74e1daad89fa63df294d3d320f35de199ab856a749d395cf8532f
Untagged: kaushikop03/ecom-user:latest
Deleted: sha256:250977dff39f7a296161c543cb3ba75600a6218a4ce9d7a3720e93af323933c2
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ export DH=saksham123^C
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ chmod +x create-services.sh
chmod: cannot access 'create-services.sh': No such file or directory
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ ^C
kaushikop03@cloudshell:~ (heroviredacademics)$ chmod +x create-services.sh
kaushikop03@cloudshell:~ (heroviredacademics)$ cd ecom-gcp/
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ ls -l
total 4
drwxrwxr-x 7 kaushikop03 kaushikop03 4096 Dec 20 07:00 services
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd services
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ls -l
total 20
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 cart
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 frontend
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 orders
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 products
drwxrwxr-x 2 kaushikop03 kaushikop03 4096 Dec 20 07:00 user
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ls -backend^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./user" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./products" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./orders" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./cart" not found
[+] Building 0.0s (0/0)                                                                                                                                                                                                            docker:default
ERROR: failed to build: unable to prepare context: path "./frontend" not found
kaushikop03@cloudshell:~ (heroviredacademics)$ ^C
kaushikop03@cloudshell:~ (heroviredacademics)$ cd ecom-gcp/
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd services/
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$  for s in user products orders cart frontend; do
  docker build -t $DH/ecom-$s:latest ./$s
done
[+] Building 0.9s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 62B                                                                                                                                                                                                             0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => CACHED [3/5] COPY package.json .                                                                                                                                                                                                         0.0s
 => CACHED [4/5] RUN npm install --omit=dev                                                                                                                                                                                                  0.0s
 => CACHED [5/5] COPY server.js .                                                                                                                                                                                                            0.0s
 => exporting to image                                                                                                                                                                                                                       0.6s
 => => exporting layers                                                                                                                                                                                                                      0.0s
 => => exporting manifest sha256:a6330d5887f2973f28cf813b791912484745facdfa3f8120c4913813a9ab568b                                                                                                                                            0.0s
 => => exporting config sha256:0d8f28c5bbbd5279ac8a0d07abcbbbbe7a8c87dae85579dc08daa05469a2f759                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:56bd25e3cfa909e0130cb504722ffded19c4a2401a2b75ed045733d057303fc3                                                                                                                                0.0s
 => => exporting manifest list sha256:2e063df16dec4694f79bd903b99ac27867ead7944311628355a5348c28544b69                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                   0.5s
[+] Building 1.0s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 62B                                                                                                                                                                                                             0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => CACHED [3/5] COPY package.json .                                                                                                                                                                                                         0.0s
 => CACHED [4/5] RUN npm install --omit=dev                                                                                                                                                                                                  0.0s
 => CACHED [5/5] COPY server.js .                                                                                                                                                                                                            0.0s
 => exporting to image                                                                                                                                                                                                                       0.7s
 => => exporting layers                                                                                                                                                                                                                      0.0s
 => => exporting manifest sha256:acadd25138731a8de1dabd90cb48d2a0bff7a798458280a409d5dce17d80b74a                                                                                                                                            0.0s
 => => exporting config sha256:d9e0d13c51b9836d37fdc16c02be3d2ab09006f1c5fc0b81eae816e5ef90eb16                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:d1cb4a2cf6bb1fade884295846a96976c3bb4063d5b91b0e7008d9bd0b3981af                                                                                                                                0.0s
 => => exporting manifest list sha256:649936a0c7f800db1bca6e36f72cce7d213a40a80bc3082efaf7fbe0454d895d                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                               0.6s
[+] Building 0.8s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 62B                                                                                                                                                                                                             0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => CACHED [3/5] COPY package.json .                                                                                                                                                                                                         0.0s
 => CACHED [4/5] RUN npm install --omit=dev                                                                                                                                                                                                  0.0s
 => CACHED [5/5] COPY server.js .                                                                                                                                                                                                            0.0s
 => exporting to image                                                                                                                                                                                                                       0.6s
 => => exporting layers                                                                                                                                                                                                                      0.0s
 => => exporting manifest sha256:968c4f56b7c8df38acd835286574f40c4ded17a313745cae2a03e87369a97e2c                                                                                                                                            0.0s
 => => exporting config sha256:fd476b14a07e7986cf1d9e5bf8914ad46ca704aac453cafe4b877dd6012d39b8                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:f827aaae4b27d1137a45000406d548349b7b0736052fe63e50393e483a5c0999                                                                                                                                0.0s
 => => exporting manifest list sha256:4d4a18507e4a7b83b073a0bb1ed330c5889213c636df2995b63c7d50b421ba0f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                    0.0s
 => => unpacking to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                 0.5s
[+] Building 0.8s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 62B                                                                                                                                                                                                             0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => CACHED [3/5] COPY package.json .                                                                                                                                                                                                         0.0s
 => CACHED [4/5] RUN npm install --omit=dev                                                                                                                                                                                                  0.0s
 => CACHED [5/5] COPY server.js .                                                                                                                                                                                                            0.0s
 => exporting to image                                                                                                                                                                                                                       0.6s
 => => exporting layers                                                                                                                                                                                                                      0.0s
 => => exporting manifest sha256:27ebc9601221c3408e8871a91199507492f4c3a9ef920610fe075bac186b0c15                                                                                                                                            0.0s
 => => exporting config sha256:f4996b46c6e408569ad854d99f2c757e96f8a78c44073d6caac212f43e1e82c9                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:1379521373821d2bdc4d2bbdf5d30e57cbbfaf5c4dcf2cf97d4766b0f3ec53a2                                                                                                                                0.0s
 => => exporting manifest list sha256:e24e09e4508368f8b9ca1c93c07ef73a7b420613f4594bbbddc6ea54f4b7a8fc                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                   0.5s
[+] Building 0.8s (10/10) FINISHED                                                                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 174B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 62B                                                                                                                                                                                                             0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => CACHED [3/5] COPY package.json .                                                                                                                                                                                                         0.0s
 => CACHED [4/5] RUN npm install --omit=dev                                                                                                                                                                                                  0.0s
 => CACHED [5/5] COPY server.js .                                                                                                                                                                                                            0.0s
 => exporting to image                                                                                                                                                                                                                       0.6s
 => => exporting layers                                                                                                                                                                                                                      0.0s
 => => exporting manifest sha256:73a99486907d6060507d2c99c296b3d3b33573f477344d8ba52e15bf06617062                                                                                                                                            0.0s
 => => exporting config sha256:2bd58751025c6972a8604e0289e87c685aaa3572dd5828bea2257a24e4e041ff                                                                                                                                              0.0s
 => => exporting attestation manifest sha256:8daca349b8c67fe50610db88e3d9379c4dc54074fabb7959e0de24de79886c21                                                                                                                                0.0s
 => => exporting manifest list sha256:3acab40063d399d615d0793265da0946d0acb9eda1ab62f51195afb4e976c1b4                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                               0.4s
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker images
                                                                                                                                                                                                                              i Info →   U  In Use
IMAGE                              ID             DISK USAGE   CONTENT SIZE   EXTRA
kaushikop03/ecom-cart:latest       e24e09e45083        197MB         47.4MB        
kaushikop03/ecom-frontend:latest   3acab40063d3        197MB         47.4MB        
kaushikop03/ecom-orders:latest     4d4a18507e4a        197MB         47.4MB        
kaushikop03/ecom-products:latest   649936a0c7f8        197MB         47.4MB        
kaushikop03/ecom-user:latest       2e063df16dec        197MB         47.4MB        
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ curl localhost:3001
curl: (7) Failed to connect to localhost port 3001 after 0 ms: Couldn't connect to server
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker run -d --rm -p 3001:3001 --name t-user $DH/ecom-user:latest
1e7c31205fbeea4fe19126ca915c295f3ee69565b0e25720e86485b03c6a8780
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ curl localhost:3001
user Service Runningkaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ docker stop t-user
t-user
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ curl localhost:3001
curl: (7) Failed to connect to localhost port 3001 after 0 ms: Couldn't connect to server
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ for s in user products orders cart frontend; do
  docker push $DH/ecom-$s:latest
done
The push refers to repository [docker.io/kaushikop03/ecom-user]
f18232174bc9: Pushed 
dd71dde834b5: Pushed 
7ad3d6effaba: Pushed 
44136fa355b3: Pushed 
1e5a4c89cee5: Pushed 
25ff2da83641: Pushed 
d729ca850a64: Pushed 
5aa362fae969: Pushed 
51e06dd466da: Pushed 
520322578ebb: Pushed 
latest: digest: sha256:2e063df16dec4694f79bd903b99ac27867ead7944311628355a5348c28544b69 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-products]
dd71dde834b5: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
25d60eae811f: Pushed 
f18232174bc9: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
bfec511d1af2: Pushed 
d86ab97e53b7: Pushed 
37d1d357347b: Pushed 
latest: digest: sha256:649936a0c7f800db1bca6e36f72cce7d213a40a80bc3082efaf7fbe0454d895d size: 856
The push refers to repository [docker.io/kaushikop03/ecom-orders]
dd71dde834b5: Mounted from kaushikop03/ecom-user 
f18232174bc9: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
116a543426db: Pushed 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
6ce3ba3cd95d: Pushed 
5db620a47d62: Pushed 
6e9e87418ced: Pushed 
latest: digest: sha256:4d4a18507e4a7b83b073a0bb1ed330c5889213c636df2995b63c7d50b421ba0f size: 856
The push refers to repository [docker.io/kaushikop03/ecom-cart]
dd71dde834b5: Mounted from kaushikop03/ecom-user 
50763b75cb85: Pushed 
f18232174bc9: Mounted from kaushikop03/ecom-user 
44136fa355b3: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
bfa0e85219c0: Pushed 
7b503243c425: Pushed 
ecf97e98a497: Pushed 
latest: digest: sha256:e24e09e4508368f8b9ca1c93c07ef73a7b420613f4594bbbddc6ea54f4b7a8fc size: 856
The push refers to repository [docker.io/kaushikop03/ecom-frontend]
de08c230781e: Pushed 
44136fa355b3: Mounted from kaushikop03/ecom-user 
f18232174bc9: Mounted from kaushikop03/ecom-user 
dd71dde834b5: Mounted from kaushikop03/ecom-user 
1e5a4c89cee5: Mounted from kaushikop03/ecom-user 
25ff2da83641: Mounted from kaushikop03/ecom-user 
d729ca850a64: Mounted from kaushikop03/ecom-user 
107392e3bf0e: Pushed 
60c8c8c338be: Pushed 
6d3bc60e5a3e: Pushed 
latest: digest: sha256:3acab40063d399d615d0793265da0946d0acb9eda1ab62f51195afb4e976c1b4 size: 856
kaushikop03@cloudshell:~/ecom-gcp/services (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~/ecom-gcp (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~ (heroviredacademics)$ cd E-CommerceStore/
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ export DH=kaushikop03            

docker build -t $DH/ecom-user:latest    ./backend/user-service
docker build -t $DH/ecom-products:latest ./backend/product-service
docker build -t $DH/ecom-cart:latest    ./backend/cart-service
docker build -t $DH/ecom-orders:latest   ./backend/order-service
docker build -t $DH/ecom-frontend:latest ./frontend

for s in user products cart orders frontend; do docker push $DH/ecom-$s:latest; done
[+] Building 16.0s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 161B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 7.92kB                                                                                                                                                                                                          0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package*.json ./                                                                                                                                                                                                              0.0s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                        11.9s
 => [5/5] COPY . .                                                                                                                                                                                                                           0.1s 
 => exporting to image                                                                                                                                                                                                                       3.7s 
 => => exporting layers                                                                                                                                                                                                                      2.2s 
 => => exporting manifest sha256:11810f8d35859eabec94fd7c1f7b2a22b7f2112bcd702383dd484d232e6eec9b                                                                                                                                            0.0s 
 => => exporting config sha256:78dd2ef6f81961f37b0d2d9f7f74f0ead580f1dbc91c2e8fa9565fd33a388621                                                                                                                                              0.0s 
 => => exporting attestation manifest sha256:58af82b8e9ce6438117c9a13b0ad342443e39c8d8b528896a6c3c9af887a291b                                                                                                                                0.0s 
 => => exporting manifest list sha256:c9fe6dc30a4401385f6647c3287ffe8176b6659a511f458d8ad950b5e274862f                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-user:latest                                                                                                                                                                                   1.4s
[+] Building 14.6s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 161B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 11.67kB                                                                                                                                                                                                         0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package*.json ./                                                                                                                                                                                                              0.3s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                        10.2s
 => [5/5] COPY . .                                                                                                                                                                                                                           0.1s 
 => exporting to image                                                                                                                                                                                                                       3.6s 
 => => exporting layers                                                                                                                                                                                                                      2.1s 
 => => exporting manifest sha256:52c02bcde03bfd959de9d5f15debe6706162bcef65fc681a2393de9d72ad0414                                                                                                                                            0.0s 
 => => exporting config sha256:ae9862b0be7f339ec7d678ba8c936a25f31a145724f19f678149bf6157d61897                                                                                                                                              0.0s 
 => => exporting attestation manifest sha256:1c2a0a7ce4067f75e342c6c791e6e531691fe216887a22a39ad411294ab29268                                                                                                                                0.0s 
 => => exporting manifest list sha256:3c4b9c81fdd981d50cf90a715f814d7ae91225c51d6ddf07b9f7598fa28f1a88                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-products:latest                                                                                                                                                                               1.3s
[+] Building 15.6s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 161B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 10.16kB                                                                                                                                                                                                         0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package*.json ./                                                                                                                                                                                                              0.3s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                        10.8s
 => [5/5] COPY . .                                                                                                                                                                                                                           0.1s 
 => exporting to image                                                                                                                                                                                                                       4.0s 
 => => exporting layers                                                                                                                                                                                                                      2.4s 
 => => exporting manifest sha256:f27ab405a2bd4330078a980c08b7228b0ba5f4b48458a26c7a66d07978e754a6                                                                                                                                            0.0s 
 => => exporting config sha256:cc0386c8c62bd422aa0f8cf8991edee5fb3acdf68d93ecf1ed29a2ec8ea9201f                                                                                                                                              0.0s 
 => => exporting attestation manifest sha256:a2381835e30eaf4f7d68232076f463bd428db05283ffc15dfa755ae84c059bda                                                                                                                                0.0s 
 => => exporting manifest list sha256:3713e4c818c5ffd7c4ace7c8536ee1fa4f734e91b6257ba2c8614003d8d758d2                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                      0.0s
 => => unpacking to docker.io/kaushikop03/ecom-cart:latest                                                                                                                                                                                   1.6s
[+] Building 16.0s (10/10) FINISHED                                                                                                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 161B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [1/5] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 17.71kB                                                                                                                                                                                                         0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                                                                                0.0s
 => [3/5] COPY package*.json ./                                                                                                                                                                                                              0.3s
 => [4/5] RUN npm install --omit=dev                                                                                                                                                                                                        11.2s
 => [5/5] COPY . .                                                                                                                                                                                                                           0.1s 
 => exporting to image                                                                                                                                                                                                                       4.0s 
 => => exporting layers                                                                                                                                                                                                                      2.4s 
 => => exporting manifest sha256:8abc666649728e9ebaffa15fd580a2636128168752a3a801af3bfce289e0ed82                                                                                                                                            0.0s 
 => => exporting config sha256:04f20e0f2e139d0e1d7eef06b3f6637ab2c3506a03b4cc4d4ef07db19eb8faa5                                                                                                                                              0.0s 
 => => exporting attestation manifest sha256:de0dccb2526c98002be6c324828209e65c69022367fcdf29c10e13598b1693ad                                                                                                                                0.0s 
 => => exporting manifest list sha256:7350c5b8b3ea9b84e11e0c6e16e4a1acbcba891caebb80a99268e54fdff9b162                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                    0.0s
 => => unpacking to docker.io/kaushikop03/ecom-orders:latest                                                                                                                                                                                 1.4s
[+] Building 188.7s (12/13)                                                                                                                                                                                                        docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 226B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/nginx:alpine                                                                                                                                                                              0.3s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [build 1/6] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => [stage-1 1/2] FROM docker.io/library/nginx:alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8                                                                                                                3.7s
 => => resolve docker.io/library/nginx:alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8                                                                                                                        0.0s
 => => sha256:efd59dbee6cb702d814d3a51dcd15d00675045e4734b90aef6135ce7b6734449 1.21kB / 1.21kB                                                                                                                                               0.1s
 => => sha256:1dbf173d44d834182da9fc2e8ef156a46b9ca75783b215e6eaa7b7268b0106d2 1.40kB / 1.40kB                                                                                                                                               0.1s
 => => sha256:2059805b74b570b36395a65a45f8a46bb7d961349e21830a7b6ed4b17b3ce684 20.51MB / 20.51MB                                                                                                                                             0.7s
 => => sha256:f4ebd0cf185181b4c5416519ddb686fae01a555cfb150abdf52c959722acd366 964B / 964B                                                                                                                                                   0.1s
 => => sha256:a9c6fa43bf1ae56f54dbccd12b96f0a67371ae28159b4ae608383c15b00bd236 629B / 629B                                                                                                                                                   0.1s
 => => sha256:d72716520005da427f2d4eb2a1e45f3f21b701271fbcb92bbda80f68cbace716 405B / 405B                                                                                                                                                   0.1s
 => => sha256:430378e043dfc6bdc0ed06a7621ef1ab1192a95592922e1628f76e02c31b6430 4.42MB / 4.42MB                                                                                                                                               0.4s
 => => sha256:881fc932939efef04ca120ad44bbd2c0917851eb247aa4995428afb1e80ede17 3.85MB / 3.85MB                                                                                                                                               0.3s
 => => extracting sha256:881fc932939efef04ca120ad44bbd2c0917851eb247aa4995428afb1e80ede17                                                                                                                                                    0.3s
 => => extracting sha256:430378e043dfc6bdc0ed06a7621ef1ab1192a95592922e1628f76e02c31b6430                                                                                                                                                    0.4s
 => => extracting sha256:a9c6fa43bf1ae56f54dbccd12b96f0a67371ae28159b4ae608383c15b00bd236                                                                                                                                                    0.0s
 => => extracting sha256:f4ebd0cf185181b4c5416519ddb686fae01a555cfb150abdf52c959722acd366                                                                                                                                                    0.0s
 => => extracting sha256:d72716520005da427f2d4eb2a1e45f3f21b701271fbcb92bbda80f68cbace716                                                                                                                                                    0.0s
 => => extracting sha256:efd59dbee6cb702d814d3a51dcd15d00675045e4734b90aef6135ce7b6734449                                                                                                                                                    0.0s
 => => extracting sha256:1dbf173d44d834182da9fc2e8ef156a46b9ca75783b215e6eaa7b7268b0106d2                                                                                                                                                    0.0s
 => => extracting sha256:2059805b74b570b36395a65a45f8a46bb7d961349e21830a7b6ed4b17b3ce684                                                                                                                                                    1.6s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 104.44kB                                                                                                                                                                                                        0.0s
 => CACHED [build 2/6] WORKDIR /app                                                                                                                                                                                                          0.0s
 => [build 3/6] COPY package*.json ./                                                                                                                                                                                                        0.4s
 => [build 4/6] RUN npm install                                                                                                                                                                                                            161.3s
 => [build 5/6] COPY . .                                                                                                                                                                                                                     0.7s 
 => ERROR [build 6/6] RUN npm run build                                                                                                                                                                                                     25.8s 
------                                                                                                                                                                                                                                            
 > [build 6/6] RUN npm run build:                                                                                                                                                                                                                 
0.697                                                                                                                                                                                                                                             
0.697 > ecommerce-frontend@1.0.0 build                                                                                                                                                                                                            
0.697 > react-scripts build                                                                                                                                                                                                                       
0.697 
2.844 Creating an optimized production build...
25.58 Failed to compile.
25.58 
25.58 [eslint] package.json » eslint-config-react-app/jest#overrides[0]:
25.58   Environment key "jest/globals" is unknown
25.58 
25.58 
------
Dockerfile:6
--------------------
   4 |     RUN npm install
   5 |     COPY . .
   6 | >>> RUN npm run build
   7 |     
   8 |     FROM nginx:alpine
--------------------
ERROR: failed to build: failed to solve: process "/bin/sh -c npm run build" did not complete successfully: exit code: 1
The push refers to repository [docker.io/kaushikop03/ecom-user]
dd71dde834b5: Layer already exists 
44136fa355b3: Already exists 
3d3b3358a9e7: Pushed 
f18232174bc9: Layer already exists 
1e5a4c89cee5: Layer already exists 
25ff2da83641: Layer already exists 
d729ca850a64: Layer already exists 
a80ed99bb055: Pushed 
6707e753b35f: Pushed 
8aae1753210f: Pushed 
latest: digest: sha256:c9fe6dc30a4401385f6647c3287ffe8176b6659a511f458d8ad950b5e274862f size: 856
The push refers to repository [docker.io/kaushikop03/ecom-products]
f18232174bc9: Layer already exists 
dd71dde834b5: Layer already exists 
d098cdcf7acb: Pushed 
44136fa355b3: Already exists 
1e5a4c89cee5: Layer already exists 
25ff2da83641: Layer already exists 
d729ca850a64: Layer already exists 
45576404c93f: Pushed 
9a22c290c960: Pushed 
11c415771ce6: Pushed 
latest: digest: sha256:3c4b9c81fdd981d50cf90a715f814d7ae91225c51d6ddf07b9f7598fa28f1a88 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-cart]
44136fa355b3: Already exists 
b7eb07b26b82: Pushed 
f18232174bc9: Layer already exists 
dd71dde834b5: Layer already exists 
1e5a4c89cee5: Layer already exists 
25ff2da83641: Layer already exists 
d729ca850a64: Layer already exists 
4c58079634d0: Pushed 
f48d94792270: Pushed 
2926fc6b03cc: Pushed 
latest: digest: sha256:3713e4c818c5ffd7c4ace7c8536ee1fa4f734e91b6257ba2c8614003d8d758d2 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-orders]
dd71dde834b5: Layer already exists 
589a472e0069: Pushed 
f18232174bc9: Layer already exists 
44136fa355b3: Already exists 
1e5a4c89cee5: Layer already exists 
25ff2da83641: Layer already exists 
d729ca850a64: Layer already exists 
d8af104c8cde: Pushed 
eac384d23cef: Pushed 
9b791ed6794a: Pushed 
latest: digest: sha256:7350c5b8b3ea9b84e11e0c6e16e4a1acbcba891caebb80a99268e54fdff9b162 size: 856
The push refers to repository [docker.io/kaushikop03/ecom-frontend]
dd71dde834b5: Layer already exists 
44136fa355b3: Already exists 
de08c230781e: Already exists 
f18232174bc9: Layer already exists 
1e5a4c89cee5: Layer already exists 
25ff2da83641: Layer already exists 
d729ca850a64: Layer already exists 
60c8c8c338be: Layer already exists 
6d3bc60e5a3e: Layer already exists 
107392e3bf0e: Layer already exists 
latest: digest: sha256:3acab40063d399d615d0793265da0946d0acb9eda1ab62f51195afb4e976c1b4 size: 856
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ ^C
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ cd frontend/
kaushikop03@cloudshell:~/E-CommerceStore/frontend (heroviredacademics)$ nano Dockerfile 
kaushikop03@cloudshell:~/E-CommerceStore/frontend (heroviredacademics)$ cd ..
kaushikop03@cloudshell:~/E-CommerceStore (heroviredacademics)$ docker build --no-cache -t $DH/ecom-frontend:latest ./frontend
[+] Building 182.0s (14/14) FINISHED                                                                                                                                                                                               docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                                                                         0.0s
 => => transferring dockerfile: 296B                                                                                                                                                                                                         0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine                                                                                                                                                                            0.1s
 => [internal] load metadata for docker.io/library/nginx:alpine                                                                                                                                                                              0.1s
 => [internal] load .dockerignore                                                                                                                                                                                                            0.0s
 => => transferring context: 2B                                                                                                                                                                                                              0.0s
 => [build 1/6] FROM docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                0.0s
 => => resolve docker.io/library/node:18-alpine@sha256:8d6421d663b4c28fd3ebc498332f249011d118945588d0a35cb9bc4b8ca09d9e                                                                                                                      0.0s
 => CACHED [stage-1 1/2] FROM docker.io/library/nginx:alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8                                                                                                         0.0s
 => => resolve docker.io/library/nginx:alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8                                                                                                                        0.0s
 => [internal] load build context                                                                                                                                                                                                            0.0s
 => => transferring context: 1.22kB                                                                                                                                                                                                          0.0s
 => CACHED [build 2/6] WORKDIR /app                                                                                                                                                                                                          0.0s
 => [build 3/6] COPY package*.json ./                                                                                                                                                                                                        0.0s
 => [build 4/6] RUN npm install                                                                                                                                                                                                            156.3s
 => [build 5/6] COPY . .                                                                                                                                                                                                                     0.7s 
 => [build 6/6] RUN DISABLE_ESLINT_PLUGIN=true npm run build                                                                                                                                                                                23.1s 
 => [stage-1 2/2] COPY --from=build /app/build /usr/share/nginx/html                                                                                                                                                                         0.0s 
 => exporting to image                                                                                                                                                                                                                       0.4s 
 => => exporting layers                                                                                                                                                                                                                      0.2s 
 => => exporting manifest sha256:4ee460c809705585dfb557f45f2f6e2f93dfc74b99f3cb518f47ab6ed46b9210                                                                                                                                            0.0s 
 => => exporting config sha256:9565d7945817518d3d74ca223ccc0f85ed4c662d01c7e84eddf07f332a0fde0b                                                                                                                                              0.0s 
 => => exporting attestation manifest sha256:3e7e956baae24dc1223bfcfc546e177d38534598cd4d643740542fac049d2cea                                                                                                                                0.0s 
 => => exporting manifest list sha256:1d3126226abbf23b2ed2ee1914f749af1a336b97fc56a606d142da6a23818980                                                                                                                                       0.0s
 => => naming to docker.io/kaushikop03/ecom-frontend:latest                                                                                                                                                                                  0.0s
 => => unpacking to docker.io/kaushikop03/ecom-frontend:latest      

-----------------------------------------------------------------------------------------------
Step 7 Terraform init validate and plan and apply
~/terraform$ terraform init
Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/google versions matching "~> 5.0"...
- Installing hashicorp/google v5.45.2...
- Installed hashicorp/google v5.45.2 (signed by HashiCorp)

Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
kaushikop03@cs-550575621977-default:~/terraform$ terraform validate
Success! The configuration is valid.

kaushikop03@cs-550575621977-default:~/terraform$ terraform plan

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # google_compute_address.ip will be created
  + resource "google_compute_address" "ip" {
      + address            = (known after apply)
      + address_type       = "EXTERNAL"
      + creation_timestamp = (known after apply)
      + effective_labels   = (known after apply)
      + id                 = (known after apply)
      + label_fingerprint  = (known after apply)
      + name               = "ecom-ip"
      + network_tier       = (known after apply)
      + prefix_length      = (known after apply)
      + project            = "heroviredacademics"
      + purpose            = (known after apply)
      + region             = "asia-south1"
      + self_link          = (known after apply)
      + subnetwork         = (known after apply)
      + terraform_labels   = (known after apply)
      + users              = (known after apply)
    }

  # google_compute_firewall.http will be created
  + resource "google_compute_firewall" "http" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-http"
      + network            = "ecom-vpc"
      + priority           = 100
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "0.0.0.0/0",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "80",
              + "3000",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_firewall.internal will be created
  + resource "google_compute_firewall" "internal" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-internal-services"
      + network            = "ecom-vpc"
      + priority           = 110
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "10.0.1.0/24",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "3001-3004",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_firewall.ssh will be created
  + resource "google_compute_firewall" "ssh" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-ssh"
      + network            = "ecom-vpc"
      + priority           = 120
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "0.0.0.0/0",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "22",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_instance.vm will be created
  + resource "google_compute_instance" "vm" {
      + can_ip_forward          = false
      + cpu_platform            = (known after apply)
      + current_status          = (known after apply)
      + deletion_protection     = false
      + effective_labels        = (known after apply)
      + guest_accelerator       = (known after apply)
      + id                      = (known after apply)
      + instance_id             = (known after apply)
      + label_fingerprint       = (known after apply)
      + machine_type            = "e2-medium"
      + metadata_fingerprint    = (known after apply)
      + metadata_startup_script = <<-EOT
            #!/bin/bash
            exec > /var/log/ecom-setup.log 2>&1
            set -x
            
            apt-get update -y
            apt-get install -y docker.io
            systemctl enable --now docker
            
            docker network create ecom-net || true
            
            for svc in user:3001 products:3002 orders:3003 cart:3004; do
              name=${svc%%:*}
              port=${svc##*:}
              docker run -d --restart unless-stopped \
                --name $name-service --network ecom-net \
                -p $port:$port kaushikop03/ecom-$name:latest
            done
            
            docker run -d --restart unless-stopped \
              --name frontend --network ecom-net \
              -p 80:3000 -p 3000:3000 kaushikop03/ecom-frontend:latest
        EOT
      + min_cpu_platform        = (known after apply)
      + name                    = "ecom-app-vm"
      + project                 = "heroviredacademics"
      + self_link               = (known after apply)
      + tags                    = [
          + "ecom-app",
        ]
      + tags_fingerprint        = (known after apply)
      + terraform_labels        = (known after apply)
      + zone                    = "asia-south1-a"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + image                  = "ubuntu-os-cloud/ubuntu-2204-lts"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + size                   = 20
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)

      + scheduling (known after apply)
    }

  # google_compute_network.vpc will be created
  + resource "google_compute_network" "vpc" {
      + auto_create_subnetworks                   = false
      + delete_default_routes_on_create           = false
      + gateway_ipv4                              = (known after apply)
      + id                                        = (known after apply)
      + internal_ipv6_range                       = (known after apply)
      + mtu                                       = (known after apply)
      + name                                      = "ecom-vpc"
      + network_firewall_policy_enforcement_order = "AFTER_CLASSIC_FIREWALL"
      + numeric_id                                = (known after apply)
      + project                                   = "heroviredacademics"
      + routing_mode                              = (known after apply)
      + self_link                                 = (known after apply)
    }

  # google_compute_subnetwork.public will be created
  + resource "google_compute_subnetwork" "public" {
      + creation_timestamp         = (known after apply)
      + external_ipv6_prefix       = (known after apply)
      + fingerprint                = (known after apply)
      + gateway_address            = (known after apply)
      + id                         = (known after apply)
      + internal_ipv6_prefix       = (known after apply)
      + ip_cidr_range              = "10.0.1.0/24"
      + ipv6_cidr_range            = (known after apply)
      + name                       = "ecom-public-subnet"
      + network                    = (known after apply)
      + private_ip_google_access   = (known after apply)
      + private_ipv6_google_access = (known after apply)
      + project                    = "heroviredacademics"
      + purpose                    = (known after apply)
      + region                     = "asia-south1"
      + secondary_ip_range         = (known after apply)
      + self_link                  = (known after apply)
      + stack_type                 = (known after apply)
    }

  # google_project_service.compute will be created
  + resource "google_project_service" "compute" {
      + disable_on_destroy = false
      + id                 = (known after apply)
      + project            = "heroviredacademics"
      + service            = "compute.googleapis.com"
    }

Plan: 8 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + frontend_url = (known after apply)
  + ssh_command  = "gcloud compute ssh ecom-app-vm --zone asia-south1-a"
  + status_url   = (known after apply)

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if you run "terraform apply" now.
kaushikop03@cs-550575621977-default:~/terraform$ terraform apply        # type: yes

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # google_compute_address.ip will be created
  + resource "google_compute_address" "ip" {
      + address            = (known after apply)
      + address_type       = "EXTERNAL"
      + creation_timestamp = (known after apply)
      + effective_labels   = (known after apply)
      + id                 = (known after apply)
      + label_fingerprint  = (known after apply)
      + name               = "ecom-ip"
      + network_tier       = (known after apply)
      + prefix_length      = (known after apply)
      + project            = "heroviredacademics"
      + purpose            = (known after apply)
      + region             = "asia-south1"
      + self_link          = (known after apply)
      + subnetwork         = (known after apply)
      + terraform_labels   = (known after apply)
      + users              = (known after apply)
    }

  # google_compute_firewall.http will be created
  + resource "google_compute_firewall" "http" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-http"
      + network            = "ecom-vpc"
      + priority           = 100
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "0.0.0.0/0",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "80",
              + "3000",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_firewall.internal will be created
  + resource "google_compute_firewall" "internal" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-internal-services"
      + network            = "ecom-vpc"
      + priority           = 110
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "10.0.1.0/24",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "3001-3004",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_firewall.ssh will be created
  + resource "google_compute_firewall" "ssh" {
      + creation_timestamp = (known after apply)
      + destination_ranges = (known after apply)
      + direction          = (known after apply)
      + enable_logging     = (known after apply)
      + id                 = (known after apply)
      + name               = "allow-ssh"
      + network            = "ecom-vpc"
      + priority           = 120
      + project            = "heroviredacademics"
      + self_link          = (known after apply)
      + source_ranges      = [
          + "0.0.0.0/0",
        ]
      + target_tags        = [
          + "ecom-app",
        ]

      + allow {
          + ports    = [
              + "22",
            ]
          + protocol = "tcp"
        }
    }

  # google_compute_instance.vm will be created
  + resource "google_compute_instance" "vm" {
      + can_ip_forward          = false
      + cpu_platform            = (known after apply)
      + current_status          = (known after apply)
      + deletion_protection     = false
      + effective_labels        = (known after apply)
      + guest_accelerator       = (known after apply)
      + id                      = (known after apply)
      + instance_id             = (known after apply)
      + label_fingerprint       = (known after apply)
      + machine_type            = "e2-medium"
      + metadata_fingerprint    = (known after apply)
      + metadata_startup_script = <<-EOT
            #!/bin/bash
            exec > /var/log/ecom-setup.log 2>&1
            set -x
            
            apt-get update -y
            apt-get install -y docker.io
            systemctl enable --now docker
            
            docker network create ecom-net || true
            
            for svc in user:3001 products:3002 orders:3003 cart:3004; do
              name=${svc%%:*}
              port=${svc##*:}
              docker run -d --restart unless-stopped \
                --name $name-service --network ecom-net \
                -p $port:$port kaushikop03/ecom-$name:latest
            done
            
            docker run -d --restart unless-stopped \
              --name frontend --network ecom-net \
              -p 80:3000 -p 3000:3000 kaushikop03/ecom-frontend:latest
        EOT
      + min_cpu_platform        = (known after apply)
      + name                    = "ecom-app-vm"
      + project                 = "heroviredacademics"
      + self_link               = (known after apply)
      + tags                    = [
          + "ecom-app",
        ]
      + tags_fingerprint        = (known after apply)
      + terraform_labels        = (known after apply)
      + zone                    = "asia-south1-a"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + image                  = "ubuntu-os-cloud/ubuntu-2204-lts"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + size                   = 20
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)

      + scheduling (known after apply)
    }

  # google_compute_network.vpc will be created
  + resource "google_compute_network" "vpc" {
      + auto_create_subnetworks                   = false
      + delete_default_routes_on_create           = false
      + gateway_ipv4                              = (known after apply)
      + id                                        = (known after apply)
      + internal_ipv6_range                       = (known after apply)
      + mtu                                       = (known after apply)
      + name                                      = "ecom-vpc"
      + network_firewall_policy_enforcement_order = "AFTER_CLASSIC_FIREWALL"
      + numeric_id                                = (known after apply)
      + project                                   = "heroviredacademics"
      + routing_mode                              = (known after apply)
      + self_link                                 = (known after apply)
    }

  # google_compute_subnetwork.public will be created
  + resource "google_compute_subnetwork" "public" {
      + creation_timestamp         = (known after apply)
      + external_ipv6_prefix       = (known after apply)
      + fingerprint                = (known after apply)
      + gateway_address            = (known after apply)
      + id                         = (known after apply)
      + internal_ipv6_prefix       = (known after apply)
      + ip_cidr_range              = "10.0.1.0/24"
      + ipv6_cidr_range            = (known after apply)
      + name                       = "ecom-public-subnet"
      + network                    = (known after apply)
      + private_ip_google_access   = (known after apply)
      + private_ipv6_google_access = (known after apply)
      + project                    = "heroviredacademics"
      + purpose                    = (known after apply)
      + region                     = "asia-south1"
      + secondary_ip_range         = (known after apply)
      + self_link                  = (known after apply)
      + stack_type                 = (known after apply)
    }

  # google_project_service.compute will be created
  + resource "google_project_service" "compute" {
      + disable_on_destroy = false
      + id                 = (known after apply)
      + project            = "heroviredacademics"
      + service            = "compute.googleapis.com"
    }

Plan: 8 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + frontend_url = (known after apply)
  + ssh_command  = "gcloud compute ssh ecom-app-vm --zone asia-south1-a"
  + status_url   = (known after apply)

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

google_project_service.compute: Creating...
google_project_service.compute: Creation complete after 7s [id=heroviredacademics/compute.googleapis.com]
google_compute_address.ip: Creating...
google_compute_network.vpc: Creating...
google_compute_address.ip: Still creating... [00m10s elapsed]
google_compute_network.vpc: Still creating... [00m10s elapsed]
google_compute_address.ip: Still creating... [00m20s elapsed]
google_compute_network.vpc: Still creating... [00m20s elapsed]
google_compute_address.ip: Creation complete after 21s [id=projects/heroviredacademics/regions/asia-south1/addresses/ecom-ip]
google_compute_network.vpc: Creation complete after 23s [id=projects/heroviredacademics/global/networks/ecom-vpc]
google_compute_firewall.ssh: Creating...
google_compute_firewall.http: Creating...
google_compute_firewall.internal: Creating...
google_compute_subnetwork.public: Creating...
google_compute_firewall.http: Still creating... [00m10s elapsed]
google_compute_firewall.ssh: Still creating... [00m10s elapsed]
google_compute_firewall.internal: Still creating... [00m10s elapsed]
google_compute_subnetwork.public: Still creating... [00m10s elapsed]
google_compute_firewall.http: Still creating... [00m20s elapsed]
google_compute_firewall.ssh: Still creating... [00m20s elapsed]
google_compute_firewall.internal: Still creating... [00m20s elapsed]
google_compute_subnetwork.public: Still creating... [00m20s elapsed]
google_compute_subnetwork.public: Creation complete after 23s [id=projects/heroviredacademics/regions/asia-south1/subnetworks/ecom-public-subnet]
google_compute_instance.vm: Creating...
google_compute_firewall.http: Still creating... [00m30s elapsed]
google_compute_firewall.ssh: Still creating... [00m30s elapsed]
google_compute_firewall.internal: Still creating... [00m30s elapsed]
google_compute_firewall.ssh: Creation complete after 32s [id=projects/heroviredacademics/global/firewalls/allow-ssh]
google_compute_firewall.internal: Creation complete after 33s [id=projects/heroviredacademics/global/firewalls/allow-internal-services]
google_compute_firewall.http: Creation complete after 33s [id=projects/heroviredacademics/global/firewalls/allow-http]
google_compute_instance.vm: Still creating... [00m10s elapsed]
google_compute_instance.vm: Still creating... [00m20s elapsed]
google_compute_instance.vm: Creation complete after 25s [id=projects/heroviredacademics/zones/asia-south1-a/instances/ecom-app-vm]

Apply complete! Resources: 8 added, 0 changed, 0 destroyed.

Outputs:

frontend_url = "http://35.200.242.49"
ssh_command = "gcloud compute ssh ecom-app-vm --zone asia-south1-a"
status_url = "http://35.200.242.49/status"