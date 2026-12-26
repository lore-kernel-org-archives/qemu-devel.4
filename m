Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59487606A320
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 05:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=OMF7oWxr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhKmc-00055Z-55; Sat, 26 Dec 2026 00:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xhKma-00055Q-Kv
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 00:57:32 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xhKmV-0001Ms-Ki
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 00:57:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798264637;
 bh=hWR7F8hV4wONN+VeIYg8Xdw7RHp4ERSp8Ov46hpsoAM=;
 h=From:To:Cc:Subject:Date;
 b=OMF7oWxrh7Eok/FSJUmVTmYfg8jpZ1ifXpCWotT9hqCdXWvpGhrpFP9WiqyzqQNzU
 bOtGAxg2Sl8DuUaieNC3l2f6eB/rEb2dwRkvH5700DOs0bU5zCbOvRlpF0/9p/mt9W
 B/MMMp2wamH3Iu58meNYeL5aluB/zKyzdwdgJXcY=
Received: from Dell265.. ([198.137.20.39])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id E4DA08FA; Sat, 26 Dec 2026 13:57:13 +0800
X-QQ-mid: xmsmtpt1798264633trhmuxs9j
Message-ID: <tencent_5D82738FE0F97939CD496FF9AA85665C0706@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLMG66BsbjqT+Ev1oHlpU0B9wvOo7tQyBFt0Qb3OthbyknhEBarS
 GfLfCBm3kE745IQTApjTtS73NX2/jb5fKsk7YDMlciylpUCFGC7bV4dknuskbyD+9MArhv6C3kl3
 AHpDbsF5uF6kyd9n4OfC9uNE4ZO16Ck7A/ijQfALZ1DT5zedcgBxgu4uAkEKZY5feUz62ziYdNCt
 VhIBdyRkbH1JEo9dunee2g9fKGEQWaw6e3V82Xtka/zGgOvbS4Icb0MpudWRincPrwcbcTamyGjR
 aWNUa2s1saRHNivoxN+ze2oAfu3BYEDpEAm3IuQSHAvbolIdXxlEQkQeJxV4MQH87xAg2ef1Jp8v
 HWYQX3wRYQihBX6xQKpDh1Xv/wedbLCR6ZJ/WPAsE7zcVGrmSY3HaqLyhhuaD/QeYHSbHIV9fm4/
 D7J3tSat8TYK1aJFmiBDIi308FcAIfyZd1x3La+A6pENjFW08qxURUxxnB9QJ/ADhUSRFVsZjf8/
 FKHolqJeoLzIbYpicbquC7qay3GNWSJzrp7zrIs3vVhWre9kIx/xO0nE7zPDKLROCBa0oWgbHVBA
 z0eGb62DVt7tUZJKtOEJ10489soFrbfwybbQ3IMepgGw8E9W5C7cpvQHgughhuNMyeY/rED4Gh2f
 vKH6MYCG8jAb31UL5QZohrvSCKQPQViOaeCdQLX5MzRBq5GR9aDCsKUb72DeFMmJWsEhEQJ1Qkj2
 EZVn+KF5DiqBObXY722TBmZU/V9yrdacEFTIoBUdB0rH+izGgn5y0nLEMXucSn9QZmrcknkWciCe
 V/Gdi+UkntxKXDLWGZFNB5hFXJiIt6Jlkg2DrnhYgpyjhCDEkwkod58VeMZ+tWn2YF2UQdo7drMg
 eWinERsKb2cTc9a5OSGUiLwXMuCLP5Miqlg3WhSGZmjhkcPuWPEN2pUjqCw5iA1AgDCBncTGSgPq
 HsI0GaKgz5tS0T5gWz0o/B8BqHzBvqazzG0wGDCgfkaNZDLvH8QQN14wKx5vUqClso9ME50jRcc4
 nTpt0mdrk5JryxMT/6GVzX+e/erPYh/aatK+FAVaL2kjEDaYzP8zSluk62qDM8c/hSrqt5hQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/i386: Preserve flags when SETcc,
 PUSHF or CFCMOVcc faults
