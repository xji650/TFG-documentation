# data/

El projecte utilitza el conjunt de dades públic **MNIST** (dígits manuscrits, 28×28 píxels).

No cal descarregar res manualment: els scripts del [repositori de codi](https://github.com/xji650/tfg-systemd-kubernetes) el descarreguen automàticament al node *Master* amb `torchvision.datasets.MNIST` (carpeta `./data`).

- **Entrenament:** conjunt de *train* de MNIST, dividit 80 % entrenament / 20 % validació.
- **Benchmarks:** les 2.000 primeres imatges del conjunt de *test*, repartides entre els dos *Workers* (1.000 per node).
