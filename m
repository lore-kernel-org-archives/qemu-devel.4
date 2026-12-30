Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171B8606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=wAoWklJ4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj1KM-0000kx-2r; Wed, 30 Dec 2026 16:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj1KJ-0000kl-NN
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 16:35:19 -0500
Received: from out203-205-221-245.mail.qq.com ([203.205.221.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj1KE-0003yM-VD
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 16:35:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798666503;
 bh=tEV1wypHBRg/qh0VmJadrzsWaGRjIzLHYXUT0Buk6g4=;
 h=From:To:Cc:Subject:Date;
 b=wAoWklJ4CH/LtwGHWPjHY7XOtCOkRBzBUIY3XfvsqbbcHB2004r/AWJa4AhwEHfPh
 2ZSLowf+OTJMD2G4OT7pTaa+6Cx/CGAEXF/wwf/kXwY8YRxj8kqodQ2FvV/wM4eXla
 0PuXXTR16BRRv+YTatM1voGOQwoHB85mLlqrr4qs=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 8BB870F7; Thu, 31 Dec 2026 05:34:59 +0800
X-QQ-mid: xmsmtpt1798666499t1x22h5r8
Message-ID: <tencent_E7DE8BD510CDAF8E20673FC1A9F36D1A9C07@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5v5vPjIMNQzOghv0HHFFHoeq1bHs7LgPggD7rdODzFcMaFPePNP
 Vbmwa4i30HNxuQzsE/9zJyV4XZz99L9AanIA5kLHnVByfp83IwpC4q4fE3L7Jvjgt8NQ/OUSNB1T
 zHTpxntZsSOXOCqCY54x5m2cvojeC9v7TZJ0El+nynJmbsYsTYR9w7lDPa3ZMFkq8+TPG3BhER6Y
 jvgJSUr205oNTQy8xaRDJSfDOlVKCXVnHGmTCxAAu4g+JVhdSeowgrG3CfCoXANQ20z3UpPIUPdj
 8GngDFmf1/tMPpGu/PzeZH+208ow3d/eLfoQszo2MXUqXR4fU8IffaO7vIFBHVViHVSdIcMBu+q2
 orrf8d4DatoU/SMRDPB0nOItx3zlp0TBbk+SqCPj7Ljq/p4nElEC7libCNZjPpYG8yeUD+ls8tjD
 mS+opJWTOQ4LQb36z+z9T0uH9pUiC+cpdHGHjl7fBjAfHkSYNERKILSZ1E4Hmgp3z4J3P2p98tV7
 i9V4ovKqRmtNMadwRDq5FAUQGaLDUZkBXMdHDcRh3W5ZiQGOqiancst+5eeRdk+BoiMgWJjfYrWC
 Yz1KhiJpGi1S1sc7MlOdaFoqMmRJYh2XNef+/jXzPjhj5MAcYj4ETaLHWhGu2Lp4dDcd5PAfr6aq
 2FNJgeCMMhW6ajAAPk/De+JkJfr2p2vI09rBzzWkJpwV8kVWKHhYyNx6U3EFFDa2UGzrdVulo2jI
 3AzYNMkehfTca7cK/BRT6q6ePmqL40iO/iBvPGfV8EgQstU97pdWKU3jZVo/J+SjW08GeZL70UAi
 /FHdx0PHULm6ljFDWnIcHGK51EHxfzIgPCTZEqOfBfXiWDZrvCmTxomVjJJ7B6GtTn5VFIX7gyJ9
 Dkql1uFMX8dLyp0b/bLRQ9NarixZd17pLYJ5JVFNkN1QRbeMoiTa5uievNeCq7hNlqi3Nzg9cwdx
 iFTKdHTTbvlREzHEePHWNokac8k5+IS6ifo/W3dW+oH6oDaTTJWC2vTHP39JJjYFY3DPiQ4lbZKx
 prSxaZ/hVMzl+sxz8ax6AvkE9NR9tabbR5B6CuU2JgqBUXr+NfLmP+fpLeXytswinry6ImZw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org,
	pbonzini@redhat.com
Subject: [PATCH] accel/tcg: Always call cpu_exec_exit() in
 cpu_exec_step_atomic()
Date: Wed, 30 Dec 2026 16:34:58 -0500
X-OQ-MSGID: <20261230213458.3714870-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.245;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-245.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a program has more than one thread and a misaligned atomic
instruction causes a page fault, QEMU loses the arithmetic flags. After a
signal handler repairs the page and the instruction runs again, the
program continues with the wrong flags. On a real x86 processor, the
flags are preserved.

The reason is that cpu_exec_step_atomic() skips cpu_exec_exit(), which
writes the flags back, when the instruction faults. Call it in both
cases, and add a test. Move cpu_exec_enter() to the start of the
function, so that the two calls are always paired.

AI-used-for: code(partial), test
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 accel/tcg/cpu-exec.c                  |    6 +++--
 tests/tcg/x86_64/atomic-fault-flags.c |   44 +++++++++++++++++++++++++++++++++
 tests/tcg/x86_64/meson.build          |    1 +
 3 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index cba4e63..82dc093 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -554,6 +554,8 @@ void cpu_exec_step_atomic(CPUState *cpu)
     TranslationBlock *tb;
     int tb_exit;
 
+    cpu_exec_enter(cpu);
+
     if (sigsetjmp(cpu->jmp_env, 0) == 0) {
         start_exclusive();
         g_assert(cpu == current_cpu);
@@ -583,15 +585,15 @@ void cpu_exec_step_atomic(CPUState *cpu)
             mmap_unlock();
         }
 
-        cpu_exec_enter(cpu);
         /* execute the generated code */
         trace_exec_tb(tb, s.pc);
         cpu_tb_exec(cpu, tb, &tb_exit);
-        cpu_exec_exit(cpu);
     } else {
         cpu_exec_longjmp_cleanup(cpu);
     }
 
+    cpu_exec_exit(cpu);
+
     /*
      * As we start the exclusive region before codegen we must still
      * be in the region if we longjump out of either the codegen or
diff --git a/tests/tcg/x86_64/atomic-fault-flags.c b/tests/tcg/x86_64/atomic-fault-flags.c
new file mode 100644
index 0000000..dc7f78c
--- /dev/null
+++ b/tests/tcg/x86_64/atomic-fault-flags.c
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Test that a misaligned atomic instruction keeps the flags when it faults.
+ * The second thread makes QEMU use cpu_exec_step_atomic().
+ */
+#include <assert.h>
+#include <pthread.h>
+#include <signal.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#define FLAGS 0xd700    /* SF, ZF, AF, PF and CF in AH */
+
+static char *page;
+
+static void handler(int sig)
+{
+    mprotect(page, 4096, PROT_READ | PROT_WRITE);
+}
+
+static void *idle(void *arg)
+{
+    pause();
+    return NULL;
+}
+
+int main(void)
+{
+    struct sigaction sa = { .sa_handler = handler };
+    pthread_t thread;
+    int flags = FLAGS;
+    long value = 1;
+
+    page = mmap(NULL, 4096, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(page != MAP_FAILED);
+    assert(sigaction(SIGSEGV, &sa, NULL) == 0);
+    assert(pthread_create(&thread, NULL, idle, NULL) == 0);
+
+    asm volatile("sahf\n\txchg %1, (%2)\n\tlahf"
+                 : "+a"(flags), "+r"(value) : "r"(page + 3) : "memory", "cc");
+
+    assert(flags == FLAGS);
+    return 0;
+}
diff --git a/tests/tcg/x86_64/meson.build b/tests/tcg/x86_64/meson.build
index 5de9469..b990b7c 100644
--- a/tests/tcg/x86_64/meson.build
+++ b/tests/tcg/x86_64/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 tests += {
   'adox.c': {'cflags': ['-O2']},
+  'atomic-fault-flags.c': {'cflags': ['-pthread']},
   'cmpxchg.c': {},
   'cross-modifying-code.c': {
     'cflags': ['-pthread', '-Wl,--no-warn-rwx-segments']


