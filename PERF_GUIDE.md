# 🔥 Performance Profiling on macOS (for C++ devs)

`perf` is **Linux-only**. On macOS you have different tools that do the same things. Here's how to actually use them.

---

## Step 0: Compile Properly

You MUST compile with the right flags or profiling is useless:

```bash
# For profiling: optimizations ON + debug symbols ON
g++ -std=c++20 -O2 -g -o myapp myfile.cc -lpthread

#  -O2   → optimizer on (profile optimized code, not debug builds)
#  -g    → debug symbols (so profiler shows function names, not hex addresses)
```

> ⚠️ Never profile a `-O0` (unoptimized) build. It doesn't represent real performance.

---

## Tool 1: `time` — How long does it take?

The simplest profiling tool. Always start here.

```bash
time ./myapp
```

**Real output from your repo's `race_demo.cc`:**
```
-11724                          ← program output (race condition!)
./myapp  0.01s user 0.00s system 3% cpu 0.511 total
```

| Field | Meaning |
|-------|---------|
| `user` | CPU time in your code |
| `system` | CPU time in kernel (syscalls, I/O) |
| `real` / `total` | Wall clock time (what a stopwatch would show) |

**What to look for:**
- `user` ≫ `real` → your program is using multiple cores ✅
- `real` ≫ `user` → your program is waiting (I/O, locks, sleeping) ⚠️
- `system` is high → too many syscalls ⚠️

---

## Tool 2: `/usr/bin/sample` — Where is CPU time spent?

This samples your running program and shows a **call tree** — which functions take the most time.

```bash
# Step 1: Run your program in the background
./myapp &

# Step 2: Get its process ID
BGPID=$!

# Step 3: Sample it for 3 seconds
/usr/bin/sample $BGPID 3
```

**Or as a one-liner:**
```bash
./myapp & /usr/bin/sample $! 3
```

> ⚠️ Use `/usr/bin/sample` (full path) — if you have Anaconda installed, `sample` might point to a Python package instead.

**Output looks like:**
```
Call graph:
    126 Thread_3290196: Main Thread
    + 110 _dyld_start
    +   6 race()            ← your function!
    +     3 going up loop
    +     3 going down loop
```

The numbers show how many samples hit that function. Higher number = more CPU time spent there.

---

## Tool 3: Instruments (GUI) — The Full Profiler

This is Apple's answer to `perf record` + `perf report`. It's the most powerful option.

### How to open it:
```bash
# Option A: Spotlight → search "Instruments"
# Option B: From terminal
open /Applications/Xcode.app/Contents/Applications/Instruments.app
```

### How to use it:
1. Open Instruments
2. Choose **"Time Profiler"** template
3. Click the **red record button** → pick your compiled program
4. It runs your program and shows an interactive flame graph
5. Double-click any function to see the source code with time annotations

### Useful templates:
| Template | What it shows | Like Linux... |
|----------|--------------|---------------|
| **Time Profiler** | CPU time per function | `perf record` + `perf report` |
| **Allocations** | Every `malloc`/`new` call | `valgrind --tool=massif` |
| **Leaks** | Memory leaks | `valgrind --leak-check=full` |
| **System Trace** | Threads, locks, scheduling | `perf sched` |

---

## Tool 4: Benchmarking — Comparing Two Implementations

### Quick way: `time` both
```bash
g++ -std=c++20 -O2 -o v1 version1.cc -lpthread
g++ -std=c++20 -O2 -o v2 version2.cc -lpthread

time ./v1
time ./v2
```

### Better way: `hyperfine` (auto runs multiple times, shows stats)
```bash
# Install once
brew install hyperfine

# Compare two programs
hyperfine './v1' './v2'

# With warmup runs (important for cache effects)
hyperfine --warmup 3 './v1' './v2'
```

**Example output:**
```
Benchmark 1: ./v1
  Time (mean ± σ):     52.3 ms ±  1.2 ms
  Range (min … max):   50.1 ms … 55.7 ms

Benchmark 2: ./v2
  Time (mean ± σ):     12.1 ms ±  0.8 ms
  Range (min … max):   11.0 ms … 14.2 ms

Summary
  './v2' ran 4.32 ± 0.33 times faster than './v1'
```

---

## Tool 5: `dtrace` — Deep System Tracing

For counting syscalls, watching thread scheduling, etc. Requires `sudo`.

```bash
# Count all system calls made by your program
sudo dtrace -n 'syscall:::entry /execname == "myapp"/ { @[probefunc] = count(); }' -c ./myapp

# Trace thread creation
sudo dtrace -n 'proc:::lwp-create /execname == "myapp"/ { trace(tid); }' -c ./myapp
```

---

## Practical Workflow (What You Should Actually Do)

```
1. time ./myapp                     ← Is it slow? How slow?
   │
   ├─ If wall time ≫ CPU time      → you're blocking on I/O or locks
   │                                  → use Instruments "System Trace"
   │
   └─ If CPU time is high          → you're doing too much work
                                     → use /usr/bin/sample or 
                                       Instruments "Time Profiler"
                                     → find the hot function
                                     → optimize it
                                     → re-measure with time
```

---

## Cheat Sheet

| I want to... | Use this |
|--------------|----------|
| Quick timing | `time ./myapp` |
| Find slow functions | `/usr/bin/sample $PID 5` |
| Full interactive profiling | Instruments → Time Profiler |
| Compare two versions | `hyperfine './v1' './v2'` |
| Count syscalls | `sudo dtrace -n '...'` |
| Find memory leaks | Instruments → Leaks |
| Check memory usage | Instruments → Allocations |
