# Kubernetes One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/kubernetes-one"><img src="../docs/covers/kubernets-one.png" alt="Capa Kubernetes One" width="280"></a>
</p>


In Goiânia, 23 clients and 41 servers. A 2 p.m. result took the site down while paid machines sat idle. The manifests in this lab follow the book: Pod, Deployment, Service, Gateway, Helm, Argo CD. The cluster (kind, or whatever the chapter asks) runs on your machine.

<p align="center">
  <a href="https://www.pensarbem.com.br/kubernetes-one"><img src="https://img.shields.io/badge/Preview-Pensar_Bem-009739?style=for-the-badge" alt="Preview"></a>
</p>


## Architecture


```mermaid
flowchart LR
  YAML[Manifesto] --> API[API server]
  API --> DEP[Deployment]
  DEP --> POD[Pods]
  POD --> SVC[Service]
```


## Follow the book

This title teaches the tool on your machine — the terminal, the cluster, the account. Open `pt/capitulos/` at the chapter you are reading and run the example. The book shows the expected output.


Portuguese sources are in [`pt/`](../pt/). `capitulos/` follows the book. `projeto-final/`, if it's there, is the system at the last chapter.


## How this book connects

- **[Docker One](../docker-one/)** — the container the Pod wraps
- **[Linux One](../linux-one/)** — the node is Linux
- **[CI/CD One](../cicd-one/)** — the pipeline that applies the manifest
- **[Cloud One](../cloud-one/)** — where the production cluster lives
- **[Git One](../git-one/)** — Argo CD GitOps starts at the commit


## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
