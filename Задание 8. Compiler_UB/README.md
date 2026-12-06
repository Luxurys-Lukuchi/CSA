# Задание 8. Компилятор и неопределённое поведение

**Итог:** исследовано влияние флагов оптимизации GCC 15.2 (ускорение сложения массивов в **$3.54\times$** на `-O3 -march=native` за счёт AVX2), продемонстрированы все 7 классов неопределённого поведения (UB) с разбором ассемблера, проверены возможности и слепые зоны **UBSan, ASan, MSan, LSan, TSan и Valgrind** (включая стороннюю библиотеку `.so` и замер накладных расходов: ASan $1.64\times$, UBSan $1.88\times$, Valgrind $8.79\times$), а также изучены `restrict`, контракты C++23/GCC и `inline asm`.

---

## Оглавление

1. [Система и условия эксперимента](#1-система-и-условия-эксперимента)
2. [Навигация по файлам репозитория](#2-навигация-по-файлам-репозитория)
3. [Пункт 1. Флаги компиляции (`optbench.c`)](#3-пункт-1-флаги-компиляции-optbenchc)
4. [Пункт 2. UB без санитайзеров и с UBSan](#4-пункт-2-ub-без-санитайзеров-и-с-ubsan)
5. [Пункты 3–4. ASan, MSan, LSan и TSan](#5-пункты-34-asan-msan-lsan-и-tsan)
6. [Пункт 5. Valgrind: обычная сборка, библиотеки и цена инструментов](#6-пункт-5-valgrind-обычная-сборка-библиотеки-и-цена-инструментов)
7. [Пункт 6. Алиасинг и `restrict`](#7-пункт-6-алиасинг-и-restrict)
8. [Пункт 7. Контракты](#8-пункт-7-контракты)
9. [Пункт 8. Inline asm](#9-пункт-8-inline-asm)
10. [Ответы на контрольные вопросы](#10-ответы-на-контрольные-вопросы)

---

## 1. Система и условия эксперимента

| Параметр | Значение |
|---|---|
| Процессор | AMD Ryzen 5 4600H with Radeon Graphics (6 ядер / 12 потоков, Zen 2, `sse4_2`, `avx`, `avx2`) |
| Кэш CPU (в WSL2) | L1d: $6 \times 32\text{ КиБ}$; L2: $6 \times 512\text{ КиБ}$; L3: $4\text{ МиБ}$ (1 CCX) |
| Операционная система | Ubuntu 26.04.1 LTS (WSL2, Linux `6.18.58.1-microsoft-standard-WSL2 x86_64`) поверх Windows 11 |
| Компиляторы | `gcc`/`g++` `15.2.0` (`Ubuntu 15.2.0-16ubuntu1`); `clang`/`clang++` `21.1.8` (`6ubuntu1`) |
| Инструменты | `valgrind-3.26.0`, `binutils` (`objdump`, `size`), Python `3.14` + `matplotlib 3.10.7` |

*Примечание:* работа выполнялась в WSL2 (Ubuntu), поскольку `MSan`, `LSan`, `TSan`, `stack-use-after-return`, ELF-библиотеки `.so` и `Valgrind` требуют Linux-окружения.

---

## 2. Навигация по файлам репозитория

Все исходники, скрипты графиков и изображения лежат в корне папки `Задание 8. Compiler_UB`:

| Раздел задания | Файлы |
|---|---|
| **1. Флаги компиляции** | [`optbench.c`](./optbench.c), [`plot_flags.py`](./plot_flags.py), [`flags_perf.png`](./flags_perf.png) |
| **2. 7 программ с UB** | [`ub1_signed_overflow.c`](./ub1_signed_overflow.c), [`ub2_neg_shift.c`](./ub2_neg_shift.c), [`ub3_overshift.c`](./ub3_overshift.c), [`ub4_null_deref.c`](./ub4_null_deref.c), [`ub5_oob_loop.c`](./ub5_oob_loop.c), [`ub6_strict_aliasing.c`](./ub6_strict_aliasing.c), [`ub7_uninit.c`](./ub7_uninit.c) |
| **3. ASan** | [`heap.c`](./heap.c), [`stack.c`](./stack.c), [`global.c`](./global.c), [`uaf.c`](./uaf.c), [`uar.c`](./uar.c) |
| **4. MSan, LSan, TSan** | [`uninit.c`](./uninit.c), [`uninit_msan_demo.c`](./uninit_msan_demo.c), [`leak.c`](./leak.c), [`race.cpp`](./race.cpp) |
| **5. Valgrind и оверхед** | [`lib.c`](./lib.c), [`main.c`](./main.c), [`overhead.c`](./overhead.c), [`plot_overhead.py`](./plot_overhead.py), [`overhead_comparison.png`](./overhead_comparison.png) |
| **6. Алиасинг и `restrict`** | [`alias.c`](./alias.c), [`overlap.c`](./overlap.c) |
| **7. Контракты** | [`assume.cpp`](./assume.cpp), [`align.c`](./align.c), [`unreachable.c`](./unreachable.c) |
| **8. Inline asm** | [`add_asm.c`](./add_asm.c), [`rdtsc_bench.c`](./rdtsc_bench.c), [`volatile_asm.c`](./volatile_asm.c) |

---

## 3. Пункт 1. Флаги компиляции (`optbench.c`)

Написан бенчмарк [`optbench.c`](./optbench.c) для сложения массивов `int32_t a[N], b[N], c[N]` ($N = 10^6$, 12 МБ в `.bss`) с функцией `add_arrays` (`__attribute__((noinline))`), 5 прогонами через `clock_gettime(CLOCK_MONOTONIC, ...)` и записью `a[N - 1]` в `volatile int32_t sink`.

```bash
gcc -O0 optbench.c -o opt_O0
gcc -O1 optbench.c -o opt_O1
gcc -O2 optbench.c -o opt_O2
gcc -O3 optbench.c -o opt_O3
gcc -O3 -march=native optbench.c -o opt_native
for b in O0 O1 O2 O3 native; do echo -n "$b: "; ./opt_$b; done
size opt_O0 opt_O1 opt_O2 opt_O3 opt_native
```

| Флаги | Прогоны (нс/эл) | Медиана | Мин | `.text` (Б) | Векторные регистры и инструкции | Ускорение к `-O0` |
|---|---|---:|---:|---:|---|---:|
| `-O0` | `1.9553, 2.3962, 2.5977, 2.5178, 2.5824` | **$2.5178$** | $1.9553$ | `2682` | нет (скалярный стек) | $1.00\times$ |
| `-O1` | `0.8683, 0.8551, 0.7766, 0.8984, 0.9695` | **$0.8683$** | $0.7766$ | `2407` | нет (скалярные регистры) | $2.90\times$ |
| `-O2` | `1.0763, 0.9522, 0.8605, 0.9796, 0.8073` | **$0.9522$** | $0.8073$ | `2596` | нет (скалярные регистры) | $2.64\times$ |
| `-O3` | `0.8853, 1.0729, 0.9728, 1.1492, 0.8386` | **$0.9728$** | $0.8386$ | `3172` | `xmm0..xmm2` (`movdqu`, `paddd`) | $2.59\times$ |
| `-O3 -march=native` | `0.8882, 0.8050, 0.6891, 0.6852, 0.7112` | **$0.7112$** | $0.6852$ | `3256` | `xmm0`, `ymm0` (`vmovdqu`, `vpaddd`) | **$3.54\times$** |

![Зависимость времени сложения массивов и размера .text от флагов](./flags_perf.png)

### Выводы по пункту 1
* **Выбор медианы:** из 5 прогонов выбрана **медиана**, поскольку в многозадачной ОС (Windows + WSL2) отдельные запуски подвержены разовым вытеснениям планировщика и колебаниям турбо-частоты; медиана устойчива к единичным выбросам (минимум, напротив, занижает типичную стоимость, если один прогон случайно попал на «горячий» пик частоты).
* **Где реальный выигрыш:** основной скачок ($2.90\times$) даёт `-O1` за счёт переноса индексной переменной и указателей из стека в регистры (при этом секция `.text` даже уменьшается с `2682` до `2407 Б`). Второй реальный выигрыш даёт `-O3 -march=native` ($0.7112\text{ нс/эл}$, $3.54\times$), где включаются 256-битные AVX2-инструкции (`ymm0`, `vmovdqu`, `vpaddd`, по 8 `int32` за операцию), эффективнее загружающие контроллер памяти.
* **Почему `-O3` может быть медленнее `-O2`/`-O1`:** суммарный объём массивов ($12\text{ МБ}$) превышает L3 ($4\text{ МБ}$), поэтому задача memory-bound. На `-O3` GCC увеличил код до `3172 Б`, добавил пролог с рантайм-проверками алиасинга и хвостовой скалярный цикл, а 128-битный SSE2 без `restrict` не ускорил упёршийся в память поток; в более крупных программах агрессивный inlining и развёртка циклов на `-O3` дополнительно вызывают промахи в L1i-кэше инструкций.
* **Почему `-O3 -march=native` не переносим:** компилятор генерирует инструкции, специфичные для микроархитектуры сборочной машины (здесь `AVX2`, `BMI2`, `FMA` ядра Zen 2). На более старом процессоре x86-64 (например, без AVX2) выполнение такой инструкции мгновенно завершится сигналом `SIGILL` (Illegal instruction).

---

## 4. Пункт 2. UB без санитайзеров и с UBSan

Семь изолированных программ собраны как C17 (`gcc -std=c17 -O0`/`-O2`) и проверены под UBSan (`gcc -std=c17 -O1/-O2 -g -fsanitize=undefined -fno-sanitize-recover=all`).

| # | Программа / UB | `-O0` | `-O2` | UBSan (`-O1` / `-O2`) | Что сделал компилятор на `-O2` |
|---|---|---|---|---|---|
| 1 | [`ub1_signed_overflow.c`](./ub1_signed_overflow.c): `x + 1 > x` при `INT_MAX` | `1` | `1` | **Пропустил** (`-O1` и `-O2`) | Свернул в константу `1` ещё на фронтенде (даже на `-O0`) |
| 2 | [`ub2_neg_shift.c`](./ub2_neg_shift.c): `-1 << 8` (C17 vs C++20) | `-256` | `-256` | **Поймал** (`ub2:5:14`), в C++20 чисто | `shl eax, 8` (в C++20 сдвиг отрицательного влево определён) |
| 3 | [`ub3_overshift.c`](./ub3_overshift.c): `1ULL << 64` | `0` | `0` | **Поймал** (`ub3:6:14`) | Свернул в константу `0` (`xor eax, eax`), хотя x86 `shl` даёт `1` |
| 4 | [`ub4_null_deref.c`](./ub4_null_deref.c): `*p`, затем `if (p == NULL)` | `SIGSEGV` | `SIGSEGV` | **Поймал** (`ub4:5:9`) | Полностью удалил ветку `if (p == NULL)` |
| 5 | [`ub5_oob_loop.c`](./ub5_oob_loop.c): `contains(42)` с `i <= 10` | `0` | **`1`** | **Поймал** (`ub5:8:21`) | **Удалил весь цикл** и вернул константу `1` (`mov eax, 1`) |
| 6 | [`ub6_strict_aliasing.c`](./ub6_strict_aliasing.c): `foo(int*, short*)` с `&i` | `10` (`i=10`) | **`5`** (`i=10`) | **Пропустил** (`-O1` и `-O2`) | Не перечитал `*x`, вернул константу `5` по strict aliasing |
| 7 | [`ub7_uninit.c`](./ub7_uninit.c): чтение неиниц. `int x` | `0x25270160` | `0` | **Пропустил** (`-O1` и `-O2`) | Свернул в `xor eax, eax` (`0`) |

### Ключевые фрагменты ассемблера (`objdump -d -M intel`)

```asm
; ub1_signed_overflow (-O0 и -O2 одинаково свернуты в константу 1):
<f>:
    endbr64
    mov    eax, 0x1
    ret

; ub4_null_deref (-O2: проверка p == NULL удалена):
<check_after_deref>:
    endbr64
    mov    eax, DWORD PTR [rdi]
    ret

; ub5_oob_loop (-O2: весь цикл по elements[10] удалён, т.к. i == 10 — UB):
<contains>:
    endbr64
    mov    eax, 0x1
    ret

; ub6_strict_aliasing (-O2: запись через short* игнорируется при возврате *x):
<foo>:
    endbr64
    mov    eax, 0xa
    mov    DWORD PTR [rdi], 0x5
    mov    WORD PTR [rsi], ax
    mov    eax, 0x5
    ret
```

### Ключевые строки вывода UBSan

```text
ub2_neg_shift.c:5:14: runtime error: left shift of negative value -1
ub3_overshift.c:6:14: runtime error: shift exponent 64 is too large for 64-bit type 'long unsigned int'
ub4_null_deref.c:5:9: runtime error: load of null pointer of type 'int'
ub5_oob_loop.c:8:21: runtime error: index 10 out of bounds for type 'int [10]'
```

### Выводы по пункту 2
* **Свёртка в константу до выполнения:** произошла в случаях **#1** (`x + 1 > x -> 1`, причём в GCC 15 это делает `fold-const` ещё на фронтенде, из-за чего даже `-O0` и `-fsanitize=undefined` не видят переполнения), **#3** (`x << 64 -> 0`), **#5** (раз итерация `i == 10` невозможна в корректной программе, компилятор доказал, что функция «обязана» найти `x` раньше и вернуть `1`) и **#7** (`read_uninit -> 0`).
* **C17 против C++20 в случае #2:** в C17 сдвиг отрицательного знакового числа влево — UB (UBSan сработал на строке 5). При сборке `g++ -std=c++20 -fsanitize=undefined` программа завершилась с `exit=0` без предупреждений, так как C++20 зафиксировал представление в дополнительном коде и определил `E1 << E2` через умножение по модулю $2^N$.
* **Почему UBSan пропустил #1, #6 и #7:** в #1 выражение свернулось раньше вставки проверок санитайзера; в #6 UBSan не отслеживает эффективные типы объектов в памяти (strict aliasing); в #7 UBSan не хранит теневую память инициализации для скалярных `int` (для этого нужны MSan или Valgrind).

---

## 5. Пункты 3–4. ASan, MSan, LSan и TSan

### Команды сборки

```bash
# ASan (GCC 15.2 и Clang 21.1 для UAR)
gcc -O0 -g -fno-omit-frame-pointer -fsanitize=address heap.c -o heap_asan_O0
gcc -O1 -g -fno-omit-frame-pointer -fsanitize=address heap.c -o heap_asan_O1
gcc -O1 -g -fno-omit-frame-pointer -fsanitize=address stack.c -o stack_asan
gcc -O1 -g -fno-omit-frame-pointer -fsanitize=address global.c -o global_asan
gcc -O1 -g -fno-omit-frame-pointer -fsanitize=address uaf.c -o uaf_asan
clang -O0 -g -fsanitize=address -fsanitize-address-use-after-return=always uar.c -o uar_asan
ASAN_OPTIONS=detect_stack_use_after_return=1 ./uar_asan

# MSan, LSan, TSan
clang -O1 -g -fsanitize=memory -fsanitize-memory-track-origins uninit_msan_demo.c -o uninit_msan_demo
gcc -O1 -g -fsanitize=address leak.c -o leak_asan
g++ -O1 -g -fsanitize=thread -pthread race.cpp -o race_tsan_gcc
```

### Сокращённые выводы санитайзеров

**3.1 [`heap.c`](./heap.c) (ASan `-O0` vs `-O1`):**
```text
ERROR: AddressSanitizer: heap-buffer-overflow on address 0x780fbafe0028
WRITE of size 1 at 0x780fbafe0028 thread T0
0x780fbafe0028 is located 8 bytes after 16-byte region [0x780fbafe0010,0x780fbafe0020)
SUMMARY: AddressSanitizer: heap-buffer-overflow heap.c:6 in main
```
На `-O1` программа завершилась с `exit=0` без ошибок: оптимизатор увидел, что записанное в `p[24]` значение нигде не читается, и выкинул и запись, и пару `malloc`/`free` (dead store elimination) до инструментирования. Аналогично в `stack.c` с константным `int local[100] = {0}` на `-O1` GCC свернул чтение в `0`; после заполнения массива в цикле `local[i] = i + argc` ASan поймал ошибку.

**3.2 [`stack.c`](./stack.c) (ASan):**
```text
ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7a5e065f01c4
READ of size 4 at 0x7a5e065f01c4 thread T0
    [48, 448) 'local' (line 5) <== Memory access at offset 452 overflows this variable
SUMMARY: AddressSanitizer: stack-buffer-overflow stack.c:7 in main
```

**3.3 [`global.c`](./global.c) (ASan):**
```text
ERROR: AddressSanitizer: global-buffer-overflow on address 0x59bf5ce11274
READ of size 4 at 0x59bf5ce11274 thread T0
0x59bf5ce11274 is located 4 bytes after global variable 'a' defined in 'global.c:3:5' of size 400
SUMMARY: AddressSanitizer: global-buffer-overflow global.c:7 in main
```

**3.4 [`uaf.c`](./uaf.c) (ASan):**
```text
ERROR: AddressSanitizer: heap-use-after-free on address 0x73892c1e0010
READ of size 4 at 0x73892c1e0010 thread T0
SUMMARY: AddressSanitizer: heap-use-after-free uaf.c:9 in main
```

**3.5 [`uar.c`](./uar.c) (Clang ASan):**
```text
ERROR: AddressSanitizer: stack-use-after-return on address 0x7360f9b00020
READ of size 4 at 0x7360f9b00020 thread T0
Address 0x7360f9b00020 is located in stack of thread T0 at offset 32 in frame
SUMMARY: AddressSanitizer: stack-use-after-return (uar_asan+0x115c1c)
```

**4.1 [`uninit.c`](./uninit.c) / [`uninit_msan_demo.c`](./uninit_msan_demo.c) (MSan vs ASan):**
```text
WARNING: MemorySanitizer: use-of-uninitialized-value
  Uninitialized value was created by an allocation of 'a' in the stack frame
SUMMARY: MemorySanitizer: use-of-uninitialized-value (uninit_msan_demo+0xd062b)
```
ASan на том же коде завершился с `exit=0`. В варианте без `noinline`-функции инициализации (`uninit.c`) Clang 21 на `-O1` свернул ветвление по `poison`-значению до проверок MSan; вынос `init_second(a)` в `uninit_msan_demo.c` запретил свёртку и активировал диагностику MSan.

**4.2 [`leak.c`](./leak.c) (LSan в составе ASan):**
```text
ERROR: LeakSanitizer: detected memory leaks
Direct leak of 10 byte(s) in 1 object(s) allocated from:
    #0 in malloc
    #1 in make_leak leak.c:6
SUMMARY: AddressSanitizer: 10 byte(s) leaked in 1 allocation(s).
```

**4.3 [`race.cpp`](./race.cpp) (TSan):**
```text
WARNING: ThreadSanitizer: data race
  Read of size 1 at 0x555555558152 by thread T2:
    #0 operator() race.cpp:15
  Previous write of size 1 at 0x555555558152 by thread T1:
    #0 operator() race.cpp:9
SUMMARY: ThreadSanitizer: data race race.cpp:15 in operator()
```

### Выводы по пункту 4
* **Почему ASan не ловит неинициализированную память:** теневая память ASan хранит только **адресуемость** (гранулярность 8 байт — выделена ли память или это redzone/quarantine), но не хранит побитовый статус инициализации.
* **Что сообщает MSan:** отслеживает побитовую теневую карту инициализации и сообщает о моменте **наблюдаемого использования** неинициализированного значения (ветвление `if`, системный вызов), а с `-fsanitize-memory-track-origins` указывает, где именно был выделен неинициализированный объект.
* **LSan vs Valgrind `--leak-check=full`:** LSan запускает поиск недостижимых блоков в куче один раз перед завершением процесса практически без замедления исполнения, тогда как Valgrind перехватывает каждую машинную инструкцию через двоичную трансляцию (замедление в разы), зато классифицирует утечки детальнее (`definitely`, `indirectly`, `possibly`, `still reachable`) и работает без пересборки.
* **Гонка в TSan и `volatile`:** TSan обнаружил несинхронизированную запись `flag1 = true` в потоке `T1` (строка 9) и чтение `while (!flag1)` в потоке `T2` (строка 15). Квалификатор `volatile` лишь запрещает компилятору кэшировать переменную в регистре и выкидывать обращения к ней; он **не гарантирует атомарность**, не вставляет барьеры памяти (memory ordering) и не создаёт отношения *happens-before* в модели памяти C++11 — для синхронизации нужен `std::atomic<bool>`.

---

## 6. Пункт 5. Valgrind: обычная сборка, библиотеки и цена инструментов

### Команды сборки и запуска

```bash
gcc -O0 -g heap.c -o heap && valgrind --leak-check=full ./heap
gcc -O0 -g leak.c -o leak && valgrind --leak-check=full ./leak
gcc -O0 -g uninit.c -o uninit && valgrind ./uninit
g++ -O1 -g -pthread race.cpp -o race && valgrind --tool=helgrind ./race
gcc -O1 -g stack.c -o stack && valgrind ./stack
gcc -O1 -g global.c -o global && valgrind ./global
```

### Ключевые строки вывода Valgrind

```text
[heap]     Invalid write of size 1 at main (heap.c:6)
           Address 0x4a91058 is 8 bytes after a block of size 16 alloc'd
[leak]     10 bytes in 1 blocks are definitely lost (make_leak, leak.c:6)
[uninit]   Conditional jump or move depends on uninitialised value(s) at main (uninit.c:7)
[helgrind] Possible data race during read of size 1 by thread #3 (race.cpp:15)
           This conflicts with a previous write of size 1 by thread #2 (race.cpp:9)
[stack]    Conditional jump or move depends on uninitialised value(s) (4 errors — следствие в printf)
[global]   ERROR SUMMARY: 0 errors from 0 contexts
```

### Сравнение с санитайзерами и эксперимент с `libfoo.so`
1. **Valgrind на бинарнике с ASan:** запуск `valgrind ./heap_asan_O0` завершился отказом инициализации ASan: `ASan runtime does not come first in initial library list`. Оба инструмента конфликтуют за перехват `malloc`/динамического загрузчика и резервирование огромных областей виртуальной памяти под теневые карты.
2. **Почему Valgrind не видит выход за границы стека и глобальных переменных:** Valgrind анализирует готовый машинный код (бинарную трансляцию), в котором границы отдельных локальных и глобальных массивов уже стёрты — процессор видит лишь смещения от `rsp`/`rip` внутри единого фрейма стека или секции `.bss`. Чтобы вставить красные зоны (redzones) между переменными, нужно участие **компилятора** (как делает ASan). В `stack` Valgrind поймал лишь побочный эффект (передачу неинициализированных байтов в `printf`), а в `global` промолчал.
3. **Динамическая библиотека `libfoo.so` ([`lib.c`](./lib.c) + [`main.c`](./main.c)):**
   * `libfoo.so` **без ASan** + `main` с ASan $\rightarrow$ `main finished` (`exit=0`, **ошибка пропущена**): хотя `malloc` был перехвачен рантаймом ASan, сама инструкция записи `p[24] = 99` внутри неинструментированной библиотеки не содержит проверки теневой памяти.
   * `libfoo.so` **без ASan** + обычный `main` под **Valgrind** $\rightarrow$ **поймана** (`Invalid write of size 1 at buggy_lib_func (lib.c:6)`): Valgrind транслирует и проверяет весь исполняемый машинный код процесса, включая сторонние `.so`.
   * `libfoo.so` **с ASan** + `main` с ASan $\rightarrow$ **поймана** (`heap-buffer-overflow` в `lib.c:6`).

### Цена инструментов ([`overhead.c`](./overhead.c), сумма $10^8$ `int32`, `-O2`, 5 прогонов)

| Конфигурация | Прогоны (мс) | Медиана (мс) | Замедление |
|---|---|---:|---:|
| Обычная (`gcc -O2 -g`) | `49.01, 49.55, 59.87, 45.86, 55.60` | **$49.55$** | $1.00\times$ |
| ASan (`-fsanitize=address`) | `109.22, 81.26, 80.44, 80.99, 82.02` | **$81.26$** | **$1.64\times$** |
| UBSan (`-fsanitize=undefined`) | `92.75, 93.96, 92.67, 93.31, 94.26` | **$93.31$** | **$1.88\times$** |
| Valgrind Memcheck | `449.63, 446.74, 432.22, 430.03, 435.59` | **$435.59$** | **$8.79\times$** |

![Сравнение замедления инструментов на CPU-bound цикле](./overhead_comparison.png)

*Примечание:* в этом цикле UBSan ($1.88\times$) оказался немного медленнее ASan ($1.64\times$), поскольку знаковое сложение `s += arr[i]` на каждой итерации вынуждает UBSan вставлять проверку флага переполнения `OF` и препятствует автовекторизации цикла, тогда как ASan проверяет теневую память потоково и остаётся ограничен в основном пропускной способностью кэша/ОЗУ. Valgrind замедлил цикл почти в **$8.8\times$** (на менее memory-bound задачах с ветвлениями и вызовами замедление достигает $15\text{–}30\times$).

### Сводная таблица сравнения инструментов

| Инструмент | Heap OOB / UAF | Stack / Global OOB | Stack UAR | Uninit read | Leaks | Data race | Arithmetic UB | Чужие `.so` без пересборки | Замедление (замер) |
|---|---|---|---|---|---|---|---|---|---|
| **UBSan** | Нет | Стат. массивы | Нет | Нет | Нет | Нет | **Да** | Нет | $1.88\times$ |
| **ASan (+LSan)** | **Да** | **Да** | **Да** (Clang) | Нет | **Да** | Нет | Нет | Нет | $1.64\times$ |
| **MSan** | Нет | Нет | Нет | **Да** | Нет | Нет | Нет | Нет (нужна пересборка всех либ) | $\approx 2\text{–}4\times$ |
| **TSan** | Нет | Нет | Нет | Нет | Нет | **Да** | Нет | Ограниченно | $\approx 5\text{–}15\times$ |
| **Valgrind (Memcheck / Helgrind)** | **Да** | Нет (только косвенно) | Нет | **Да** | **Да** | **Да** (Helgrind) | Нет | **Да** | **$8.79\times$** |

---

## 7. Пункт 6. Алиасинг и `restrict`

Файлы: [`alias.c`](./alias.c), [`overlap.c`](./overlap.c).

```bash
gcc -O2 alias.c -o alias
gcc -O2 -fno-strict-aliasing alias.c -o alias_no_sa
gcc -O2 -fopt-info-vec-all alias.c -c
gcc -O3 -fopt-info-vec-all alias.c -o alias_O3
gcc -O2 overlap.c -o overlap_O2 && ./overlap_O2
gcc -O3 overlap.c -o overlap_O3 && ./overlap_O3
```

### Диагностика векторизатора и ассемблер
* На **`-O2`** вывод `-fopt-info-vec-all`:
  * `add_plain`: `missed: couldn't vectorize loop` — сгенерирован чисто скалярный цикл (`mov`/`add`/`mov` по 4 байта), так как указатели `int *dst`, `const int *a`, `const int *b` одного типа и могут перекрываться в памяти.
  * `add_restrict`: `optimized: loop vectorized using 16 byte vectors` — прямой SIMD-цикл (`movdqu`, `paddd`, `movups` по 4 `int` за итерацию) **без** рантайм-проверок пересечения.
* На **`-O3`** GCC векторизует и `add_plain`, но вынужден создавать **versioned loop** (`optimized: loop versioned for vectorization because of possible aliasing`):

```asm
; Пролог add_plain (-O3): проверка, не перекрываются ли [rdi] с [rsi] и [r8]
lea    rax, [rdi-0x4]
mov    rcx, rax
sub    rcx, rsi
cmp    rcx, 0x8
jbe    14a0 <scalar_fallback>
sub    rax, r8
cmp    rax, 0x8
jbe    14a0 <scalar_fallback>
; далее векторный цикл movdqu / paddd / movups
```

### Пересекающиеся буферы (`overlap.c`: `dst = a + 1`, `src = a`, `dst[i] = src[i] * 2`)

```text
[O2] plain   : 1 2 4 8 16 32 64 128 256 512 1024 2048 4096 8192 16384 32768
[O2] restrict: 1 2 4 6 8 16 12 14 16 32 20 22 24 26 52 104
[O3] plain   : 1 2 4 8 16 32 64 128 256 512 1024 2048 4096 8192 16384 32768
[O3] restrict: 1 2 4 6 8 10 12 14 16 18 20 22 24 48 28 30
```

**Вывод:** без `restrict` компилятор обязан сохранять межцикловую зависимость `a[i+1] = a[i] * 2` (получаются степени двойки). Квалификатор `restrict` — это контракт программиста, что области памяти не перекрываются; его нарушение вызывает UB, из-за чего векторизованная версия читает по 4 элемента заранее «пачкой» до записи предыдущих, выдавая непредсказуемый (и разный на `-O2` и `-O3`) мусор.

---

## 8. Пункт 7. Контракты

1. **`[[assume(x >= 0)]]` ([`assume.cpp`](./assume.cpp), `g++ -std=c++23 -O2`):**
   * Вывод: `half_plain(-1) = 0`, `half_assume(-1) = -1`.
   * Ассемблер:
     ```asm
     <_Z10half_plaini>:                 <_Z11half_assumei>:
         mov    eax, edi                    mov    eax, edi
         shr    eax, 0x1f   ; коррекция     sar    eax, 1     ; только сдвиг!
         add    eax, edi    ; знака         ret
         sar    eax, 1
         ret
     ```
   * **Обещание:** `x` никогда не отрицателен. Компилятор убрал коррекцию округления к нулю (`shr` + `add`), оставив арифметический сдвиг `sar eax, 1`, который округляет к $-\infty$ (`-1 >> 1 == -1`).

2. **`__builtin_assume_aligned(p, 32)` ([`align.c`](./align.c)):**
   * Передан невыровненный адрес `buf + 1`.
   * На `gcc -O1 -fsanitize=alignment` компилятор **поверил** контракту и не вставил сработавшей проверки (`read_aligned(buf+1) = 67305985`), зато на `gcc -O0 -fsanitize=undefined` поймал `load of misaligned address ... requires 4 byte alignment` (`align.c:7`), а **`clang -O1 -fsanitize=alignment`** диагностировал именно нарушение контракта: `align.c:6:59: runtime error: assumption of 32 byte alignment for pointer of type 'const void *' failed`.
   * **Обещание:** адрес кратен 32 байтам (позволяет генерировать выровненные инструкции вроде `vmovdqa`, которые на невыровненном адресе вызывают `#GP` / `SIGSEGV`).

3. **`__builtin_unreachable()` в `default` ([`unreachable.c`](./unreachable.c), `gcc -O2`):**
   * Вывод: `switch_plain(5) = -1`, `switch_unreachable(5) = 60`.
   * Ассемблер:
     ```asm
     <switch_plain>:                    <switch_unreachable>:
         lea    eax, [rdi+rdi*4+0x5]        lea    eax, [rdi+rdi*4+0x5]
         mov    edx, 0xffffffff             add    eax, eax
         add    eax, eax                    ret
         cmp    edi, 0x3    ; удалено в unreachable
         cmovae eax, edx    ; удалено в unreachable
         ret
     ```
   * **Обещание:** `x` принимает только значения `0, 1, 2`. Компилятор свернул `switch` в линейную формулу $(x + 1) \cdot 10$ и удалил проверку диапазона `cmp edi, 3`, поэтому при $x = 5$ функция молча вернула `60`.

**Отличие от `assert`:** `assert` — это **проверка в рантайме** (при нарушении программа детерминированно падает с диагностикой в debug-сборке). Контракты `[[assume]]`, `__builtin_assume_aligned` и `__builtin_unreachable` **не генерируют проверок** — они дают оптимизатору право считать условие истинным; его нарушение — UB, молча искажающее логику программы.

---

## 9. Пункт 8. Inline asm

1. **Сложение `long` и сравнение с `a + b` ([`add_asm.c`](./add_asm.c)):**
   * Двухоперандная инструкция x86 `add %1, %0` с ограничением `"+r"(res)` корректно отработала на всех парах (`10+25=35`, `-15+7=-8`, `-100+(-250)=-350`, `10^12-1=999999999999`).
   * Сравнение константной свёртки (`gcc -O2`):
     ```asm
     <test_const_plain>:                 <test_const_asm>:
         mov    eax, 0x3a   ; 58             mov    rdx, 0xffffffffffffffd6
         ret                                 mov    eax, 0x64
                                             add    rax, rdx
                                             ret
     ```
     Обычное `a + b` компилятор свернул на этапе компиляции в `58`, а `inline asm` для оптимизатора — «чёрный ящик»: компилятор не знает семантику текста внутри, не может выполнить constant folding, перестановку или автовекторизацию (интринсики в отличие от asm имеют известную компилятору семантику).

2. **Счётчик TSC ([`rdtsc_bench.c`](./rdtsc_bench.c)):**
   * Пустой цикл ($10^7$ итераций): `rdtsc (lfence+rdtsc)` = `3 821 580` тиков ($0.38$ тика/итер), `__rdtsc()` = `3 821 400` тиков, `clock_gettime` = $1.28\text{ мс}$ (эффективная частота TSC = **$2.994\text{ ГГц}$**).
   * Зависимый обход памяти (pointer chasing, $2 \cdot 10^6$ шагов по 16 МиБ): `rdtsc` = `540 631 605` тиков ($270.32$ тика/шаг), `clock_gettime` = $180.56\text{ мс}$ (**$90.28\text{ нс/шаг}$** — латентность случайного доступа в DRAM).
   * **Почему TSC — не «такты ядра» и зачем `lfence`/`rdtscp`:** современный `Invariant TSC` тикает с фиксированной базовой частотой (здесь $\approx 3.0\text{ ГГц}$), тогда как реальная частота ядра динамически меняется (турбо до $4.0\text{ ГГц}$ или энергосбережение — поэтому пустой цикл занял $0.38$ тика TSC на итерацию). Без сериализующего барьера (`lfence` перед `rdtsc` или `rdtscp`) out-of-order процессор может выполнить `rdtsc` раньше или позже измеряемых инструкций, исказив замер коротких участков.

3. **Влияние `volatile` и `"memory"` clobber ([`volatile_asm.c`](./volatile_asm.c)):**
   ```asm
   ; Clang 21 (-O2) без volatile (diff_nonvol): два rdtsc свернулись в один, разница = 0
   <diff_nonvol>:
       inc    DWORD PTR [rdi]
       xor    eax, eax
       ret

   ; Clang 21 (-O2) с volatile и "memory" (diff_vol_mem): оба rdtsc сохранены, *p += 1 строго между ними
   <diff_vol_mem>:
       rdtsc
       ...
       inc    DWORD PTR [rdi]
       rdtsc
       ...
       ret
   ```
   GCC 15 оставил оба `rdtsc` в `diff_nonvol`, но **стандарт расширенного asm разрешает свёртку (CSE)**, как это сделал Clang 21: блок `asm` без `volatile` и без входных операндов компилятор имеет право считать чистой функцией без побочных эффектов, возвращающей одно и то же значение. Модификатор `volatile` запрещает удалять и объединять блоки `asm`, а `"memory"` clobber служит **барьером компилятора**, запрещая переносить чтения и записи памяти (`*p += 1`) через границу `asm` (и заставляя сбросить закэшированные в регистрах значения в память).

---

## 10. Ответы на контрольные вопросы

1. **Почему `x + 1 > x` компилятор заменяет на константу `1`? В каком стандарте это разрешено?**  
   В стандартах **C** (C89/C99/C11/C17/C23, §6.5) и **C++** переполнение знаковых целых (`signed integer overflow`) является неопределённым поведением (UB). Компилятор исходит из того, что корректная программа никогда не вызывает UB, значит $x < \text{INT\_MAX}$, а для всех таких $x$ математически всегда верно $x + 1 > x$.

2. **Чем `restrict` помогает компилятору и в каком случае он опасен?**  
   `restrict` гарантирует, что через данный указатель (и производные от него) осуществляется эксклюзивный доступ к объекту в пределах области видимости. Это снимает запрет на переупорядочивание записей/чтений, убирает повторные загрузки из памяти и позволяет векторизовать циклы без генерации проверок перекрытия (`versioned loop`). Опасен он тем, что компилятор не проверяет соблюдение контракта: передача перекрывающихся буферов — UB, приводящее к тихому повреждению данных (как в `overlap.c`).

3. **Почему `-ffast-math` может сломать программу, которая считает деньги или физику?**  
   `-ffast-math` нарушает стандарт IEEE 754: разрешает перестановку сложений/умножений (потеря точности и воспроизводимости сумм из-за неассоциативности `float`/`double`), предполагает отсутствие `NaN` и `Inf` (ломает проверки `isnan(x)`/`isfinite(x)`), игнорирует знак нуля и часто включает режим `FTZ/DAZ` (обнуление денормализованных чисел). В финансах это ведёт к расхождению копеек/балансов, в физике — к нарушению законов сохранения, потере сходимости и пропуску расходимости (`NaN`).

4. **Когда inline asm действительно нужен, а когда это вредит?**  
   Нужен только для операций, невыразимых на C/C++ и не имеющих стандартных интринсиков: доступ к системным регистрам/привилегированным инструкциям ядра (`msr`, `cr3`, `syscall`), низкоуровневое переключение контекста или редкие специализированные инструкции. В обычных вычислениях он вредит: лишает компилятор оптимизаций (свёртки констант, планирования инструкций, векторизации), ломает переносимость между архитектурами и легко приводит к тонким ошибкам в clobber-листах.

5. **Почему ASan не ловит чтение неинициализированной памяти? Чем его дополняют MSan и Valgrind?**  
   ASan отслеживает в теневой памяти только статус **выделенности/границ** (addressability), а локальный массив на стеке или блок от `malloc` являются адресуемыми с момента выделения. MSan (на уровне компилятора Clang) и Valgrind Memcheck (на уровне двоичной трансляции) ведут отдельную побитовую карту **инициализированности** (definedness) и сигнализируют, когда неинициализированные биты влияют на ветвление или системный вызов.

6. **Почему Valgrind Memcheck не видит выход за границы стековой и глобальной переменной, а ASan видит?**  
   Valgrind работает поверх уже скомпилированного машинного кода, где соседние локальные переменные в стековом фрейме и глобальные массивы в `.data`/`.bss` лежат вплотную без метаданных о границах. ASan работает **внутри компилятора** на этапе генерации кода, поэтому он расширяет раскладку стека и глобальных секций, вставляя между переменными отравленные буферные зоны (`redzones`).

7. **Почему `-O1` может убрать ошибку из ASan-примера? Что это говорит о связи оптимизатора и санитайзера?**  
   Оптимизационные проходы (dead store elimination, constant propagation, удаление неиспользуемого `malloc`/`free`) выполняются в компиляторе **до** прохода инструментирования санитайзера. Если оптимизатор доказал, что запись в `p[24]` или чтение константного массива `local[100] = {0}` не имеют наблюдаемого эффекта (или свернул UB), к моменту работы ASan самой операции памяти в IR уже нет.

8. **Почему MSan и ASan нельзя включить одной сборкой? А TSan и ASan?**  
   Каждый из этих санитайзеров использует собственную несовместимую схему отображения огромных областей виртуальной памяти под теневую память (`shadow memory`), собственный перехватчик аллокаторов (`malloc`/`free`) и собственную инструментацию каждого обращения к памяти. Их рантаймы и адресные карты конфликтуют между собой, поэтому `ASan`, `MSan` и `TSan` взаимоисключающи (при этом `ASan` можно комбинировать с `UBSan` и встроенным `LSan`).

9. **Чем `[[assume]]` отличается от `assert` и `__builtin_expect`? Приведите пример, где ошибка в контракте меняет результат.**  
   * `assert(cond)` — рантайм-проверка, аварийно останавливающая программу при ложности условия (отключается через `-DNDEBUG`).
   * `__builtin_expect(cond, val)` — только **подсказка предсказателю ветвлений** и раскладке кода; семантика программы не меняется, даже если условие не сбылось.
   * `[[assume(cond)]]` — **контракт без проверки**: компилятор имеет право оптимизировать код, считая `cond` всегда истинным; ложное условие — UB.  
   *Пример из работы (`assume.cpp`):* в `half_assume(int x)` с `[[assume(x >= 0)]]` компилятор заменил деление `x / 2` на один сдвиг `sar eax, 1`, и для $x = -1$ функция вернула **`-1`** вместо математически правильного для C/C++ **`0`**.

10. **В каком случае Valgrind удобнее санитайзеров, несмотря на замедление?**  
    Когда нет возможности пересобрать проект или его сторонние динамические библиотеки (`.so`) с санитайзерами (проприетарные бинарники, системные зависимости), либо когда нужно в одном прогоне готового бинарника сразу проверить и кучу, и утечки, и неинициализированную память (что у санитайзеров требует двух отдельных пересборок — под ASan и под MSan со всеми пересобранными зависимостями).
