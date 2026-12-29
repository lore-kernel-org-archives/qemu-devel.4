Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E15606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=N1VzZxLV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=BO+XWC7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=H8H303ckf0c5SI28NTqTfL/a2jqqo7Cc9Qfc2SmKYpM=; b=N1VzZxLVD7ZutBAC0nhLZO
	pgqf6kVA/4MK7Jm62F3/CbKOdxrR16P3LVJ4IxrxLtyVnxe3+HxbjJNaVQcy9tyGf3c13ta1KnULL
	+1IB/XVnQ6NBJIpZuZAbN3xaFVRnvG+adBXHy1GgAdcqpstM3VXSQ7nTXoLTm8/p5YgKQ/s8cpAVd
	C/Bi5XTJMLeaDIqO/EaSCCs9cKB01p6NKnQjoxQmaqPMHysgIHsUUB/7yS7aIwA7OW+7nmjOP6SZX
	xwtqXLoVh3jG1N2+ZRDMurBCODPLj2XBi8HxsblxS2ZIOWfHuD4yDDuXyjbWmujXItUqkFloyR3CJ
	ULNvPNUICOng==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxO-0008MO-BJ; Tue, 29 Dec 2026 13:29:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvn-00052w-6H
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:25 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvd-00043J-2Q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=H8H303ckf0c5SI28NTqTfL/a2jqqo7Cc9Qfc2SmKYpM=; b=BO+XWC7Wm19y1PI
 53NSGSTESOueVXYnCCqGezA+2hqen5eyQqTsZW2931d4KJBqSwxwi4q9dLI1HpwQH1iA+Yt9fOgsV
 dfsouMNHkiX6y2y814shaCBIExPGzuQ6ChvlbRF+lkSZpffqQtv9OCVsScf5/z7cUoruZCoJlfM/a
 rc=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 41/56] helper-to-tcg: Add end-to-end tests
Date: Tue, 29 Dec 2026 19:32:56 +0100
Message-ID: <20261229183312.27880-42-anjo@rev.ng>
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

Introduces simple end-to-end tests, providing input functions covering a
variety of features, and expected outputs for each of test and supported
LLVM version.  It is not uncommon for test output to be identical
between LLVM versions, therefore we add output references produced for
our oldest supported version (LLVM 18), and only add newer references
for tests that differ.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/meson.build         |   2 +
 .../helper-to-tcg/tests/call-to-declaration.c | 145 +++++
 .../helper-to-tcg/tests/call-translation.c    |  43 ++
 subprojects/helper-to-tcg/tests/cpustate.c    |  66 +++
 .../helper-to-tcg/tests/forward-context.c     |  21 +
 subprojects/helper-to-tcg/tests/ldst.c        |  19 +
 subprojects/helper-to-tcg/tests/meson.build   | 148 +++++
 .../tests/ref/18/call-to-declaration.c        |  73 +++
 .../tests/ref/18/call-translation.c           |  29 +
 .../helper-to-tcg/tests/ref/18/cpustate.c     |  35 ++
 .../tests/ref/18/forward-context.c            |  28 +
 subprojects/helper-to-tcg/tests/ref/18/ldst.c |  21 +
 .../helper-to-tcg/tests/ref/18/scalar.c       |  80 +++
 .../tests/ref/18/user-pcrel-jump.c            |  32 +
 .../tests/ref/18/vector-layout-f16L.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-f16M.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-f32L.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-f32M.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-f64L.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-f64M.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-f8L.c          | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-f8M.c          | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-t16L.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-t16M.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-t32L.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-t32M.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-t64L.c         | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-t64M.c         | 536 +++++++++++++++++
 .../tests/ref/18/vector-layout-t8L.c          | 548 ++++++++++++++++++
 .../tests/ref/18/vector-layout-t8M.c          | 536 +++++++++++++++++
 .../helper-to-tcg/tests/ref/18/vector.c       |  64 ++
 subprojects/helper-to-tcg/tests/scalar.c      |  67 +++
 .../helper-to-tcg/tests/user-pcrel-jump.c     |  30 +
 .../helper-to-tcg/tests/vector-layout.c       |  61 ++
 subprojects/helper-to-tcg/tests/vector.c      |  51 ++
 35 files changed, 9687 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/tests/call-to-declaration.c
 create mode 100644 subprojects/helper-to-tcg/tests/call-translation.c
 create mode 100644 subprojects/helper-to-tcg/tests/cpustate.c
 create mode 100644 subprojects/helper-to-tcg/tests/forward-context.c
 create mode 100644 subprojects/helper-to-tcg/tests/ldst.c
 create mode 100644 subprojects/helper-to-tcg/tests/meson.build
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/call-to-declaration.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/call-translation.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/cpustate.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/forward-context.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/ldst.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/scalar.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/user-pcrel-jump.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector.c
 create mode 100644 subprojects/helper-to-tcg/tests/scalar.c
 create mode 100644 subprojects/helper-to-tcg/tests/user-pcrel-jump.c
 create mode 100644 subprojects/helper-to-tcg/tests/vector-layout.c
 create mode 100644 subprojects/helper-to-tcg/tests/vector.c

diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 5a4899a111..e710a09836 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -70,3 +70,5 @@ pipeline = executable('helper-to-tcg', sources,
                       include_directories: ['include'] + [incdir],
                       link_args: [ldflags] + [libs] + [syslibs],
                       cpp_args: cpp_args)
