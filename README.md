# Kubernetes One

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/kubernetes-one"><img src="docs/covers/kubernets-one.png" alt="Capa Kubernetes One" width="280"></a>
</p>


Em Goiânia, 23 clientes e 41 servidores. Um resultado publicado às 14h derrubou o site enquanto máquinas pagas esperavam ociosas. Os manifestos deste laboratório acompanham o livro: Pod, Deployment, Service, Gateway, Helm, Argo CD. O cluster (kind, ou o que o capítulo pedir) fica na sua máquina.

<p align="center">
  <a href="https://www.pensarbem.com.br/kubernetes-one"><img src="https://img.shields.io/badge/Prévia-Pensar_Bem-009739?style=for-the-badge" alt="Prévia e compra"></a>
</p>


## Arquitetura


```mermaid
flowchart LR
  YAML[Manifesto] --> API[API server]
  API --> DEP[Deployment]
  DEP --> POD[Pods]
  POD --> SVC[Service]
```


## Como acompanhar o livro

Este título ensina a ferramenta no próprio ambiente — o terminal, o cluster, a conta. Abra `pt/capitulos/` no capítulo que está lendo e rode o exemplo; o livro mostra a saída esperada.


O código em português está em [`pt/`](pt/). `capitulos/` acompanha o livro; `projeto-final/`, quando existe, é o sistema no último capítulo.


## Com quem este livro conversa

- **[Docker One](../docker-one/)** — o container que o Pod embrulha
- **[Linux One](../linux-one/)** — o nó é um Linux
- **[CI/CD One](../cicd-one/)** — o pipeline que aplica o manifesto
- **[Cloud One](../cloud-one/)** — onde o cluster de produção mora
- **[Git One](../git-one/)** — o GitOps do Argo CD começa no commit


## Licença

O código é MIT (Thiago Nogueira / Editora Pensar Bem). O texto, as capas e as artes dos livros são da editora.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [catálogo de tecnologia](https://www.pensarbem.com.br/tecnologia)