Date: Sat, 26 Dec 2026 00:57:12 -0500
X-OQ-MSGID: <20261226055713.1079033-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.47;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SETcc, PUSHF and CFCMOVcc can compute the flags before accessing
memory. If the memory access then causes a page fault, QEMU restores
the old CC_OP, although CC_SRC has already been updated.

This leaves the flags in an inconsistent state, so the instruction can
produce a wrong result when it is restarted.

This issue arises in both system mode and user mode. In user mode, a
SIGSEGV handler repairs the page and continues. In system mode, the
guest kernel handles the fault, so the first write to a new page with
SETcc can trigger the issue. The program just continues with a wrong
result.

We can record the updated CC_OP before the memory access, so that QEMU
restores the correct flag state on a fault.

AI-used-for: code, tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 target/i386/tcg/emit.c.inc      |    8 +++
 target/i386/tcg/translate.c     |   11 ++++
 tests/tcg/x86_64/cfcmov-fault.c |   92 +++++++++++++++++++++++++++++++++++++
 tests/tcg/x86_64/meson.build    |    2 +
 tests/tcg/x86_64/setcc-fault.c  |   96 +++++++++++++++++++++++++++++++++++++++
 5 files changed, 208 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/x86_64/cfcmov-fault.c
 create mode 100644 tests/tcg/x86_64/setcc-fault.c

diff --git a/target/i386/tcg/emit.c.inc b/target/i386/tcg/emit.c.inc
index 49d3322..71a437c 100644
--- a/target/i386/tcg/emit.c.inc
+++ b/target/i386/tcg/emit.c.inc
@@ -1641,6 +1641,7 @@ static void gen_CFCMOVcc_ld(DisasContext *s, X86DecodedInsn *decode)
     MemOp ot = decode->op[2].ot;
 
     gen_jcc_noeob(s, cond ^ 1, label_false);
+    gen_restore_cc_op_on_fault(s);
     gen_op_ld_v(s, ot, s->T0, s->A0);
     gen_set_label(label_false);
 }
@@ -1652,6 +1653,7 @@ static void gen_CFCMOVcc_st(DisasContext *s, X86DecodedInsn *decode)
     MemOp ot = decode->op[0].ot;
 
     gen_jcc_noeob(s, cond ^ 1, label_false);
+    gen_restore_cc_op_on_fault(s);
     gen_op_st_v(s, ot, s->T0, s->A0);
     gen_set_label(label_false);
 }