+
+subdir('tests')
diff --git a/subprojects/helper-to-tcg/tests/call-to-declaration.c b/subprojects/helper-to-tcg/tests/call-to-declaration.c
new file mode 100644
index 0000000000..e2e28f1f52
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/call-to-declaration.c
@@ -0,0 +1,145 @@
+/*
+ * Test translation of forwarding calls to annotated declarations.
+ */
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/*
+ * Tag all declrations to forward with "helper-to-tcg"
+ */
+
+/* fdecl_tt: (TCGv) -> TCGv */
+ANNOTATE("helper-to-tcg")
+int fdecl_tt(int a);
+
+/* fdecl_it: (immediate) -> TCGv */
+ANNOTATE("helper-to-tcg")
+ANNOTATE("immediate: 0")
+int fdecl_it(int a);
+
+/* fdecl_ii: (immediate) -> immediate */
+ANNOTATE("helper-to-tcg")
+ANNOTATE("returns-immediate")
+ANNOTATE("immediate: 0")
+int fdecl_ii(int a);
+
+/* fdecl_ti: (TCGv) -> immediate */
+ANNOTATE("helper-to-tcg")
+ANNOTATE("returns-immediate")
+int fdecl_ti(int a);
+
+/*
+ * Call fdecl_tt():
+ *  - passing TCGv, and;
+ *  - returning a TCGv.
+ */
+ANNOTATE("helper-to-tcg")
+int f0(int cond, int b)
+{
+    return fdecl_tt(b);
+}
+
+ANNOTATE("helper-to-tcg")
+int f1(int cond, int b)
+{
+    int i = fdecl_tt(b);
+    if (cond) {
+        return i;
+    } else {
+        return i + b;
+    }
+}
+
+/*
+ * Call fdecl_tt():
+ *  - passing an immediate which should materialize to a TCGv, and;
+ *  - returning a TCGv.
+ */
+ANNOTATE("helper-to-tcg")
+ANNOTATE("immediate: 1")
+int f2(int cond, int b)
+{
+    return fdecl_tt(b);
+}
+
+ANNOTATE("helper-to-tcg")
+ANNOTATE("immediate: 1")
+int f3(int cond, int b)
+{
+    int i = fdecl_tt(b);
+    if (cond) {
+        return i * b;
+    } else {
+        return i + b;
+    }
+}
+
+/*
+ * Call fdecl_ii():
+ *  - passing an immediate, and;
+ *  - returning an immediate.
+ */
+ANNOTATE("helper-to-tcg")
+ANNOTATE("immediate: 1")
+int f4(int cond, int b)
+{
+    return fdecl_ii(b);
+}
+
+ANNOTATE("helper-to-tcg")
+ANNOTATE("immediate: 1")
+int f5(int cond, int b)
+{
+    int i = fdecl_ii(b);
+    if (cond) {
+        return i * b;
+    } else {
+        return i + b;
+    }
+}
+
+/*
+ * Call fdecl_ii():
+ *  - passing a TCGv, and;
+ *  - returning an immediate.
+ * (this should fail translation)
+ */
+ANNOTATE("helper-to-tcg")
+int f6(int b)
+{
+    return fdecl_ii(b);
+}
+
+ANNOTATE("helper-to-tcg")
+int f7(int cond, int b)
+{
+    int i = fdecl_ii(b);
+    if (cond) {
+        return i * b;
+    } else {
+        return i + b;
+    }
+}
+
+
+/*
+ * Call fdecl_ti():
+ *  - passing a TCGv, and;
+ *  - returning an immediate.
+ */
+ANNOTATE("helper-to-tcg")
+int f8(int b)
+{
+    return fdecl_ti(b);
+}
+
+ANNOTATE("helper-to-tcg")
+int f9(int cond, int b)
+{
+    int i = fdecl_ti(b);
+    if (cond) {
+        return i * b;
+    } else {
+        return i + b;
+    }
+}
diff --git a/subprojects/helper-to-tcg/tests/call-translation.c b/subprojects/helper-to-tcg/tests/call-translation.c
new file mode 100644
index 0000000000..3c26bfec1e
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/call-translation.c
@@ -0,0 +1,43 @@
+/*
+ * Test translation of dependent functions.
+ *
+ * This test will be ran without --translate-all-helpers, meaning we have to
+ * manually mark them for translation.
+ */
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/*
+ * Only inner0 is marked for translation, outer0 will be skipped.
+ */
+ANNOTATE("helper-to-tcg")
+int inner0(int a)
+{
+    return a + 5;
+}
+
+int outer0(int cond, int b)
+{
+    if (cond) {
+        return inner0(b);
+    }
+    return 0;
+}
+
+/*
+ * Both inner1 and outer1 will be translated since outer1 is marked for
+ * translation and depends on inner1.
+ */
+int inner1(int a)
+{
+    return a + 5;
+}
+
+ANNOTATE("helper-to-tcg")
+int outer1(int cond, int b)
+{
+    if (cond) {
+        return inner1(b);
+    }
+    return 0;
+}
diff --git a/subprojects/helper-to-tcg/tests/cpustate.c b/subprojects/helper-to-tcg/tests/cpustate.c
new file mode 100644
index 0000000000..62a3cf9a6e
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/cpustate.c
@@ -0,0 +1,66 @@
+#include <stddef.h>
+#include <stdint.h>
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/* needs to be in sync with tcg/tcg.h */
+typedef enum TCGType {
+    TCG_TYPE_I32,
+    TCG_TYPE_I64,
+} TCGTYpe;
+
+/*
+ * used in tcg-global-mappings.h, usually provided by osdep.h which we don't
+ * include here.
+ */
+#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
+
+#include "qemu/compiler.h"
+#include "tcg/tcg-global-mappings.h"
+
+typedef struct SpecialData {
+    uint32_t a;
+    uint32_t unmapped_field;
+} SpecialData;
+
+typedef struct CPUArchState {
+    uint32_t regs[32];
+    uint32_t unmapped_field;
+    SpecialData data[8];
+    uint32_t mapped_field;
+} CPUArchState;
+
+/* Dummy struct, in QEMU this would correspond to TCGv_i32 in tcg.h */
+/* Global TCGv's representing CPU state */
+typedef struct {
+    char dummy;
+} TCGv_dummy;
+TCGv_dummy tcg_regs[32];
+TCGv_dummy tcg_a[8];
+TCGv_dummy tcg_field;
+
+cpu_tcg_mapping mappings[] = {
+    CPU_TCG_MAP_ARRAY(CPUArchState, tcg_regs, regs, NULL),
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUArchState, tcg_a, data, a, NULL),
+    CPU_TCG_MAP(CPUArchState, tcg_field, mapped_field),
+};
+
+ANNOTATE("immediate: 1") uint32_t helper_reg(CPUArchState *env, uint32_t i)
+{
+    return env->regs[i];
+}
+
+ANNOTATE("immediate: 1") uint32_t helper_data_a(CPUArchState *env, uint32_t i)
+{
+    return env->data[i].a;
+}
+
+uint32_t helper_single_mapped(CPUArchState *env)
+{
+    return env->mapped_field;
+}
+
+uint32_t helper_unmapped(CPUArchState *env)
+{
+    return env->unmapped_field;
+}
diff --git a/subprojects/helper-to-tcg/tests/forward-context.c b/subprojects/helper-to-tcg/tests/forward-context.c
new file mode 100644
index 0000000000..509a4657d3
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/forward-context.c
@@ -0,0 +1,21 @@
+/*
+ * Test translation of calls to declration
+ */
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+ANNOTATE("helper-to-tcg")
+ANNOTATE("forward-context")
+int fdecl0(int a);
+
+ANNOTATE("helper-to-tcg")
+int f0(int a, int off)
+{
+    return a + fdecl0(off);
+}
+
+ANNOTATE("helper-to-tcg")
+int f1(int a)
+{
+    return f0(a,a) + f0(-a,-a);
+}
diff --git a/subprojects/helper-to-tcg/tests/ldst.c b/subprojects/helper-to-tcg/tests/ldst.c
new file mode 100644
index 0000000000..98358998a0
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ldst.c
@@ -0,0 +1,19 @@
+#include <stdint.h>
+
+/* Opaque CPU state type, will be mapped to tcg_env */
+struct CPUArchState;
+typedef struct CPUArchState CPUArchState;
+
+/* Prototype of QEMU helper guest load/store functions, see exec/cpu_ldst.h */
+uint32_t cpu_ldub_data(CPUArchState *, uint32_t ptr);
+void cpu_stb_data(CPUArchState *, uint32_t ptr, uint32_t data);
+
+uint32_t helper_ld8(CPUArchState *env, uint32_t addr)
+{
+    return cpu_ldub_data(env, addr);
+}
+
+void helper_st8(CPUArchState *env, uint32_t addr, uint32_t data)
+{
+    return cpu_stb_data(env, addr, data);
+}
diff --git a/subprojects/helper-to-tcg/tests/meson.build b/subprojects/helper-to-tcg/tests/meson.build
new file mode 100644
index 0000000000..e1f3e35256
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/meson.build
@@ -0,0 +1,148 @@
+fs = import('fs')
+
+clang_flags = []
+
+sources = {
+    'scalar.c' : ['--translate-all-helpers'],
+    'ldst.c' : [
+        '--translate-all-helpers',
+    ],
+    'vector.c' : [
+        '--translate-all-helpers',
+        '--temp-vector-block=vmem',
+    ],
+    'call-translation.c' : [],
+    'call-to-declaration.c' : [],
+    'forward-context.c' : [],
+    'user-pcrel-jump.c' : [
+        '--user-pcrel-branch-func=target_pcrel_jump',
+        '--user-pcrel-branch-conditional-func=target_pcrel_jump_cond',
+        '--user-pcrel-branch-fallthrough-func=target_pcrel_jump_fall',
+    ],
+}
+
+sources_vector_layout = {
+    'vector-layout.c' : ['--temp-vector-block=tmp_vmem'],
+}
+
+diff = find_program('diff')
+
+# When compiling as a QEMU subproject include the cpustate.c test which pulls
+# in QEMU specific headers.
+if meson.is_subproject()
+    clang_flags += ['-iquote', meson.global_source_root() / 'include']
+    sources += {
+        'cpustate.c' : ['--translate-all-helpers',
+                        '--tcg-global-mappings=mappings'],
+    }
+endif
+
+foreach file : sources.keys()
+    extra_flags = sources.get(file)
+
+    name = file.split('.')[0]
+    name_ll = name + '.ll'
+    name_d  = name_ll + '.d'
+
+    ll = custom_target(name_ll,
+        input: files(file),
+        output: name_ll,
+        depfile: name_d,
+        command: [clang, clang_flags,
+                  '-MD', '-MF', '@DEPFILE@',
+                  '-O0', '-Xclang', '-disable-O0-optnone',
+                  '-g', '-S', '-emit-llvm', '-o', '@OUTPUT@', '@INPUT@']
+    )
+
+    output_prefix = join_paths(meson.current_build_dir(), name)
+    flags = [ll,
+        '--output-enabled=' + output_prefix + '-enabled',
+        '--output-source=' + output_prefix + '.c',
+        '--output-header=' + output_prefix + '.h']
+    flags += extra_flags
+
+    runtest = name + '-run-' + version_major.to_string()
+    test(runtest,
+        pipeline,
+        depends: ll,
+        priority: 2,
+        args: flags,
+        suite: 'helper-to-tcg')
+
+    # Search for the most recent test output reference.
+    ref = ''
+    foreach v : range(version_major + 1)
+        rv = version_major - v
+        mayberef = join_paths(meson.current_source_dir(), 'ref', rv.to_string(),
+                              name + '.c')
+        if fs.exists(mayberef)
+            ref = mayberef
+            break
+        endif
+    endforeach
+    # If found produce a "diff" test with the reference.
+    if ref != ''
+        test(name + '-diff-' + version_major.to_string(),
+            diff,
+            priority: 1,
+            args: ['-u', output_prefix + '.c', ref ], suite: 'helper-to-tcg')
+    endif
+endforeach
+
+# Build and compare tests against references again, but force different vector layouts.
+foreach file : sources_vector_layout.keys()
+    extra_flags = sources_vector_layout.get(file)
+    name = file.split('.')[0]
+    name_ll = name + '.ll'
+
+    ll = custom_target(name_ll,
+        input: files(file),
+        output: name_ll,
+        command: [clang, '-O0', '-Xclang', '-disable-O0-optnone',
+                  '-g', '-S', '-emit-llvm', '-o', '@OUTPUT@', '@INPUT@']
+    )
+
+    foreach size : [8,16,32,64]
+        foreach lane0 : ['LeastSignificant', 'MostSignificant']
+            foreach big_endian: ['true', 'false']
+                test_str = big_endian[0] + size.to_string() + lane0[0]
+                output_prefix = join_paths(meson.current_build_dir(), name + '-' + test_str)
+                runtest = name + '-run-' + test_str
+                test(runtest,
+                    pipeline,
+                    depends: ll,
+                    priority: 2,
+                    args: [ll,
+                           '--output-enabled=' + output_prefix + '-enabled',
+                           '--output-source=' + output_prefix + '.c',
+                           '--output-header=' + output_prefix + '.h',
+                           '--translate-all-helpers',
+                           '--vec-force-big-endian=' + big_endian,
+                           '--vec-block-bytes=' + size.to_string(),
+                           '--vec-lane-0=' + lane0,
+                    ] + extra_flags,
+                    suite: 'helper-to-tcg')
+
+                # Search for the most recent test output reference.
+                ref = ''
+                foreach v : range(version_major + 1)
+                    rv = version_major - v
+                    mayberef = join_paths(meson.current_source_dir(), 'ref',
+                                          rv.to_string(),
+                                          name + '-' + test_str + '.c')
+                    if fs.exists(mayberef)
+                        ref = mayberef
+                        break
+                    endif
+                endforeach
+                # If found produce a "diff" test with the reference.
+                if ref != ''
+                    test(name + '-diff-' + test_str,
+                        diff,
+                        priority: 1,
+                        args: ['-u', output_prefix + '.c', ref ], suite: 'helper-to-tcg')
+                endif
+            endforeach
+        endforeach
+    endforeach
+endforeach
diff --git a/subprojects/helper-to-tcg/tests/ref/18/call-to-declaration.c b/subprojects/helper-to-tcg/tests/ref/18/call-to-declaration.c
new file mode 100644
index 0000000000..cb523308e1
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/call-to-declaration.c
@@ -0,0 +1,73 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "call-to-declaration.h"
+
+/* i32 f0 */
+void emit_f0(TCGv_i32 tmp2, TCGv_i32 tmp0, TCGv_i32 b)
+{
+tcg_gen_mov_i32(tmp2, fdecl_tt(b));
+}
+
+/* i32 f1 */
+void emit_f1(TCGv_i32 tmp4, TCGv_i32 cond, TCGv_i32 b)
+{
+TCGv_i32 i = tcg_temp_new_i32();
+tcg_gen_mov_i32(i, fdecl_tt(b));
+TCGv_i32 tmp6 = tcg_temp_new_i32();
+tcg_gen_movcond_i32(TCG_COND_EQ, tmp6, cond, tcg_constant_i32(0), b, tcg_constant_i32(0));
+tcg_gen_add_i32(tmp4, i, tmp6);
+}
+
+/* i32 f2 */
+void emit_f2(TCGv_i32 tmp2, TCGv_i32 tmp0, uint32_t b)
+{
+tcg_gen_mov_i32(tmp2, fdecl_tt(tcg_constant_i32(b)));
+}
+
+/* i32 f3 */
+void emit_f3(TCGv_i32 tmp4, TCGv_i32 cond, uint32_t b)
+{
+TCGv_i32 tmp5 = tcg_temp_new_i32();
+tcg_gen_mov_i32(tmp5, fdecl_tt(tcg_constant_i32(b)));
+TCGv_i32 tmp6 = tcg_temp_new_i32();
+tcg_gen_mul_i32(tmp6, tmp5, tcg_constant_i32(b));
+tcg_gen_add_i32(tmp5, tmp5, tcg_constant_i32(b));
+tcg_gen_movcond_i32(TCG_COND_EQ, tmp4, cond, tcg_constant_i32(0), tmp5, tmp6);
+}
+
+/* i32 f4 */
+void emit_f4(TCGv_i32 tmp3, TCGv_i32 tmp0, uint32_t b)
+{
+uint32_t imm2 = fdecl_ii(b);
+tcg_gen_movi_i32(tmp3, imm2);
+}
+
+/* i32 f5 */
+void emit_f5(TCGv_i32 tmp7, TCGv_i32 cond, uint32_t b)
+{
+uint32_t i = fdecl_ii(b);
+tcg_gen_movcond_i32(TCG_COND_EQ, tmp7, cond, tcg_constant_i32(0), tcg_constant_i32((i + b)), tcg_constant_i32((i * b)));
+}
+
+/* i32 f8 */
+void emit_f8(TCGv_i32 tmp1, TCGv_i32 b)
+{
+tcg_gen_movi_i32(tmp1, fdecl_ti(b));
+}
+
+/* i32 f9 */
+void emit_f9(TCGv_i32 tmp4, TCGv_i32 cond, TCGv_i32 b)
+{
+TCGv_i32 tmp5 = tcg_temp_new_i32();
+tcg_gen_movi_i32(tmp5, fdecl_ti(b));
+TCGv_i32 tmp6 = tcg_temp_new_i32();
+tcg_gen_mul_i32(tmp6, tmp5, b);
+tcg_gen_add_i32(tmp5, tmp5, b);
+tcg_gen_movcond_i32(TCG_COND_EQ, tmp4, cond, tcg_constant_i32(0), tmp5, tmp6);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/call-translation.c b/subprojects/helper-to-tcg/tests/ref/18/call-translation.c
new file mode 100644
index 0000000000..3fedf9375c
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/call-translation.c
@@ -0,0 +1,29 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "call-translation.h"
+
+/* i32 inner0 */
+void emit_inner0(TCGv_i32 tmp2, TCGv_i32 a)
+{
+tcg_gen_add_i32(tmp2, a, tcg_constant_i32(5));
+}
+
+/* i32 inner1 */
+void emit_inner1(TCGv_i32 tmp2, TCGv_i32 a)
+{
+tcg_gen_add_i32(tmp2, a, tcg_constant_i32(5));
+}
+
+/* i32 outer1 */
+void emit_outer1(TCGv_i32 tmp5, TCGv_i32 cond, TCGv_i32 b)
+{
+TCGv_i32 tmp6 = tcg_temp_new_i32();
+tcg_gen_add_i32(tmp6, b, tcg_constant_i32(5));
+tcg_gen_movcond_i32(TCG_COND_EQ, tmp5, cond, tcg_constant_i32(0), tcg_constant_i32(0), tmp6);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/cpustate.c b/subprojects/helper-to-tcg/tests/ref/18/cpustate.c
new file mode 100644
index 0000000000..89571818a9
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/cpustate.c
@@ -0,0 +1,35 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "cpustate.h"
+
+/* i32 helper_reg */
+void emit_reg(TCGv_i32 tmp5, TCGv_ptr env, uint32_t i)
+{
+tcg_gen_mov_i32(tmp5, tcg_regs[((uint64_t)(uint32_t)i)]);
+}
+
+/* i32 helper_data_a */
+void emit_data_a(TCGv_i32 tmp6, TCGv_ptr env, uint32_t i)
+{
+tcg_gen_mov_i32(tmp6, tcg_a[((uint64_t)(uint32_t)i)]);
+}
+
+/* i32 helper_single_mapped */
+void emit_single_mapped(TCGv_i32 tmp4, TCGv_ptr env)
+{
+tcg_gen_mov_i32(tmp4, tcg_field);
+}
+
+/* i32 helper_unmapped */
+void emit_unmapped(TCGv_i32 tmp2, TCGv_ptr env)
+{
+TCGv_ptr ptr3 = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(ptr3, env, 128ull);
+tcg_gen_ld_i32(tmp2, ptr3, 0);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/forward-context.c b/subprojects/helper-to-tcg/tests/ref/18/forward-context.c
new file mode 100644
index 0000000000..c46b43d42d
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/forward-context.c
@@ -0,0 +1,28 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "forward-context.h"
+
+/* i32 f0 */
+void emit_f0(DisasContext *ctx, TCGv_i32 tmp2, TCGv_i32 a, TCGv_i32 off)
+{
+TCGv_i32 tmp3 = tcg_temp_new_i32();
+tcg_gen_mov_i32(tmp3, fdecl0(ctx, off));
+tcg_gen_add_i32(tmp2, tmp3, a);
+}
+
+/* i32 f1 */
+void emit_f1(DisasContext *ctx, TCGv_i32 tmp2, TCGv_i32 a)
+{
+TCGv_i32 tmp3 = tcg_temp_new_i32();
+tcg_gen_mov_i32(tmp3, fdecl0(ctx, a));
+TCGv_i32 tmp4 = tcg_temp_new_i32();
+tcg_gen_sub_i32(tmp4, tcg_constant_i32(0), a);
+tcg_gen_mov_i32(tmp2, fdecl0(ctx, tmp4));
+tcg_gen_add_i32(tmp2, tmp2, tmp3);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/ldst.c b/subprojects/helper-to-tcg/tests/ref/18/ldst.c
new file mode 100644
index 0000000000..e74fcb1549
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/ldst.c
@@ -0,0 +1,21 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "ldst.h"
+
+/* i32 helper_ld8 */
+void emit_ld8(DisasContext *ctx, TCGv_i32 tmp4, TCGv_ptr env, TCGv_i32 addr)
+{
+tcg_gen_qemu_ld_i32(tmp4, addr, ctx->mmu_idx, MO_8);
+}
+
+/* void helper_st8 */
+void emit_st8(DisasContext *ctx, TCGv_ptr env, TCGv_i32 addr, TCGv_i32 data)
+{
+tcg_gen_qemu_st_i32(data, addr, ctx->mmu_idx, MO_8);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/scalar.c b/subprojects/helper-to-tcg/tests/ref/18/scalar.c
new file mode 100644
index 0000000000..8c0e1b02c7
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/scalar.c
@@ -0,0 +1,80 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "scalar.h"
+
+/* i32 helper_add */
+void emit_add(TCGv_i32 tmp2, TCGv_i32 a, TCGv_i32 b)
+{
+tcg_gen_add_i32(tmp2, b, a);
+}
+
+/* i32 helper_cmov */
+void emit_cmov(TCGv_i32 tmp5, TCGv_i32 c0, TCGv_i32 c1, TCGv_i32 a, TCGv_i32 b)
+{
+tcg_gen_movcond_i32(TCG_COND_LTU, tmp5, c0, c1, a, b);
+}
+
+/* i32 helper_cmov_imm */
+void emit_cmov_imm(TCGv_i32 tmp6, uint32_t imm)
+{
+tcg_gen_movi_i32(tmp6, (((uint32_t)imm > (uint32_t)31) ? 0 : imm));
+}
+
+/* i32 helper_slt8 */
+void emit_slt8(TCGv_i32 tmp2, TCGv_i32 a, TCGv_i32 b)
+{
+TCGv_i32 tmp3 = tcg_temp_new_i32();
+tcg_gen_ext8s_i32(tmp3, a);
+TCGv_i32 tmp4 = tcg_temp_new_i32();
+tcg_gen_ext8s_i32(tmp4, b);
+tcg_gen_setcond_i32(TCG_COND_LT, tmp2, tmp3, tmp4);
+}
+
+/* i32 helper_slt8_iv */
+void emit_slt8_iv(TCGv_i32 tmp2, uint8_t imm, TCGv_i32 a)
+{
+TCGv_i32 tmp4 = tcg_temp_new_i32();
+tcg_gen_ext8s_i32(tmp4, a);
+tcg_gen_setcond_i32(TCG_COND_LT, tmp2, tcg_constant_i32(((uint32_t)(int8_t)imm)), tmp4);
+}
+
+/* i32 helper_slt8_vi */
+void emit_slt8_vi(TCGv_i32 tmp2, TCGv_i32 a, uint8_t imm)
+{
+TCGv_i32 tmp3 = tcg_temp_new_i32();
+tcg_gen_ext8s_i32(tmp3, a);
+tcg_gen_setcondi_i32(TCG_COND_LT, tmp2, tmp3, ((uint32_t)(int8_t)imm));
+}
+
+/* i32 helper_ult32_arith_iiv */
+void emit_ult32_arith_iiv(TCGv_i32 tmp6, uint8_t imm0, uint8_t imm1, TCGv_i32 tmp2)
+{
+tcg_gen_movi_i32(tmp6, ((uint32_t)(imm0 + -5) < (uint32_t)imm1));
+}
+
+/* i32 helper_smax8 */
+void emit_smax8(TCGv_i32 tmp2, TCGv_i32 a)
+{
+TCGv_i32 tmp3 = tcg_temp_new_i32();
+tcg_gen_ext8s_i32(tmp3, a);
+tcg_gen_smax_i32(tmp2, tmp3, tcg_constant_i32(((uint32_t)(int8_t)(uint8_t) 247)));
+tcg_gen_ext8s_i32(tmp2, tmp2);
+}
+
+/* i32 helper_rotl32 */
+void emit_rotl32(TCGv_i32 tmp2, TCGv_i32 a)
+{
+tcg_gen_extract2_i32(tmp2, a, a, 32 - (5 % 32));
+}
+
+/* i64 helper_rotl64 */
+void emit_rotl64(TCGv_i64 tmp2, TCGv_i64 a)
+{
+tcg_gen_extract2_i64(tmp2, a, a, 64 - (5ull % 64));
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/user-pcrel-jump.c b/subprojects/helper-to-tcg/tests/ref/18/user-pcrel-jump.c
new file mode 100644
index 0000000000..1549ad890b
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/user-pcrel-jump.c
@@ -0,0 +1,32 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "user-pcrel-jump.h"
+
+/* void prcel_jump */
+void emit_prcel_jump(TCGv_i32 off)
+{
+TCGv_i32 ea = tcg_temp_new_i32();
+if (30 > 0) {
+tcg_gen_deposit_i32(ea, tcg_constant_i32(3), off, 2, 30);
+}
+target_pcrel_jump(ea);
+}
+
+/* void prcel_condjump */
+void emit_prcel_condjump(TCGv_i32 cond, TCGv_i32 off)
+{
+TCGLabel * label8 = gen_new_label();
+tcg_gen_brcondi_i32(TCG_COND_EQ, cond, 0, label8);
+TCGv_i32 ea = tcg_temp_new_i32();
+if (30 > 0) {
+tcg_gen_deposit_i32(ea, tcg_constant_i32(3), off, 2, 30);
+}
+target_pcrel_jump(ea);
+gen_set_label(label8);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16L.c
new file mode 100644
index 0000000000..e6067fc818
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16L.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f16L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x807060504030201, 0x100F0E0D0C0B0A09, 0x1817161514131211, 0x201F1E1D1C1B1A19};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16M.c
new file mode 100644
index 0000000000..ddc32f7223
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16M.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f16M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x90A0B0C0D0E0F10, 0x102030405060708, 0x191A1B1C1D1E1F20, 0x1112131415161718};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32L.c
new file mode 100644
index 0000000000..0a6ba125f8
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32L.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f32L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x807060504030201, 0x100F0E0D0C0B0A09, 0x1817161514131211, 0x201F1E1D1C1B1A19};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32M.c
new file mode 100644
index 0000000000..6b47ced049
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32M.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f32M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x191A1B1C1D1E1F20, 0x1112131415161718, 0x90A0B0C0D0E0F10, 0x102030405060708};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64L.c
new file mode 100644
index 0000000000..7e7e30ae53
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64L.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f64L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x807060504030201, 0x100F0E0D0C0B0A09, 0x1817161514131211, 0x201F1E1D1C1B1A19};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64M.c
new file mode 100644
index 0000000000..682f663680
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64M.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f64M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x191A1B1C1D1E1F20, 0x1112131415161718, 0x90A0B0C0D0E0F10, 0x102030405060708};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8L.c
new file mode 100644
index 0000000000..302bce9e87
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8L.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f8L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x807060504030201, 0x100F0E0D0C0B0A09, 0x1817161514131211, 0x201F1E1D1C1B1A19};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8M.c
new file mode 100644
index 0000000000..f7ef042f65
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8M.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-f8M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x102030405060708, 0x90A0B0C0D0E0F10, 0x1112131415161718, 0x191A1B1C1D1E1F20};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16L.c
new file mode 100644
index 0000000000..ed07cba032
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16L.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t16L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 16);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x100F0E0D0C0B0A09, 0x807060504030201, 0x201F1E1D1C1B1A19, 0x1817161514131211};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16M.c
new file mode 100644
index 0000000000..04b20ace88
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16M.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t16M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x102030405060708, 0x90A0B0C0D0E0F10, 0x1112131415161718, 0x191A1B1C1D1E1F20};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32L.c
new file mode 100644
index 0000000000..3594ac9f9a
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32L.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t32L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 32);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x201F1E1D1C1B1A19, 0x1817161514131211, 0x100F0E0D0C0B0A09, 0x807060504030201};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32M.c
new file mode 100644
index 0000000000..caf2b47d95
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32M.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t32M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x102030405060708, 0x90A0B0C0D0E0F10, 0x1112131415161718, 0x191A1B1C1D1E1F20};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64L.c
new file mode 100644
index 0000000000..d2303d6a5e
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64L.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t64L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 64);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x201F1E1D1C1B1A19, 0x1817161514131211, 0x100F0E0D0C0B0A09, 0x807060504030201};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64M.c
new file mode 100644
index 0000000000..829121bacd
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64M.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t64M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x102030405060708, 0x90A0B0C0D0E0F10, 0x1112131415161718, 0x191A1B1C1D1E1F20};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8L.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8L.c
new file mode 100644
index 0000000000..63d4d4f64e
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8L.c
@@ -0,0 +1,548 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t8L.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 1;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 2;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 4;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+const size_t bbytes = MIN(vbytes, 8);
+const size_t lanes_per_block = bbytes / 8;
+g_assert((lanes_per_block & (lanes_per_block - 1)) == 0);
+return i ^ (lanes_per_block - 1);
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x807060504030201, 0x100F0E0D0C0B0A09, 0x1817161514131211, 0x201F1E1D1C1B1A19};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x807060504030201);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8M.c b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8M.c
new file mode 100644
index 0000000000..15abc4724e
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8M.c
@@ -0,0 +1,536 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector-layout-t8M.h"
+
+/* Vector size-changing ops. */
+#define HELPER_H "helper-to-tcg-support-helpers.h"
+#include "exec/helper-proto-common.h"
+#include "exec/helper-proto.h.inc"
+#include "exec/helper-gen-common.h"
+#include "exec/helper-gen.h.inc"
+
+static inline size_t G_GNUC_UNUSED ind_8(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_16(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_32(size_t i, size_t vbytes)
+{
+return i;
+}
+
+static inline size_t G_GNUC_UNUSED ind_64(size_t i, size_t vbytes)
+{
+return i;
+}
+
+void HELPER(vec_trunc_16_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_16_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_16_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int16_t *) d)[ind_16(i, n * sizeof(int16_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_8)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint8_t *) d)[ind_8(i, n * sizeof(uint8_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_8(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_8(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint8_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_8_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int8_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int8_t *) a)[ind_8(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_8_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_8_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_32_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_32_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_32_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int32_t *) d)[ind_32(i, n * sizeof(int32_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_16)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint16_t *) d)[ind_16(i, n * sizeof(uint16_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_16(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_16(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint16_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_16_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int16_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int16_t *) a)[ind_16(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_16_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_16_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_trunc_64_32)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint64_t);
+for (size_t i = 0; i < n; ++i) {
+((uint32_t *) d)[ind_32(i, n * sizeof(uint32_t))] = ((uint64_t *) a)[ind_64(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_trunc_64_32(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_trunc_64_32(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_zext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(uint32_t);
+for (size_t i = 0; i < n; ++i) {
+((uint64_t *) d)[ind_64(i, n * sizeof(uint64_t))] = ((uint32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_zext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_zext_32_64(d, a, tcg_constant_i32(size));
+}
+
+void HELPER(vec_sext_32_64)(void *d, void *a, uint32_t size)
+{
+const size_t n = size / sizeof(int32_t);
+for (size_t i = 0; i < n; ++i) {
+((int64_t *) d)[ind_64(i, n * sizeof(int64_t))] = ((int32_t *) a)[ind_32(i, size)];
+}
+}
+
+static inline void G_GNUC_UNUSED gen_vec_sext_32_64(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t aofs, uint32_t size)
+{
+TCGv_ptr d = tcg_temp_new_ptr();
+TCGv_ptr a = tcg_temp_new_ptr();
+tcg_gen_addi_ptr(d, dbase, dofs);
+tcg_gen_addi_ptr(a, abase, aofs);
+gen_helper_vec_sext_32_64(d, a, tcg_constant_i32(size));
+}
+
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, tmp_vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, tmp_vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_constant */
+void emit_vec_constant(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+static const uint64_t vec3_data[] = {0x102030405060708, 0x90A0B0C0D0E0F10, 0x1112131415161718, 0x191A1B1C1D1E1F20};
+tcg_gen_gvec_mov_var(MO_64, vec3, 0, tcg_constant_ptr(vec3_data), 0, 32, 32);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_splat */
+void emit_vec_splat(TCGv_ptr d, TCGv_ptr a)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+tcg_gen_gvec_dup_imm_var(MO_64, vec3, 0, 32, 32, 0x102030405060708);
+tcg_gen_gvec_add_var(MO_8, d, 0, a, 0, vec3, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint8_t */
+void emit_vec_trunc_uint64_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 32);
+gen_vec_trunc_64_8(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_8, d, 0, vec3, 0, vec4, 0, 32, 32);
+}
+
+/* void helper_vec_trunc_uint64_t_uint16_t */
+void emit_vec_trunc_uint64_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec4, 0, a, 0, 256);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_trunc_64_16(vec3, 0, b, 0, 256);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_trunc_uint32_t_uint8_t */
+void emit_vec_trunc_uint32_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_8(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint32_t_uint16_t */
+void emit_vec_trunc_uint32_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_add_var(MO_32, vec4, 0, b, 0, a, 0, 128, 128);
+gen_vec_trunc_32_16(d, 0, vec4, 0, 128);
+}
+
+/* void helper_vec_trunc_uint16_t_uint8_t */
+void emit_vec_trunc_uint16_t_uint8_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+tcg_gen_gvec_add_var(MO_16, vec4, 0, b, 0, a, 0, 64, 64);
+gen_vec_trunc_16_8(d, 0, vec4, 0, 64);
+}
+
+/* void helper_vec_zext_uint8_t_uint64_t */
+void emit_vec_zext_uint8_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint16_t_uint64_t */
+void emit_vec_zext_uint16_t_uint64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_zext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_zext_uint8_t_uint32_t */
+void emit_vec_zext_uint8_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint16_t_uint32_t */
+void emit_vec_zext_uint16_t_uint32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_zext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_zext_uint8_t_uint16_t */
+void emit_vec_zext_uint8_t_uint16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_zext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
+
+/* void helper_vec_sext_int8_t_int64_t */
+void emit_vec_sext_int8_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_8_64(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int16_t_int64_t */
+void emit_vec_sext_int16_t_int64_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 256);
+gen_vec_sext_16_64(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_64, d, 0, vec3, 0, vec4, 0, 256, 256);
+}
+
+/* void helper_vec_sext_int8_t_int32_t */
+void emit_vec_sext_int8_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_8_32(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int16_t_int32_t */
+void emit_vec_sext_int16_t_int32_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec4, 0, a, 0, 64);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+gen_vec_sext_16_32(vec3, 0, b, 0, 64);
+tcg_gen_gvec_add_var(MO_32, d, 0, vec3, 0, vec4, 0, 128, 128);
+}
+
+/* void helper_vec_sext_int8_t_int16_t */
+void emit_vec_sext_int8_t_int16_t(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec4 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec4, 0, a, 0, 32);
+TCGv_ptr vec3 = temp_new_gvec(&mem, 64);
+gen_vec_sext_8_16(vec3, 0, b, 0, 32);
+tcg_gen_gvec_add_var(MO_16, d, 0, vec3, 0, vec4, 0, 64, 64);
+}
diff --git a/subprojects/helper-to-tcg/tests/ref/18/vector.c b/subprojects/helper-to-tcg/tests/ref/18/vector.c
new file mode 100644
index 0000000000..03db2c74ff
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/ref/18/vector.c
@@ -0,0 +1,64 @@
+#include "qemu/osdep.h"
+#include "qemu/log.h"
+#include "cpu.h"
+#include "translate.h"
+#include "tcg/tcg-op.h"
+#include "tcg/tcg-op-gvec.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-global-mappings.h"
+#include "vector.h"
+
+/* Vector memory */
+typedef struct VectorMem {
+    uint32_t allocated;
+} VectorMem;
+
+static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)
+{
+    uint32_t off = ROUND_UP(mem->allocated, size);
+    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, vmem));
+    mem->allocated = off + size;
+    TCGv_ptr ptr = tcg_temp_new_ptr();
+    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, vmem) + off);
+    return ptr;
+}
+
+/* void helper_vec_splat_reg */
+void emit_vec_splat_reg(TCGv_ptr d, TCGv_i32 imm)
+{
+tcg_gen_gvec_dup_i32_var(MO_8, d, 0, 32ull, 32ull, imm);
+}
+
+/* void helper_vec_splat_imm */
+void emit_vec_splat_imm(TCGv_ptr d, uint8_t imm)
+{
+tcg_gen_gvec_dup_imm_var(MO_8, d, 0, 32ull, 32ull, imm);
+}
+
+/* void helper_vec_add */
+void emit_vec_add(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+tcg_gen_gvec_add_var(MO_8, d, 0, b, 0, a, 0, 32, 32);
+}
+
+/* void helper_vec_add32 */
+void emit_vec_add32(TCGv_ptr d, TCGv_ptr a, TCGv_ptr b)
+{
+tcg_gen_gvec_add_var(MO_32, d, 0, b, 0, a, 0, 128, 128);
+}
+
+/* i32 helper_vec_reduce_add32 */
+void emit_vec_reduce_add32(TCGv_i32 tmp2, TCGv_ptr a, TCGv_ptr b)
+{
+VectorMem mem = {0};
+TCGv_ptr vec3 = temp_new_gvec(&mem, 128);
+tcg_gen_gvec_xor_var(MO_32, vec3, 0, b, 0, a, 0, 128, 128);
+tcg_gen_gvec_add_var(MO_32, vec3, 0, vec3, 0, vec3, 64, 64, 64);
+tcg_gen_gvec_add_var(MO_32, vec3, 0, vec3, 0, vec3, 32, 32, 32);
+tcg_gen_gvec_add_var(MO_32, vec3, 0, vec3, 0, vec3, 16, 16, 16);
+tcg_gen_gvec_add_var(MO_32, vec3, 0, vec3, 0, vec3, 8, 8, 8);
+tcg_gen_ld_i32(tmp2, vec3, 0);
+TCGv_i32 tmp9 = tcg_temp_new_i32();
+tcg_gen_ld_i32(tmp9, vec3, 4);
+tcg_gen_add_i32(tmp2, tmp2, tmp9);
+}
diff --git a/subprojects/helper-to-tcg/tests/scalar.c b/subprojects/helper-to-tcg/tests/scalar.c
new file mode 100644
index 0000000000..1e91bb80fd
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/scalar.c
@@ -0,0 +1,67 @@
+#include <stdint.h>
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/* Simple arithmetic */
+uint32_t helper_add(uint32_t a, uint32_t b)
+{
+    return a + b;
+}
+
+/* Control flow reducable to conditinal move */
+uint32_t helper_cmov(uint32_t c0, uint32_t c1, uint32_t a, uint32_t b)
+{
+    if (c0 < c1) {
+        return a;
+    } else {
+        return b;
+    }
+}
+
+/* Conditional move of immediates, folded to a C ternary */
+ANNOTATE("immediate: 0") uint32_t helper_cmov_imm(uint32_t imm)
+{
+    return imm > 31 ? 0 : imm;
+}
+
+/*
+ * Mixed narrow immediate/value comparisons to catch accidental C promotion
+ * errors.
+ */
+
+uint32_t helper_slt8(int8_t a, int8_t b)
+{
+    return a < b;
+}
+
+ANNOTATE("immediate: 0") uint32_t helper_slt8_iv(int8_t imm, int8_t a)
+{
+    return imm < a;
+}
+
+ANNOTATE("immediate: 1") uint32_t helper_slt8_vi(int8_t a, int8_t imm)
+{
+    return a < imm;
+}
+
+ANNOTATE("immediate: 0, 1")
+uint32_t helper_ult32_arith_iiv(uint8_t imm0, uint8_t imm1, uint32_t a)
+{
+    return (uint32_t)(imm0 - 5u) < imm1;
+}
+
+uint32_t helper_smax8(int8_t a)
+{
+    return a > -9 ? a : -9;
+}
+
+/* Funnel shift by a constant. */
+uint32_t helper_rotl32(uint32_t a)
+{
+    return (a << 5) | (a >> 27);
+}
+
+uint64_t helper_rotl64(uint64_t a)
+{
+    return (a << 5) | (a >> 59);
+}
diff --git a/subprojects/helper-to-tcg/tests/user-pcrel-jump.c b/subprojects/helper-to-tcg/tests/user-pcrel-jump.c
new file mode 100644
index 0000000000..87dfa857c2
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/user-pcrel-jump.c
@@ -0,0 +1,30 @@
+/*
+ * Test translation custom jump instructions
+ *
+ * (experimental)
+ */
+
+#define ANNOTATE(str) __attribute__((annotate("helper-to-tcg")))
+
+ANNOTATE("immediate: 0")
+void target_pcrel_jump(int pc);
+ANNOTATE("immediate: 0")
+void target_pcrel_jump_cond(int pc);
+ANNOTATE("immediate: 0")
+void target_pcrel_jump_fall(int pc);
+
+ANNOTATE("helper-to-tcg")
+void prcel_jump(int off)
+{
+    int ea = 4 * off + 3;
+    target_pcrel_jump(ea);
+}
+
+ANNOTATE("helper-to-tcg")
+void prcel_condjump(int cond, int off)
+{
+    if (cond) {
+        int ea = 4 * off + 3;
+        target_pcrel_jump(ea);
+    }
+}
diff --git a/subprojects/helper-to-tcg/tests/vector-layout.c b/subprojects/helper-to-tcg/tests/vector-layout.c
new file mode 100644
index 0000000000..b9d6c00ca5
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/vector-layout.c
@@ -0,0 +1,61 @@
+#include <stdint.h>
+#include <string.h>
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/* Provides the size of the `--temp-vector-block=tmp_vmem` field. */
+struct CPUArchState {
+    uint8_t tmp_vmem[1024];
+} env;
+
+ANNOTATE("ptr-to-vector: 0, 1")
+void helper_vec_constant(void *restrict d, void *restrict a)
+{
+    const uint8_t arr[] = {
+        1,  2,  3,  4,  5,  6,  7,  8,  9,  10, 11, 12, 13, 14, 15, 16,
+        17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
+    };
+    for (int i = 0; i < 32; ++i) {
+        ((uint8_t *)d)[i] = ((uint8_t *)a)[i] + arr[i];
+    }
+}
+
+ANNOTATE("ptr-to-vector: 0, 1")
+void helper_vec_splat(void *restrict d, void *restrict a)
+{
+    const uint8_t arr[] = {
+        1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8,
+        1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8,
+    };
+    for (int i = 0; i < 32; ++i) {
+        ((uint8_t *)d)[i] = ((uint8_t *)a)[i] + arr[i];
+    }
+}
+
+#define GENSZ(NAME, SRC, DST)                                                  \
+    ANNOTATE("ptr-to-vector: 0, 1, 2")                                         \
+    void helper_vec_##NAME##_##SRC##_##DST(void *restrict d, void *restrict a, \
+                                           void *restrict b)                   \
+    {                                                                          \
+        for (int i = 0; i < 32; ++i) {                                         \
+            ((DST *)d)[i] = (DST)((SRC *)a)[i] + (DST)((SRC *)b)[i];           \
+        }                                                                      \
+    }
+
+GENSZ(trunc, uint64_t, uint8_t)
+GENSZ(trunc, uint64_t, uint16_t)
+GENSZ(trunc, uint32_t, uint8_t)
+GENSZ(trunc, uint32_t, uint16_t)
+GENSZ(trunc, uint16_t, uint8_t)
+
+GENSZ(zext, uint8_t, uint64_t)
+GENSZ(zext, uint16_t, uint64_t)
+GENSZ(zext, uint8_t, uint32_t)
+GENSZ(zext, uint16_t, uint32_t)
+GENSZ(zext, uint8_t, uint16_t)
+
+GENSZ(sext, int8_t, int64_t)
+GENSZ(sext, int16_t, int64_t)
+GENSZ(sext, int8_t, int32_t)
+GENSZ(sext, int16_t, int32_t)
+GENSZ(sext, int8_t, int16_t)
diff --git a/subprojects/helper-to-tcg/tests/vector.c b/subprojects/helper-to-tcg/tests/vector.c
new file mode 100644
index 0000000000..daef449b25
--- /dev/null
+++ b/subprojects/helper-to-tcg/tests/vector.c
@@ -0,0 +1,51 @@
+#include <stdint.h>
+
+#define ANNOTATE(str) __attribute__((annotate(str)))
+
+/* Provides the size of the `--temp-vector-block=vmem` field. */
+struct CPUArchState {
+    uint8_t vmem[1024];
+} env;
+
+ANNOTATE("ptr-to-vector: 0")
+void helper_vec_splat_reg(void *restrict d, uint8_t imm)
+{
+    for (int i = 0; i < 32; ++i) {
+        ((uint8_t *)d)[i] = imm;
+    }
+}
+
+ANNOTATE("immediate: 1")
+ANNOTATE("ptr-to-vector: 0")
+void helper_vec_splat_imm(void *restrict d, uint8_t imm)
+{
+    for (int i = 0; i < 32; ++i) {
+        ((uint8_t *)d)[i] = imm;
+    }
+}
+
+ANNOTATE("ptr-to-vector: 0, 1, 2")
+void helper_vec_add(void *restrict d, void *restrict a, void *restrict b)
+{
+    for (int i = 0; i < 32; ++i) {
+        ((uint8_t *)d)[i] = ((uint8_t *)a)[i] + ((uint8_t *)b)[i];
+    }
+}
+
+ANNOTATE("ptr-to-vector: 0, 1, 2")
+void helper_vec_add32(void *restrict d, void *restrict a, void *restrict b)
+{
+    for (int i = 0; i < 32; ++i) {
+        ((uint32_t *)d)[i] = ((uint32_t *)a)[i] + ((uint32_t *)b)[i];
+    }
+}
+
+ANNOTATE("ptr-to-vector: 0, 1")
+uint32_t helper_vec_reduce_add32(void *restrict a, void *restrict b)
+{
+    uint32_t sum = 0;
+    for (int i = 0; i < 32; ++i) {
+        sum += ((uint32_t *)a)[i] ^ ((uint32_t *)b)[i];
+    }
+    return sum;
+}
-- 
2.52.0


