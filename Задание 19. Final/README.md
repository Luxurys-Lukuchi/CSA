# Задание 19. Реализация SGEMM (C + AVX2/FMA + OpenMP)

Высокопроизводительная реализация умножения квадратных матриц одинарной точности $C = A \cdot B$ (`float32`, little-endian, row-major) с трёхуровневым кэш-блокированием (GotoGEMM/BLIS), упаковкой панелей, микроядром **AVX2+FMA $6 \times 16$** и многопоточностью **OpenMP** с приватной упаковкой панели `A` в L2 каждого ядра (`v6_omp_private_packA.c`).

Подробный анализ экспериментов, таблица корректности, Roofline-модель и графики находятся в **[`REPORT.md`](./REPORT.md)**.

---


![SGEMM tierlist](sgemm_tierlist.png)



## Зависимости

* ОС: Linux или WSL2 (Ubuntu) на процессоре x86-64 с поддержкой **AVX2** и **FMA**.
* Компилятор: `gcc` с поддержкой C17 и OpenMP (`libgomp`), проверено на `gcc 15.2.0` (Ubuntu / WSL2).
* Для автоматической проверки и графиков (опционально): Python 3.12+, `numpy`, `matplotlib`.

---

## Сборка и запуск по контракту

В Linux / WSL2 из корня репозитория:

```bash
chmod +x build.sh run.sh
./build.sh
./run.sh N A.bin B.bin C.bin
```

* `build.sh` компилирует финальную версию (`v6_omp_private_packA.c` + `main.c`) в `build/sgemm` с флагами `-O3 -march=native -mavx2 -mfma -fopenmp -std=c17 -Wall -Wextra -Wpedantic`.
* `run.sh` проверяет аргументы и запускает `build/sgemm N A.bin B.bin C.bin`. Входные файлы `A.bin` и `B.bin` не изменяются, выходной файл `C.bin` полностью перезаписывается, при успехе возвращается код `0`.
* Для оптимальной привязки потоков на многоядерных системах рекомендуется:

```bash
OMP_NUM_THREADS=6 OMP_PROC_BIND=close OMP_PLACES=cores ./run.sh N A.bin B.bin C.bin
```

Запуск из Windows PowerShell через WSL:

```powershell
wsl bash ./build.sh
wsl env OMP_NUM_THREADS=6 OMP_PROC_BIND=close OMP_PLACES=cores bash ./run.sh 1024 data/A.bin data/B.bin data/C.bin
```

---

## Проверка корректности

```powershell
# Независимая проверка корректности ./run.sh (эталон в double, норма Фробениуса <= 1e-4)
python check.py --cmd "wsl bash ./run.sh" --sizes "1,7,64,257,1000,1023,1025,1920"
```

---

## Состав репозитория

* `build.sh`, `run.sh` — сборка и контрактный запуск финальной реализации.
* `build_all.sh` — сборка всех промежуточных версий (`v0`–`v6`) и бенчмарка памяти `bw_bench`.
* `REPORT.md` — полный технический отчёт с измерениями, Roofline-анализом и графиками.
* `sgemm.h`, `main.c` — общий интерфейс, файловый I/O и встроенный бенчмарк (`--bench`, `--profile`).
* `v0_ijk.c` — базовая наивная реализация `ijk`.
* `v1_ikj.c` — перестановка циклов `ikj` (последовательный обход памяти).
* `v2_blocked.c` — кэш-тайлинг $64 \times 64 \times 64$.
* `v3a_avx2_nopack.c` — микроядро AVX2+FMA $6 \times 16$ без упаковки панелей.
* `v3_avx2_pack.c` — однопоточный GotoGEMM/BLIS (упаковка `pack_A`/`pack_B` + микроядро $6 \times 16$).
* `v4_omp_avx2.c` — OpenMP поверх общего `packA` (2 барьера на макро-блок `MC`).
* `v5_omp_tuned.c` — экспериментальная версия с ручной развёрткой $k \times 4$ и `_mm_prefetch` (отклонена).
* `v6_omp_private_packA.c` — **финальная версия**: OpenMP с приватным `packA` в L2 каждого потока и порядком `ir -> jr`.
* `bw_bench.c` — замер пропускной способности ОЗУ (STREAM Triad) для Roofline.
* `check.py`, `run_experiments.py`, `plot_report.py`, `inspect_asm.py`, `parse_uprof.py` — скрипты валидации, замеров, разбора ассемблера/PMU и построения графиков.
* `correctness.csv`, `benchmarks.csv`, `stream_bw.csv`, `v0_report.csv` — сырые таблицы замеров и отчёт AMD uProf.
* `fig1_evolution.png`, `fig2_scaling.png`, `fig3_sizes.png`, `fig4_roofline.png` — графики отчёта.
