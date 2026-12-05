# Workstation System Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model & Cores** | 12th Gen Intel(R) Core(TM) i5-12450HX (6 Physical Cores / 12 Logical CPUs) |
| **Memory (RAM)** | 7.6 GiB Total / 7.1 GiB Available |
| **Primary Storage** | 1 TB SSD (`sdd`, mounted at `/`) |
| **OS & Kernel Version** | Ubuntu (WSL2) — Linux `6.6.87.2-microsoft-standard-WSL2` (`x86_64`) |


## Binary Number Representation

### 1. Decimal to Binary Conversion (`75` to Binary)

Using successive division by 2:

1. $75 \div 2 = 37$ remainder **1** *(LSB)*
2. $37 \div 2 = 18$ remainder **1**
3. $18 \div 2 = 9$ remainder **0**
4. $9 \div 2 = 4$ remainder **1**
5. $4 \div 2 = 2$ remainder **0**
6. $2 \div 2 = 1$ remainder **0**
7. $1 \div 2 = 0$ remainder **1** *(MSB)*

Reading the remainders from bottom (MSB) to top (LSB):
$$75_{10} = 1001011_2$$

---

### 2. Binary to Decimal Conversion (`110101` to Decimal)

Using the positional weight method (powers of 2 from right to left):

| Bit Position | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Positional Value** | 32 | 16 | 8 | 4 | 2 | 1 |
| **Binary Digit** | **1** | **1** | **0** | **1** | **0** | **1** |

$$\begin{aligned}
110101_2 &= (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) \\
&= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1) \\
&= 32 + 16 + 0 + 4 + 0 + 1 \\
&= 53_{10}
\end{aligned}$$

---

### 3. Why Computers Use Binary

Computers use binary internally because digital hardware relies on millions of microscopic transistors that act as simple electronic switches with two distinct, reliable physical states—**ON** (high voltage = `1`) and **OFF** (low voltage = `0`)—which prevents signal ambiguity and hardware errors.
