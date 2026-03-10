# 📖 How to Read the `cpp-masters` Repo

This is a **MIPT masters-level C++ course** repo. Each `.cc` file is a self-contained lesson, usually written as a **Google Test** unit test. The best way to learn from it is to read the files in a deliberate order, from foundational to advanced.

---

## How Each File Works

- **Header comment** → tells you the topic (e.g. `// Race demo`)
- **Anonymous namespace** → helper types/functions used by the test
- **`TEST(group, name)` block** → the actual demonstration, using `EXPECT_EQ` / `EXPECT_TRUE` assertions
- Some files (mostly in `concurrency/`, `atomics/`, `parallel/`) use `main()` instead of GTest — these are standalone demos or benchmarks

> [!TIP]
> **Active reading method**: Before looking at the `EXPECT_*` lines, predict what the result will be. If you're wrong, that's where the real learning is.

---

## Recommended Reading Order

### 🟢 Tier 1 — Language Foundations

Start here. These folders cover **core modern C++ features** you'll need everywhere else.

| Order | Folder | What you'll learn | Key files to start with |
|-------|--------|-------------------|------------------------|
| 1 | [lambdas/](file:///Users/baba/Downloads/cpp-masters-master/lambdas) | Callables, captures, forwarding, generic lambdas | `callables.cc` → `implicit.cc` → `fwd_capture_problem.cc` → `fwd_capture.cc` |
| 2 | [inference/](file:///Users/baba/Downloads/cpp-masters-master/inference) | Type deduction, forwarding refs, NRVO | `leftbind.cc` → `rightbind.cc` → `refovr.cc` → `nrvo.cc` |
| 3 | [strings/](file:///Users/baba/Downloads/cpp-masters-master/strings) | String construction, conversions, formatting | `cstrs.cc` → `conversions.cc` → `fmt.cc` |
| 4 | [constexpr/](file:///Users/baba/Downloads/cpp-masters-master/constexpr) | Compile-time computation, `constexpr` functions & types | `cce.cc` → `heavy.cc` → `complex.cc` → `ctmap.cc` |

---

### 🟡 Tier 2 — Templates & Metaprogramming

This is the **heart of the repo**. Read these folders in order — each one builds on the previous.

| Order | Folder | What you'll learn | Key files to start with |
|-------|--------|-------------------|------------------------|
| 5 | [functempls/](file:///Users/baba/Downloads/cpp-masters-master/functempls) | Function templates, overload resolution, specialization | `crocodile.cc` → `class-typename.cc` → `deduce-qual.cc` |
| 6 | [classtemplates/](file:///Users/baba/Downloads/cpp-masters-master/classtemplates) | Class templates, partial specialization, deduction guides | `dedsimple.cc` → `partial-primer.cc` → `dedguide.cc` |
| 7 | [variadics/](file:///Users/baba/Downloads/cpp-masters-master/variadics) | Parameter packs, fold expressions, pack expansion | `sumall.cc` → `expansion.cc` → `cstyle.cc` → `cxxstyle_ok.cc` → `exoticfold.cc` |
| 8 | [sfinae/](file:///Users/baba/Downloads/cpp-masters-master/sfinae) | SFINAE, `enable_if`, detection idiom | `enableif-naive.cc` → `enableif-ints.cc` → `hasfoobar.cc` → `detected.cc` |
| 9 | [concepts/](file:///Users/baba/Downloads/cpp-masters-master/concepts) | C++20 concepts & requires clauses | `eq.cc` → `eq-require.cc` → `eq-enableif.cc` → `eq-constexprif.cc` → `distance-working.cc` |

> [!IMPORTANT]
> Read `sfinae/` **before** `concepts/`. The concepts folder deliberately shows how concepts replace SFINAE — you'll miss the "aha!" moment otherwise.

---

### 🟠 Tier 3 — Polymorphism & Smart Pointers

| Order | Folder | What you'll learn | Key files to start with |
|-------|--------|-------------------|------------------------|
| 10 | [runtimepoly/](file:///Users/baba/Downloads/cpp-masters-master/runtimepoly) | Virtual dispatch costs, CRTP, type erasure (Sean Parent's pattern) | `virtcost_demo.cc` → `crtp_mixins.cc` → `sean_parents.cc` |
| 11 | [smartptrs/](file:///Users/baba/Downloads/cpp-masters-master/smartptrs) | Move semantics, prvalues, PMR allocators & smart pointers | `movable.cc` → `prvalue.cc` → `sankels.cc` → `sankels_complete.cc` |

---

### 🔴 Tier 4 — Concurrency & Parallelism

This is the **biggest and most rewarding** section. The files are carefully sequenced from "what can go wrong" to "how to fix it."

| Order | Folder | What you'll learn | Suggested path |
|-------|--------|-------------------|----------------|
| 12 | [concurrency/](file:///Users/baba/Downloads/cpp-masters-master/concurrency) | Threads, races, mutexes, condition variables, volatile | `thread_create.cc` → `race_demo.cc` → `race_demo_volatile.cc` → `volatile.cc` → `mutex_solution.cc` → `lock_guard.cc` → `deadlock.cc` → `dining_naive.cc` → `dining_lock.cc` → `notify_one.cc` → `notify_all.cc` → `dcl.cc` → `dcl_once.cc` |
| 13 | [atomics/](file:///Users/baba/Downloads/cpp-masters-master/atomics) | Atomics, memory ordering, lock-free stacks/queues | `inc_naive.cc` → `inc_corr.cc` → `sptr_race.cc` → `sptr_mutex.cc` → `sptr_atomic.cc` → `lockfree_queue_wrong.cc` → `lockfree_queue.cc` → `stack_reclaim_problem.cc` → `stack_reclaim_sptr.cc` |
| 14 | [queues/](file:///Users/baba/Downloads/cpp-masters-master/queues) | Thread-safe queues/stacks, futures, latches | `classic_queue_wrong-01.cc` → …`-04.cc` → `classic_queue.cc` → `futures.cc` → `latch.cc` |
| 15 | [parallel/](file:///Users/baba/Downloads/cpp-masters-master/parallel) | Parallel algorithms, async, custom reduce | `paralg.cc` → `lambdas_async.cc` → `my_reduce.cc` → `my_reduce_async.cc` |

> [!TIP]
> The `_wrong` / `_naive` / `_problem` suffixed files are **intentionally broken**. Read them first, understand _why_ they're wrong, then read the fixed version. This is the teaching pattern throughout.

---

### 🟣 Tier 5 — Advanced Topics

Read these in any order based on interest.

| Folder | What you'll learn | Key files |
|--------|-------------------|-----------|
| [coroutines/](file:///Users/baba/Downloads/cpp-masters-master/coroutines) | C++20 coroutines, generators, FSMs, futures | `resumable.cc` → `natseq.cc` → `fsm.cc` → `subscribers.cc` |
| [ranges/](file:///Users/baba/Downloads/cpp-masters-master/ranges) | C++20 ranges, views, sentinels, custom adaptors | `simplecomb.cc` → `transformed.cc` → `sentinel.cc` → `dangling.cc` → `tostr_adaptor.cc` |
| [allocators/](file:///Users/baba/Downloads/cpp-masters-master/allocators) | Custom allocators, PMR, freelists, scoped allocators | `logging.cc` → `freelist.cc` → `pmrexample.cc` → `scopedalloc.cc` |
| [modules/](file:///Users/baba/Downloads/cpp-masters-master/modules) | C++20 modules (multi-file examples) | Start with `simplest/` subdir → `hello-modules/` |

---

## 🧠 How to Get the Most Out of Each File

1. **Read the header comment** — it names the concept
2. **Read the helper code** in the anonymous namespace — understand what types/functions are set up
3. **Cover the test assertions** and **predict the output** before looking
4. **If there's a `_wrong`/`_naive` version**, read it first, find the bug, then read the fix
5. **Compile & run** — many demos print output or show race conditions that only appear at runtime
6. **Pair files**: look for files with related names (e.g. `eq.cc` → `eq-require.cc` → `eq-enableif.cc` → `eq-constexprif.cc` shows the _same problem_ solved four different ways)

> [!NOTE]
> The course slides are available at https://sourceforge.net/projects/cpp-lects-rus (referenced in every file header). Pairing the slides with the code gives you the full lecture experience.
