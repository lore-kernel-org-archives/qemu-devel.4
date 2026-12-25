Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9471606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 01:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ZXDKjsFQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgtvY-0002Hm-Sw; Thu, 24 Dec 2026 20:17:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgtvQ-0002HD-Js
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 20:16:53 -0500
Received: from out203-205-221-231.mail.qq.com ([203.205.221.231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgtvL-0002Z7-Ua
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 20:16:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798161395;
 bh=5hGmU153rw9yM0VUFRVUqBhpouHDTB8Lzm7AgRBVwds=;
 h=From:To:Cc:Subject:Date;
 b=ZXDKjsFQzPVcYpSay6+jYs56WW3lOuNux75ions17NobZk9ZsC9xo1OVIlTa4OmzL
 x34+wOoSa8QOWxWoKAk4DOKR4FOTZZei7ZZ5ztP6aNBQEjBkEdCpOiKIBp/M/nuOc+
 82w52fqR9e/j6z5LI3mmVnXIjEJz86wnoZ0lxMpg=
Received: from Dell265.. ([198.137.20.39])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 34C31C0E; Fri, 25 Dec 2026 09:13:12 +0800
X-QQ-mid: xmsmtpt1798161192t4g7rsqm3
Message-ID: <tencent_C4C7D0D0F73AAD166A6675F03BF7095E9F0A@qq.com>
X-QQ-XMAILINFO: NoHgiOGPyXcZ5JJQeEtQ0/9vmp51uS7p+BdcIcYdXWJvEgoDAIrTGGo4QHT3kZ
 HyM6oqdgO0uIotDTY93Th0ZfFpMvz6rsoy/m/vvclgUOPJT5Gwznt/Awlm1Q7LL1Ff/6u34/EHRX
 suqh0GKGnS8LJonwig05qtj9+1bKnYZSHYXeXhQlfe8VsImnuBet8G8EQ/nlP3xKVbljdqUC57Zl
 Q283paAYjCmc9VFyV0L2nOTou+yT1ssx8/dNadUJNPxLHBOr0EI/Ar2DR5UIym0Ov36JqHihluDh
 tfF336Qq89MrJznM/MauzAaP+LYOaneIoShmX8pKgvAhM4+Ebl9HS8gGDhnlau4yx96whmiaxDO/
 fYKBDMhmKEvqtC86OqLoGxdvTqz0kmSGYrkB3tptELtgv5GdKiUW45KrqPXuFTjwI5Pnt7Va6lq1
 S9anZv/qTEL6IofMxAmkMcAZ+vwcEOeP6QacngbeBbRWJQVXrOOGkMs41nmK02K/r4sTmRBwCyGv
 uJTjiBFdOtxMo8XsTT2B81KqcSxTzP5wpv4Ydnr71YCtq8pQiMNud4ic0bPHigSCsFBdF5jiuq7a
 pfdDQm1QrQp2nAOvI2VIlMWmjuBDgJx+PG4V/z1dkmFEd8MNv+MfKdwsqJ95jV6ecInWAaWBI+9y
 cNIH2pY6edu8tIvF1bggSy5JOlBtDg5BSQEelP3tnSoc+GJR+ngdxiifnKUAzXtHyaboc0HbxnUZ
 oboRis2YSH3flZ9Rfe6NvqSuHpxiFvw4f52aT/zy/7HZABDc5iH+TTGfflt44ZsIfqbSE/ollu1B
 WDqyV2q/xgDmKuCDK6MDGalAGlQLoOO5c6TvVBQlPM9zKK53YyZZwOU7eGH9ZjUb5JumZgzRugfD
 gPCkSstDbP5NIqw9pRFjPTAWWiqa/afZn93h1dXZkTm6M8R40J0atAdexvFIuih0tkowHcY86WPH
 NGrA4Kt8IezUi9qfITCD21/XWtL2l7NKs6ddBD5pESImiMnBfBJx7gStMFk9ZcdeJerx+JABPk4X
 54iaYhK7yq8gsw7AzRakw2RaHs50DIAANPgmUVVCoRiks65f8KSkXarBCU8mib6okJsSECklVyW/
 qnXILYRJwd3YyepZSOmdnK1yBdKTHduhJMddDeZSZTXl9ESgAMCddtuN1zZmC4WK+OPVvO
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org,
	balaton@eik.bme.hu
Subject: [PATCH v2] linux-user/ppc: Report SEGV_ACCERR for permission faults
Date: Thu, 24 Dec 2026 20:13:11 -0500
X-OQ-MSGID: <20261225011311.2986438-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.231;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-231.mail.qq.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under qemu-ppc64le, a write to a read-only page reports SEGV_MAPERR
instead of SEGV_ACCERR. The issue is specific to linux-user. The same
test passes in system emulation with a PPC64LE Linux guest on POWER9,
using both radix and hash MMUs.

Use the maperr argument in ppc_cpu_record_sigsegv() to record DSISR_NOPTE
or DSISR_PROTFAULT, and check the protection bit in cpu_loop(). Permission
faults then report SEGV_ACCERR and unmapped accesses still report
SEGV_MAPERR. This resolves the FIXME in cpu_loop.c, so we can remove it.

I added a regression test that writes to writable, read-only, PROT_NONE, and
unmapped memory. It fails on unpatched QEMU and passes with the fix on
PPC64LE and 32-bit PowerPC.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5127
AI-used-for: code (partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
v2: clarify that only linux-user is affected; no code change
v1: https://lore.kernel.org/qemu-devel/tencent_892A8E2649C7B3F39D60CE390D8D63EFD106@qq.com/

 linux-user/ppc/cpu_loop.c     |    6 +++--
 target/ppc/user_only_helper.c |    7 +++---
 tests/tcg/ppc64/meson.build   |    1 +
 tests/tcg/ppc64/segv-code.c   |   47 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 54 insertions(+), 7 deletions(-)
 create mode 100644 tests/tcg/ppc64/segv-code.c

diff --git a/linux-user/ppc/cpu_loop.c b/linux-user/ppc/cpu_loop.c
index 7c53e25a..ca7fa04d 100644
--- a/linux-user/ppc/cpu_loop.c
+++ b/linux-user/ppc/cpu_loop.c
@@ -94,9 +94,9 @@ void cpu_loop(CPUPPCState *env)
             break;
         case POWERPC_EXCP_DSI:      /* Data storage exception                */
         case POWERPC_EXCP_ISI:      /* Instruction storage exception         */
-            /* FIXME: handle maperr in ppc_cpu_record_sigsegv. */
-            force_sig_fault(TARGET_SIGSEGV, TARGET_SEGV_MAPERR,
-                            env->spr[SPR_DAR]);
+            si_code = (env->error_code & DSISR_PROTFAULT)
+                      ? TARGET_SEGV_ACCERR : TARGET_SEGV_MAPERR;
+            force_sig_fault(TARGET_SIGSEGV, si_code, env->spr[SPR_DAR]);
             break;
         case POWERPC_EXCP_EXTERNAL: /* External input                        */
             cpu_abort(cs, "External interrupt while in user mode. "
diff --git a/target/ppc/user_only_helper.c b/target/ppc/user_only_helper.c
index cc6d7ee8..f0698529 100644
--- a/target/ppc/user_only_helper.c
+++ b/target/ppc/user_only_helper.c
@@ -28,7 +28,8 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr address,
                             bool maperr, uintptr_t retaddr)
 {
     CPUPPCState *env = cpu_env(cs);
-    int exception, error_code;
+    int exception;
+    int error_code = maperr ? DSISR_NOPTE : DSISR_PROTFAULT;
 
     /*
      * Both DSISR and the "trap number" (exception vector offset,
@@ -39,12 +40,10 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr address,
      */
     if (access_type == MMU_INST_FETCH) {
         exception = POWERPC_EXCP_ISI;
-        error_code = 0x40000000;
     } else {
         exception = POWERPC_EXCP_DSI;
-        error_code = 0x40000000;
         if (access_type == MMU_DATA_STORE) {
-            error_code |= 0x02000000;
+            error_code |= DSISR_ISSTORE;
         }
         env->spr[SPR_DAR] = address;
         env->spr[SPR_DSISR] = error_code;
diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
index fb0bb7fa..71bf88ed 100644
--- a/tests/tcg/ppc64/meson.build
+++ b/tests/tcg/ppc64/meson.build
@@ -24,6 +24,7 @@ tests += {
   '../ppc64/mffsce.c': {},
   '../ppc64/mtfsf.c': {},
   '../ppc64/non_signalling_xscv.c': {'cc_feat': 'power8'},
+  '../ppc64/segv-code.c': {},
   '../ppc64/signal_save_restore_xer.c': {},
   '../ppc64/test-aes.c': {},
   '../ppc64/vector.c': {'cc_feat': 'power10', 'qemu_args': ['-cpu', 'POWER10']},
diff --git a/tests/tcg/ppc64/segv-code.c b/tests/tcg/ppc64/segv-code.c
new file mode 100644
index 00000000..20327e78
--- /dev/null
+++ b/tests/tcg/ppc64/segv-code.c
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* Check the SIGSEGV reason for writes to protected and unmapped pages. */
+#include <assert.h>
+#include <setjmp.h>
+#include <signal.h>
+#include <sys/mman.h>
+
+static sigjmp_buf resume;
+static volatile sig_atomic_t code;
+
+static void handle_segv(int sig, siginfo_t *info, void *context)
+{
+    code = info->si_code;
+    siglongjmp(resume, 1);
+}
+
+/* The byte store must execute even though its value is never read. */
+static void check_store(volatile char *addr, int expected)
+{
+    code = 0;
+    if (sigsetjmp(resume, 1) == 0) {
+        *addr = 1;
+    }
+    assert(code == expected);
+}
+
+int main(void)
+{
+    struct sigaction sa = {
+        .sa_sigaction = handle_segv,
+        .sa_flags = SA_SIGINFO,
+    };
+    char *page = mmap(NULL, 1, PROT_READ | PROT_WRITE,
+                      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+
+    assert(page != MAP_FAILED);
+    sigemptyset(&sa.sa_mask);
+    assert(sigaction(SIGSEGV, &sa, NULL) == 0);
+    check_store(page, 0);
+    assert(mprotect(page, 1, PROT_READ) == 0);
+    check_store(page, SEGV_ACCERR);
+    assert(mprotect(page, 1, PROT_NONE) == 0);
+    check_store(page, SEGV_ACCERR);
+    assert(munmap(page, 1) == 0);
+    check_store(page, SEGV_MAPERR);
+    return 0;
+}
-- 
2.43.0


