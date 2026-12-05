# Practical 12 — Cloud Computing Service Models (IaaS, PaaS, SaaS) and a Cloud-Based Practical Activity

## Objective
Understand the cloud service models IaaS, PaaS and SaaS and perform a simple cloud-based activity for each.

## Theory
| Model | Meaning | Example |
|---|---|---|
| **IaaS** — Infrastructure as a Service | rent virtual machines, storage and networks | Google Compute Engine, Amazon EC2 |
| **PaaS** — Platform as a Service | develop and deploy applications without managing servers | Google App Engine, Azure App Service |
| **SaaS** — Software as a Service | use ready-made software through the Internet | Gmail, Google Docs, Microsoft 365 |

IaaS → Infrastructure, PaaS → Platform, SaaS → Software.

## Part A — IaaS (Google Compute Engine)
1. Open Google Cloud Console → **Compute Engine → VM instances → Create instance**.
2. Name: `cloud-lab`, OS: Ubuntu Linux, basic machine type → **Create**.
3. Click **SSH** to open the Linux terminal of the VM.
4. Run the commands in `iaas_commands.sh` (pwd, ls, mkdir, cd, echo, cat).

## Part B — PaaS (Google App Engine)
Open Google App Engine. The platform lets developers deploy an application without managing the physical server or most of the infrastructure.

## Part C — SaaS (Google Docs)
Open Google Docs, create a new document, type a few lines, save and share it. No server or operating system has to be managed.

## Files
- `iaas_commands.sh` — Linux commands run on the cloud VM.

## Result
IaaS, PaaS and SaaS were studied; IaaS was demonstrated by creating a cloud VM, PaaS and SaaS through cloud platforms and online software.
