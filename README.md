# ⚡ 8-bit Modular CPU in Verilog HDL  
### A Beginner-Friendly, Fully Modular, and Extensible CPU Design

Welcome to the **8-bit CPU Project**, a simple yet powerful modular CPU built entirely in Verilog HDL.  
It is designed for students and beginners who want to learn CPU architecture through a clean, understandable project.

---

## 🎯 Why This Project?

- Learn how a CPU works internally  
- Understand datapaths, opcodes, and ALUs  
- Build a strong portfolio-ready hardware project  
- Easy to extend, modify, and experiment with  

This project is both **educational** and **practical**.

---

## 🧠 CPU Architecture (Explained in Words)

This CPU follows a simple sequential architecture:

1. **Program Counter (PC)** cycles from 0 to 7, giving instruction addresses.  
2. **Instruction Memory** outputs a 4-bit opcode for each PC value.  
3. **Input Memory** stores 8-bit inputs (`A` and `B`) into registers.  
4. **ALU** reads the opcode and performs the required arithmetic or logic operation.  
5. **Output Memory** stores the 16-bit result of each ALU operation.  
6. **CPU Top Module** is the master module connecting all components.  
7. **Testbench** simulates the CPU and prints values for each clock cycle.

This gives you a **mini working CPU** that executes 8 different instructions.

---

## 🔧 All Module Summaries

### **1️⃣ Program Counter (`program_counter.v`)**
- Generates instruction addresses from **0 to 7**.  
- Resets to 0 when the `reset` signal is active.  
- Increments on every rising edge of the clock.  
- Acts as the “instruction pointer” of the CPU.

---

### **2️⃣ Instruction Memory (`instruction_memory.v`)**
- A small lookup table containing **8 instructions**.  
- Converts `PC` → `OP_CODE`.  
- Each PC value has a predefined 4-bit opcode.  
- These opcodes tell the ALU which operation to perform.

---

### **3️⃣ Input Memory (`input_memory.v`)**
- Stores input values **A** and **B** into internal registers.  
- Captures inputs on each clock edge.  
- Provides stable data to the ALU throughout instruction execution.

---

### **4️⃣ ALU (`ALU.v`)**
- Core computational unit of the CPU.  
- Supports **8 operations**:

| Opcode | Operation | Meaning |
|--------|-----------|---------|
| `0000` | ADD | A + B |
| `0001` | SUB | A - B |
| `0010` | MUL | A × B |
| `0011` | DIV | A ÷ B |
| `0100` | MOD | A % B |
| `0101` | SHIFT LEFT | A << 1 |
| `0110` | SHIFT RIGHT | A >> 1 |
| `0111` | COMPARE | max(A, B) |

- Output is **16-bit** to support multiplication.

---

### **5️⃣ Output Memory (`output_memory.v`)**
- Stores the ALU result into a register.  
- Updates on the clock edge.  
- Final output is available as `ALU_OUT_REG`.

---

### **6️⃣ CPU Top Module (`cpu_top.v`)**
- Connects all modules:  
  - PC → Instruction Memory  
  - Input Memory → ALU  
  - ALU → Output Memory  
- Controls the full datapath and signal flow.  
- This is the module you simulate or synthesize.

---

### **7️⃣ Testbench (`cpu_top_tb.v`)**
- Provides clock and reset signals.  
- Drives inputs **A** and **B**.  
- Automatically cycles through all instructions.  
- Displays:  
  - PC  
  - Opcode  
  - Registered A  
  - Registered B  
  - ALU Output  

This helps you visually understand how the CPU processes instructions.

---


