# Comparativa de Systemd amb Kubernetes a l'entorn Edge

**Treball Final de Grau** — Grau en Enginyeria Informàtica
Escola Politècnica Superior, Universitat de Lleida · Desembre 2026

- **Autor:** XiaoLong Ji
- **Directors:** Oriol Agost Batalla i Jordi Mateo Fornés

Aquest repositori conté la **documentació** del TFG: la memòria en LaTeX, el resum i la presentació. El codi de l'experiment (playbooks d'Ansible, Quadlets, manifestos de K3s, protocols, scripts de benchmark i dades) és en un repositori separat:

➡️ **Codi i resultats:** [xji650/tfg-systemd-kubernetes](https://github.com/xji650/tfg-systemd-kubernetes)

## Resum

El treball quantifica el sobrecost que introdueix Kubernetes (K3s) en nodes Edge amb recursos limitats, comparat amb una arquitectura nativa basada en Systemd, Podman (Quadlets) i Ansible, executant inferència d'una CNN sobre MNIST amb PyTorch. Amb ZeroMQ + MessagePack com a protocol de comunicació, i sobre els mateixos Workers (2 vCPU, 4 GB de RAM):

| Mètrica | Systemd | K3s |
| :--- | ---: | ---: |
| RAM en repòs | 722,50 MB | 834,40 MB (+15 %) |
| Throughput | 9.053,76 img/s | 6.269,21 img/s (−31 %) |
| MTTR (sense l'execució anòmala) | 452,09 ms | 1.487,28 ms (×3,3) |
| Temps de desplegament | 218,67 s | 145,16 s |

Mitjanes de 10 sessions per plataforma. Els detalls, la metodologia i el tractament del valor atípic de K3s són als capítols 4 i 6 de la memòria.

## Estructura

```
thesis/          Memòria en LaTeX (main.tex, capítols, figures, bibliografia)
  main.pdf       Memòria compilada (versió final)
docs/            Resum del TFG (PDF i DOCX)
presentation/    Diapositives de la defensa (Beamer)
data/            Informació sobre el conjunt de dades (MNIST)
Makefile         Compilació de la memòria
Dockerfile, docker-compose.yml, flake.nix, .devcontainer/
                 Entorns reproduïbles per compilar sense instal·lar LaTeX
```

## Compilar la memòria

La memòria es compila amb **LuaLaTeX** i BibTeX.

```bash
make            # genera thesis/main.pdf
make slides     # genera presentation/slides.pdf
make clean      # esborra els fitxers auxiliars
```

Sense LaTeX instal·lat:

```bash
docker compose run --rm thesis     # amb Docker
nix build                          # amb Nix (deixa el PDF a ./result/main.pdf)
```

## Citació

Vegeu [`CITATION.cff`](CITATION.cff). GitHub mostra l'opció *Cite this repository* a partir d'aquest fitxer.

## Llicència

MIT (vegeu el repositori de codi).
