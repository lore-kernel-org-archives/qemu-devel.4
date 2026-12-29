Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512A3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=AfC5XU0v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=fN5yh5lu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=RxHpCWLyAa2s31X4VbepJHzsTk4xwT3Z2mj4bGT+BQE=; b=AfC5XU0vqaKqNESdzKp5JM
	KtcDYyTWNyOfaML44BpwJNUTIVpB6Xx8jyCVo5u8jVy0Lisoq9jtGSyhF3ntzVlbAz7EeXmLSBfuw
	zvl0BS+DB3NcSySjgkBv8edZcKxJkDOHGasuvHmF2dYynf1WgsN2S/FtnPGlzuD3L6/CJm+XHICVO
	8tFugsKyS45ebkUDgAx7/pscdFCZhNMXg7/K6smME4oTft3NnP6NpsOHjx1IK1lN63qKEEHLPPZ9l
	X55LB7rcDlWXZpH6xSDBSqFy1GUW747eZguiEQYJft9rct7l94DDL0yNFMqKAHjJeD8jZLBuCDaQV
	tTocdq7sB2iA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxg-0001z4-56; Tue, 29 Dec 2026 13:30:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvk-0004ze-7v
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:24 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibve-0003i3-IJ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=RxHpCWLyAa2s31X4VbepJHzsTk4xwT3Z2mj4bGT+BQE=; b=fN5yh5luON+NC86
 QvIb73KuGcNHvirQQJmGtoeDdCuh+pCwmh4vEIf1id7dvZ7297FYEexJXi4ehn0kVYbDAZgXoHjkM
 63DzOY3ep50WsoPQv6a6ohLz7uqwu/pS4m97aBSCcq5bsK9TcQOti/KUTX3UsEmI28UEs9yE4aE81
 MA=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 40/56] helper-to-tcg: Add README
Date: Tue, 29 Dec 2026 19:32:55 +0100
Message-ID: <20261229183312.27880-41-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/README.md | 349 ++++++++++++++++++++++++++++
 1 file changed, 349 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/README.md