@@ -3467,8 +3469,9 @@ static void gen_PUSHF(DisasContext *s, X86DecodedInsn *decode)
 {
     gen_update_cc_op(s);
     gen_helper_read_eflags(s->T0, tcg_env);
-    gen_push_v(s, s->T0);
     assume_cc_op(s, CC_OP_EFLAGS);
+    gen_restore_cc_op_on_fault(s);
+    gen_push_v(s, s->T0);
 }
 
 static MemOp gen_shift_count_1(DisasContext *s, X86DecodedInsn *decode,
@@ -4136,6 +4139,9 @@ static void gen_SCAS(DisasContext *s, X86DecodedInsn *decode)
 static void gen_SETcc(DisasContext *s, X86DecodedInsn *decode)
 {
     gen_setcc(s, decode->b & 0xf, s->T0);
+    if (decode->op[0].has_ea) {
+        gen_restore_cc_op_on_fault(s);
+    }
 
     /*
      * With APX ZU, the written value requests zero extension.  Since T0 is
diff --git a/target/i386/tcg/translate.c b/target/i386/tcg/translate.c
index 7197710..ba989f0 100644
--- a/target/i386/tcg/translate.c
+++ b/target/i386/tcg/translate.c
@@ -388,6 +388,17 @@ static void gen_update_cc_op(DisasContext *s)
     }
 }
 
+/*
+ * Computing a condition can replace CC_SRC with EFLAGS and change cc_op.
+ * If a later memory access of the same instruction faults, restore the
+ * new cc_op, not the one from the start of the instruction.  Only for
+ * instructions that cannot fault before the change.
+ */
+static void gen_restore_cc_op_on_fault(DisasContext *s)
+{
+    tcg_set_insn_start_param(s->base.insn_start, 1, s->cc_op);
+}
+
 /* In instruction encodings for byte register accesses the
  * register number usually indicates "low 8 bits of register N";
  * however there are some special cases where N 4..7 indicates
diff --git a/tests/tcg/x86_64/cfcmov-fault.c b/tests/tcg/x86_64/cfcmov-fault.c
new file mode 100644
index 0000000..cea48ac
--- /dev/null
+++ b/tests/tcg/x86_64/cfcmov-fault.c
@@ -0,0 +1,92 @@
+/*
+ * Test that CFCMOVcc keeps the flags when its memory access faults.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <cpuid.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <sys/mman.h>
+#include <ucontext.h>
+
+#define CC_P 0x004
+#define CC_ALL 0x8d5
+
+static uint32_t *page;
+static uint64_t saved_flags;
+static int faults;
+
+static void handler(int sig, siginfo_t *info, void *puc)
+{
+    ucontext_t *uc = puc;
+
+    saved_flags = uc->uc_mcontext.gregs[REG_EFL] & CC_ALL;
+    faults++;
+    assert(mprotect(page, 4096, PROT_READ | PROT_WRITE) == 0);
+}
+
+static int have_apx(void)
+{
+    uint32_t a, b, c, d;
+
+    if (!__get_cpuid(1, &a, &b, &c, &d) || !(c & bit_OSXSAVE)) {
+        return 0;
+    }
+    asm("xgetbv" : "=a"(a), "=d"(d) : "c"(0));
+    if (!(a & (1 << 19))) {
+        return 0;
+    }
+    return __get_cpuid_count(7, 1, &a, &b, &c, &d) && (d & (1 << 21));
+}
+
+int main(void)
+{
+    struct sigaction sa = {
+        .sa_sigaction = handler,
+        .sa_flags = SA_SIGINFO,
+    };
+    uint64_t flags;
+    uint32_t val;
+
+    if (!have_apx()) {
+        printf("SKIP: no APX\n");
+        return 0;
+    }
+    assert(sigaction(SIGSEGV, &sa, NULL) == 0);
+    page = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
+                MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(page != MAP_FAILED);
+
+    /* 7 + 3 > 0: cfcmovg (%rdi), %edx */
+    page[0] = 0x1234;
+    assert(mprotect(page, 4096, PROT_NONE) == 0);
+    asm volatile("mov $7, %%ecx\n\t"
+                 "add $3, %%ecx\n\t"
+                 ".byte 0x62, 0xf4, 0x7c, 0x08, 0x4f, 0x17\n\t"
+                 "pushfq\n\t"
+                 "pop %0"
+                 : "=r"(flags), "=d"(val) : "D"(page)
+                 : "ecx", "cc", "memory");
+    assert(faults == 1);
+    assert(val == 0x1234);
+    assert(saved_flags == CC_P);
+    assert((flags & CC_ALL) == CC_P);
+
+    /* 7 + 3 > 0: cfcmovg %edx, (%rdi) */
+    assert(mprotect(page, 4096, PROT_NONE) == 0);
+    asm volatile("mov $7, %%ecx\n\t"
+                 "add $3, %%ecx\n\t"
+                 ".byte 0x62, 0xf4, 0x7c, 0x0c, 0x4f, 0x17\n\t"
+                 "pushfq\n\t"
+                 "pop %0"
+                 : "=r"(flags) : "D"(page), "d"(0x5678)
+                 : "ecx", "cc", "memory");
+    assert(faults == 2);
+    assert(page[0] == 0x5678);
+    assert(saved_flags == CC_P);
+    assert((flags & CC_ALL) == CC_P);
+    return 0;
+}
diff --git a/tests/tcg/x86_64/meson.build b/tests/tcg/x86_64/meson.build
index 5de9469..f1f2b8a 100644
--- a/tests/tcg/x86_64/meson.build
+++ b/tests/tcg/x86_64/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 tests += {
   'adox.c': {'cflags': ['-O2']},
+  'cfcmov-fault.c': {'qemu_args': ['-cpu', 'max']},
   'cmpxchg.c': {},
   'cross-modifying-code.c': {
     'cflags': ['-pthread', '-Wl,--no-warn-rwx-segments']
@@ -64,6 +65,7 @@ tests += {
   'fxsave.c': {},
   'noexec.c': {},
   'segment-prefixes.c': {},
+  'setcc-fault.c': {},
   'test-1648.c': {},
   'test-2175.c': {},
   'test-2413.c': {},
diff --git a/tests/tcg/x86_64/setcc-fault.c b/tests/tcg/x86_64/setcc-fault.c
new file mode 100644
index 0000000..3762660
--- /dev/null
+++ b/tests/tcg/x86_64/setcc-fault.c
@@ -0,0 +1,96 @@
+/*
+ * Test that SETcc and PUSHF keep the flags when their store faults.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <signal.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <sys/mman.h>
+#include <ucontext.h>
+
+#define CC_C 0x001
+#define CC_P 0x004
+#define CC_A 0x010
+#define CC_Z 0x040
+#define CC_S 0x080
+#define CC_O 0x800
+#define CC_ALL (CC_C | CC_P | CC_A | CC_Z | CC_S | CC_O)
+
+static uint8_t *page;
+static uint64_t saved_flags;
+static int faults;
+
+static void handler(int sig, siginfo_t *info, void *puc)
+{
+    ucontext_t *uc = puc;
+
+    saved_flags = uc->uc_mcontext.gregs[REG_EFL] & CC_ALL;
+    faults++;
+    assert(mprotect(page, 4096, PROT_READ | PROT_WRITE) == 0);
+}
+
+static void protect(void)
+{
+    assert(mprotect(page, 4096, PROT_NONE) == 0);
+    faults = 0;
+}
+
+int main(void)
+{
+    static uint8_t stack[65536] __attribute__((aligned(16)));
+    stack_t ss = { .ss_sp = stack, .ss_size = sizeof(stack) };
+    struct sigaction sa = {
+        .sa_sigaction = handler,
+        .sa_flags = SA_SIGINFO | SA_ONSTACK,
+    };
+    uint64_t flags;
+
+    assert(sigaltstack(&ss, NULL) == 0);
+    assert(sigaction(SIGSEGV, &sa, NULL) == 0);
+    page = mmap(NULL, 4096, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(page != MAP_FAILED);
+
+    /* 7 + 3 > 0 */
+    protect();
+    asm volatile("mov $7, %%ecx\n\t"
+                 "add $3, %%ecx\n\t"
+                 "setg (%1)\n\t"
+                 "pushfq\n\t"
+                 "pop %0"
+                 : "=r"(flags) : "r"(page) : "ecx", "cc", "memory");
+    assert(faults == 1);
+    assert(page[0] == 1);
+    assert(saved_flags == CC_P);
+    assert((flags & CC_ALL) == CC_P);
+
+    /* 1 - 2 borrows */
+    protect();
+    asm volatile("mov $1, %%ecx\n\t"
+                 "sub $2, %%ecx\n\t"
+                 "setp (%1)\n\t"
+                 "pushfq\n\t"
+                 "pop %0"
+                 : "=r"(flags) : "r"(page) : "ecx", "cc", "memory");
+    assert(faults == 1);
+    assert(page[0] == 1);
+    assert(saved_flags == (CC_C | CC_P | CC_A | CC_S));
+    assert((flags & CC_ALL) == (CC_C | CC_P | CC_A | CC_S));
+
+    /* PUSHF, with the stack in the page */
+    protect();
+    asm volatile("mov %%rsp, %%rdx\n\t"
+                 "mov $5, %%ecx\n\t"
+                 "lea 64(%1), %%rsp\n\t"
+                 "neg %%ecx\n\t"
+                 "pushfq\n\t"
+                 "pop %0\n\t"
+                 "mov %%rdx, %%rsp"
+                 : "=&r"(flags) : "r"(page) : "ecx", "rdx", "cc", "memory");
+    assert(faults == 1);
+    assert(saved_flags == (CC_C | CC_A | CC_S));
+    assert((flags & CC_ALL) == (CC_C | CC_A | CC_S));
+    return 0;
+}
-- 
2.43.0