diff --git a/subprojects/helper-to-tcg/README.md b/subprojects/helper-to-tcg/README.md
new file mode 100644
index 0000000000..71bdd9f2ae
--- /dev/null
+++ b/subprojects/helper-to-tcg/README.md
@@ -0,0 +1,349 @@
+# helper-to-tcg
+
+`helper-to-tcg` is a standalone LLVM IR to TCG translator, with the goal of simplifying the implementation of complicated instructions in TCG. Instruction semantics can be specified either directly in LLVM IR or any language that can be compiled to it (C, C++, ...). However, the tool is tailored towards QEMU helper functions written in C.
+
+Internally, `helper-to-tcg` consists of a mix of custom and built-in transformation and analysis passes that are applied to the input LLVM IR sequentially. The pipeline of passes is laid out as follows
+```
+           +---------------+    +-----+    +---------------+    +------------+
+LLVM IR -> | PrepareForOpt | -> | -O2 | -> | PrepareForTcg | -> | TcgGenPass | -> TCG
+           +---------------+    +-----+    +---------------+    +------------+
+```
+where the custom passes perform:
+* `PrepareForOpt` - Early culling and simplification pass. Removes unneeded functions, demangles function names, and adjusts attributes for optimization;
+* `PrepareForTcg` - Post-optimization pass that tries to get the IR as close to TCG as possible, goal is to take complexity away from the backend;
+* `TcgGenPass` - Backend pass that propagates constants, allocates TCG variables to LLVM values, and emits final TCG C code.
+
+The passes obtain shared information through three module analyses: `MapAnnotationAnalysis`, `MapDebugInfoAnalysis`, and `MapTcgGlobalAnalysis`.  Annotations and debug information are captured before optimization and retained throughout translation. The debug map follows LLVM value replacements and deletions; its base type names are needed to identify pointers to structs mapped to TCG globals, and its variable names improve the generated code. TCG global mappings are collected after optimization, when `PrepareForTcg` requests them. Function names that are demangled replace the original mangled function names to avoid having to store another map on the side.
+
+As for LLVM optimization, `-O2` strikes a good balance between unrolling and vectorization from testing. More aggressive optimization levels would often unroll loops over compacting it with loop vectorization.
+
+## Project Structure
+
+* `get-llvm-ir.py` - Helper script to convert a QEMU `.c` file to LLVM IR by getting compile flags from `compile_commands.json`;
+* `pipeline` - Implementation of a LLVM pipeline orchestrating passes and handling input;
+* `src` - Implementation of custom LLVM passes: `PrepareForOptPass`,`PrepareForTcgPass`,`TcgGenPass`, and common features;
+* `include` - Shared headers between `src`;
+* `tests` - Simple end-to-end tests of C functions we expect to be able to translate, tests fail if any function fails to translate, output is verified against expected output for support major LLVM versions.
+
+## Example Translations
+
+`helper-to-tcg` is able to deal with a wide variety of helper functions, the following code snippet contains two examples from the Hexagon architecture implementing the semantics of a predicated and instruction (`A2_pandt`) and a vectorized signed saturated 2-element scalar product (`V6_vdmpyhvsat`).
+
+```c
+int32_t HELPER(A2_pandt)(CPUHexagonState *env, int32_t RdV,
+                         int32_t PuV, int32_t RsV, int32_t RtV)
+{
+    if(fLSBOLD(PuV)) {
+        RdV=RsV&RtV;
+    } else {
+        CANCEL;
+    }
+    return RdV;
+}
+
+void HELPER(V6_vdmpyhvsat)(CPUHexagonState *env,
+                           void * restrict VdV_void,
+                           void * restrict VuV_void,
+                           void * restrict VvV_void)
+{
+    fVFOREACH(32, i) {
+        size8s_t accum = fMPY16SS(fGETHALF(0,VuV.w[i]),fGETHALF(0, VvV.w[i]));
+        accum += fMPY16SS(fGETHALF(1,VuV.w[i]),fGETHALF(1, VvV.w[i]));
+        VdV.w[i] = fVSATW(accum);
+    }
+}
+```
+For the above snippet, `helper-to-tcg` produces the following TCG
+```c
+void emit_A2_pandt(TCGv_i32 tmp7, TCGv_i32 RdV, TCGv_i32 PuV,
+                   TCGv_i32 RsV, TCGv_i32 RtV)
+{
+    TCGv_i32 tmp8 = tcg_temp_new_i32();
+    tcg_gen_and_i32(tmp8, PuV, tcg_constant_i32(1));
+    TCGv_i32 tmp9 = tcg_temp_new_i32();
+    tcg_gen_and_i32(tmp9, RtV, RsV);
+    tcg_gen_movcond_i32(TCG_COND_EQ, tmp7, tmp8, tcg_constant_i32(0), RdV, tmp9);
+}
+
+
+void emit_V6_vdmpyhvsat(TCGv_ptr VdV_void, TCGv_ptr VuV_void,
+                        TCGv_ptr VvV_void)
+{
+    VectorMem mem = {0};
+    TCGv_ptr vec5 = temp_new_gvec(&mem, 128);
+    tcg_gen_gvec_shli_var(MO_32, vec5, 0, VuV_void, 0, 16, 128, 128);
+    TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+    tcg_gen_gvec_sari_var(MO_32, vec4, 0, vec5, 0, 16, 128, 128);
+    TCGv_ptr vec6 = temp_new_gvec(&mem, 128);
+    tcg_gen_gvec_shli_var(MO_32, vec6, 0, VvV_void, 0, 16, 128, 128);
+    tcg_gen_gvec_sari_var(MO_32, vec5, 0, vec6, 0, 16, 128, 128);
+    tcg_gen_gvec_mul_var(MO_32, vec4, 0, vec5, 0, vec4, 0, 128, 128);
+    tcg_gen_gvec_sari_var(MO_32, vec6, 0, VuV_void, 0, 16, 128, 128);
+    tcg_gen_gvec_sari_var(MO_32, vec5, 0, VvV_void, 0, 16, 128, 128);
+    tcg_gen_gvec_mul_var(MO_32, vec5, 0, vec5, 0, vec6, 0, 128, 128);
+    tcg_gen_gvec_ssadd_var(MO_32, VdV_void, 0, vec4, 0, vec5, 0, 128, 128);
+}
+```
+
+In the first case, the predicated and instruction was made branchless by using a conditional move, and in the latter case the inner loop of the vectorized scalar product could be converted to a few vectorized shifts and multiplications, folllowed by a vectorized signed saturated addition.
+
+## Usage
+
+Building `helper-to-tcg` produces a binary implementing the pipeline outlined above, going from LLVM IR to TCG.
+
+### Specifying Functions to Translate
+
+Unless `--translate-all-helpers` is specified, the default behaviour of `helper-to-tcg` is to only translate functions annotated via a special `"helper-to-tcg"` annotation. Functions called by annotated functions will also be translated, see the following example:
+
+```c
+// Function will be translated, annotation provided
+__attribute__((annotate ("helper-to-tcg")))
+int f(int a, int b) {
+    return 2 * g(a, b);
+}
+
+// Function will be translated, called by annotated `f()` function
+int g(int a, int b) {
+    ...
+}
+
+// Function will not be translated
+int h(int a, int b) {
+    ...
+}
+```
+
+### Immediate and Vector Arguments
+
+Function annotations are in some cases used to provide extra information to `helper-to-tcg` not otherwise present in the IR. For example, whether an integer argument should actually be treated as an immediate rather than a register, or if a pointer argument should be treated as a `gvec` vector (`TCGv_ptr` + offset). For instance:
+```c
+__attribute__((annotate ("helper-to-tcg")))
+__attribute__((annotate ("immediate: 1")))
+int f(int a, int i) {
+    ...
+}
+
+__attribute__((annotate ("helper-to-tcg")))
+__attribute__((annotate ("ptr-to-vector: 0, 1")))
+void g(void * restrict a, void * restrict b) {
+    ...
+}
+```
+where `"immediate: 1"` tells `helper-to-tcg` that the argument with index `1` should be treated as an immediate (multiple arguments are specified through a comma separated list). Similarly `"ptr-to-vector: 0, 1"` indicates that arguments width index 0 and 1 should be treated as vectors, rather than actual pointer arguments. For the above code, `helper-to-tcg` emits
+```c
+void emit_f(TCGv_i32 res, TCGv_i32 a, int i)
+{
+    ...
+}
+
+void emit_g(TCGv_ptr a, TCGv_ptr b)
+{
+    ...
+}
+```
+
+### Calls to Declarations
+
+Sometimes it is necessary to manually provide a mapping of a call expression to TCG, consider the `C` input
+```c
+__attribute__((annotate ("helper-to-tcg")))
+int complicated_g(int a);
+
+__attribute__((annotate ("helper-to-tcg")))
+void f(int cond, int a) {
+    int res = 0;
+    if (cond) {
+        res = complicated_g(a);
+    }
+    ...
+}
+```
+where `complicated_g()` is a declaration marked for translation by `"helper-to-tcg"`.  The above translates to
+```c
+void emit_f(TCGv_i32 cond, TCGv_i32 a) {
+    tcg_gen_brcond_i32(..., cond, ...);
+    TCGv_i32 res = tcg_temp_new_i32();
+    tcg_gen_mov(res, complicated_g(a));
+    ...
+}
+```
+the user is expected to provide a definition for `complicated_g()`.
+
+By annotating the declaration above with `"forward-context"` we obtain
+```c
+void emit_f(DisasContext *ctx, TCGv_i32 cond, TCGv_i32 a) {
+    tcg_gen_brcond_i32(..., cond, ...);
+    TCGv_i32 res = tcg_temp_new_i32();
+    tcg_gen_mov(res, complicated_g(ctx, a));
+    ...
+}
+```
+and have access to `DisasContext` in `complicated_g()` for more complicated translation logic.  Annotating the declaration with `"returns-immediate"` makes the return value of `complicated_g()` an immediate rather than a `TCGv`, similarly annotating with `"immediate"` or `"ptr-to-vector"` (as in the section above) allows changing argument types.
+
+### Loads and Stores
+
+Translating loads and stores is slightly trickier, as some QEMU specific assumptions are made. Loads and stores in the input are assumed to go through the `cpu_[st|ld]*()` functions defined in `exec/cpu_ldst.h` that a helper function would use.
+
+If using standalone input functions (not QEMU helper functions), loads and stores are still represented by `cpu_[st|ld]*()` which needs to be declared, consider:
+```c
+/* Opaque CPU state type, will be mapped to tcg_env */
+struct CPUArchState;
+typedef struct CPUArchState CPUArchState;
+
+/* Prototype of QEMU helper guest load/store functions, see exec/cpu_ldst.h */
+uint32_t cpu_ldub_data(CPUArchState *, uint32_t ptr);
+void cpu_stb_data(CPUArchState *, uint32_t ptr, uint32_t data);
+
+uint32_t helper_ld8(CPUArchState *env, uint32_t addr) {
+    return cpu_ldub_data(env, addr);
+}
+
+void helper_st8(CPUArchState *env, uint32_t addr, uint32_t data) {
+    return cpu_stb_data(env, addr, data);
+}
+```
+implementing an 8-bit load and store instruction, these will be translated to the following TCG.
+```c
+void emit_ld8(DisasContext *ctx, TCGv_i32 tmp4, TCGv_ptr env, TCGv_i32 addr)
+{
+    tcg_gen_qemu_ld_i32(tmp4, addr, ctx->mmu_idx, MO_8);
+}
+
+void emit_st8(DisasContext *ctx, TCGv_ptr env, TCGv_i32 addr, TCGv_i32 data)
+{
+    tcg_gen_qemu_st_i32(data, addr, ctx->mmu_idx, MO_8);
+}
+```
+Note, the emitted code assumes the presence of a `ctx->mmu_idx` field to retrieve the current MMU index, the name of this field can be configured via the `--mmu-index-expr` flag.
+
+### Mapping CPU State
+
+In QEMU, commonly accessed fields in the `CPUArchState` are often mapped to global `TCGv*` variables representing that piece of CPU state in TCG. When translating helper functions (or other C functions), a method of specifying which fields in the CPU state should be mapped to which globals is needed. To this end, a declarative approach is taken, where mappings between CPU state and globals can be consumed by both `helper-to-tcg` and runtime QEMU for instantiating the `TCGv` globals themselves.
+
+Users must define this mapping via a global `cpu_tcg_mapping []` array, as can be seen in the following example where `mapped_field` of `CPUArchState` is mapped to the global `tcg_field`. For more complicated examples see the tests in `tests/cpustate.c`.
+```c
+#include <stdint.h>
+#include "tcg/tcg-global-mappings.h"
+
+/* Define a CPU state with some different fields */
+
+typedef struct CPUArchState {
+    uint32_t mapped_field;
+    uint32_t unmapped_field;
+} CPUArchState;
+
+/* Dummy struct, in QEMU this would correspond to TCGv_i32 in tcg.h */
+typedef struct TCGv_i32 {} TCGv_i32;
+
+/* Global TCGv representing CPU state */
+TCGv_i32 tcg_field;
+
+/*
+ * Finally provide a mapping of CPUArchState to TCG globals we care about, here
+ * we map mapped_field to tcg_field
+ */
+cpu_tcg_mapping mappings[] = {
+    CPU_TCG_MAP(CPUArchState, tcg_field, mapped_field),
+};
+
+uint32_t helper_mapped(CPUArchState *env) {
+    return env->mapped_field;
+}
+
+uint32_t helper_unmapped(CPUArchState *env) {
+    return env->unmapped_field;
+}
+```
+Note, the name of the `cpu_tcg_mapping[]` is provided via the `--tcg-global-mappings` flag. For the above example, `helper-to-tcg` emits
+```c
+void emit_single_mapped(TCGv_i32 tmp4, TCGv_ptr env)
+{
+    tcg_gen_mov_i32(tmp4, tcg_field);
+}
+
+void emit_unmapped(TCGv_i32 tmp2, TCGv_ptr env)
+{
+    TCGv_ptr ptr3 = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr3, env, 128ull);
+    tcg_gen_ld_i32(tmp2, ptr3, 0);
+}
+```
+where accesses in the input C code are correctly mapped to the corresponding TCG globals. The unmapped `CPUArchState` access turns into pointer math and a load, whereas the mapped access turns into a `mov` from a global.
+
+Note: the emitted code includes `"translate.h"` which is assumed to include all necessary `extern` TCG global declarations.
+
+### Automatic Calling of Generated Code
+
+Finally, calling the generated code is as simple as including the output of `helper-to-tcg` into the project and manually calling `emit_*(...)`. However, when dealing with an existing frontend that has a lot of helper functions already in use, we simplify this process somewhat for functions that do not require `DisasContext *`. For translated helper functions `helper-to-tcg` emits its own `gen_helper_*()` function definitions
+```c
+/* helper-to-tcg-emitted.c */
+void emit_add(TCGv_ptr env, TCGv_i32 d, TCGv_i32 a, uint32_t imm)
+{
+    tcg_gen_addi_i32(d, a, imm);
+}
+
+/* helper-to-tcg-emitted.h */
+static inline void gen_helper_add_imm(TCGv_ptr env, TCGv_i32 d, TCGv_i32 a, TCGv_i32 imm)
+{
+    emit_add(env, d, a, tcgv_i32_temp(imm)->val);
+}
+```
+then from code that needs to call `gen_helper_add_imm` include
+```c
+/* translate.c */
+
+/*
+ * Include generated gen_helper_*() definitions if using helper-to-tcg, but
+ * only when not generating input IR since the header won't exist at that point.
+ */
+#if defined(TARGET_HELPER_TO_TCG) && !defined(HELPER_TO_TCG_IR_GEN)
+#include "helper-to-tcg-emitted.h"
+#else
+#include "exec/helper-gen.h"
+#endif
+```
+
+This makes it possible to replace a large set of helper functions in bulk.
+
+Emitted code that takes `DisasContext *`, coming either from `"forward-context"` or from load/store instructions, have no `gen_helper_*()` overrides and must be called manually through `emit_*()`.
+
+### Simple Command Usage
+
+Assume a `helpers.c` file with functions to translate, then to obtain LLVM IR
+```bash
+$ clang helpers.c -O0 -Xclang -disable-O0-optnone -S -emit-llvm
+```
+which produces `helpers.ll` to be fed into `helper-to-tcg`
+```bash
+$ ./helper-to-tcg helpers.ll --translate-all-helpers
+```
+where `--translate-all-helpers` means "translate all functions starting with helper_*". Finally, the above command produces `helper-to-tcg-emitted.[c|h]` with emitted TCG code.
+
+By default meson uses `llvm-config` to find LLVM, usually this corresponds to the latest version installed on the system. Since `helper-to-tcg` only supports LLVM 18-23, the path to `llvm-config` can be manually overridden using `meson configure -Dllvm_config_path=...` when needed. This is also useful for testing multiple LLVM versions. If `helper-to-tcg` is used as a part of `QEMU`, this is specified using `../configure -Dhelper_to_tcg:llvm_config_path=...`.
+
+### Testing
+
+When building `helper-to-tcg` as a part of a QEMU project the `end-to-end` tests may be ran via either of the commands
+```bash
+$ make check
+$ make check-helper-to-tcg
+$ meson test --suite 'helper-to-tcg:end-to-end'
+```
+where the last one is useful when building as a standalone project.
+
+On the QEMU end, a docker container has been added for testing with the supported LLVM versions, this may be triggered via
+```bash
+$ make docker-test-helper-to-tcg@debian-llvm
+```
+and will build `helper-to-tcg` along with the current target, run all end-to-end and `check-tcg` tests for each version of LLVM that is targeted.
+
+Debug logging can be turned on via
+```bash
+$ ./helper-to-tcg --debug
+```
+or to restrict logging to given pass
+
+```bash
+$ ./helper-to-tcg --debug-only=${pass}
+```
+where `${pass}` is one of `map-tcg-ops, map-temporaries, map-arguments, tcg-gen-pass, pipeline, transform-geps, prepare-for-opt`.
-- 
2.52.0


