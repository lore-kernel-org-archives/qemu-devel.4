Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFED606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VNbu9ftE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgwlS-0001Sz-4P; Thu, 24 Dec 2026 23:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgwlQ-0001Sp-3N
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:18:44 -0500
Received: from out203-205-221-247.mail.qq.com ([203.205.221.247])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgwlM-0000VS-1i
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:18:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798172310;
 bh=N7+qO9BYs6Qdc/JCNS+5gCiXhJL8KPdAPlKgODg2CFU=;
 h=From:To:Cc:Subject:Date;
 b=VNbu9ftEIw1pylB1CAQmO0JhTunwrF1Tx++TfALXBnLWxrJO0aLJfr72JJc5MIFdQ
 bOyx9Io3lgY1Vf8sIdRU9srh02Jf3PO22vcCgYvoWzwuP+l7T1nUNmorM9sDp6pcOK
 U1FestT4jrmYbp/sH44X/0UTwH3RE43V4fCQ3FSI=
Received: from Dell265.. ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 499912AE; Fri, 25 Dec 2026 12:18:25 +0800
X-QQ-mid: xmsmtpt1798172305tnf1jp4ih
Message-ID: <tencent_A9AA9AA64E47B67396A0CA791ECD576FC906@qq.com>
X-QQ-XMAILINFO: MDCzWA5q8XZfu0ee2AxWqoB5kV2F0orrUB7dT2sNWelFSu8xIav0Gc3lHB1Py5
 MbbJUXAKivhwPPxTSy9JsWBv4wmny6oWDQLV3rGu9LdUvBa4VkJxqVUvTnfyaTYARKkZK4FQ/S6Q
 48R/XWWMdSXtgCJQbEdER6F3aYGfpgyZZU08x0l9UsjeaUqfhewFCCl8HpvLYrOQjcq+dsRnFkVs
 RE1VNEaCDkjO33syLAXbF1HT6oU1H+StL6zn7FhWr5ZMwTuWNHaK77z07mnfu+gooHWrPtKExATN
 kIgAQuYeLA3/LxmGH+8YeEZb2QadkOBdKEwZai/aq3B95PpyUSGhoPjAKNMm7dQy1VNCuBzxUr5W
 2l844PC/UAk00BXQ5QqSZs8NJy4o1W7S/FphkyTowrsC6QWEHtMYPJq2Yuq2O3ajS6+CC2fq+5+e
 MQAQ6j1ORWlVjJE8pXja6WqfjAvkCxa85Eb3PgUud9McqcGg+dJky/qwHj4PAcHsCc93iT9lX6SU
 W8ZYfSLkuwps6RBSzDJa+KmxDH9Vh7qoQF1oMOWvZrj+78TnjDtSrxAIasqbjFJx3gDvPP3igTSZ
 gzJPZM73zUtvLKsXwuQxojeh2b/hLEZSS6ETWgV1Dy+LTa+n4pZUd72XDyDW8ypr6RvOGnaqvll1
 2QIghOFpKN4OOvTUHMH54hqHHz8jeo7t7RCI9ms4d9h/PcKfSyCrkbzq/zMR3jx0Ep7Uas8VEdYQ
 rTBXuiXZz2/Vik2xPn87gCzlVJ7r/CQ7qwNjuD+Mu/bSACE+14LN/yRaHN+CXhDIHRagHbhz+klB
 cnErC08rUgC7pklOneYsjxTrBhuyPnfymuX22qgZP1rJN782Ks2YMyXd7KRYRnxpeUkaja5wH50Q
 vIBurcD39+HAWxDTcNdNbF1BS4uFw8YtQ4IcB+MgazF/0ym3d1gS0s861bq0NGzzY9tciIa5XhgE
 UfC2vkdO+eMx1xG5qgB2Loz8NvO2bJ8waDZOwUJDwUaB4RxC8k0moJpZMoVYB8A04oYTyZ00p7PC
 lQMS2E7+J455Bq81WGHyIhc5tpu2r4aYF0PHycGopJlXGSiKXDay82o3iCZH3Ybm0yKeLxOGta+G
 2pOCpTHQ8q41vaH70=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-USESPAMBG: true
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: maobibo@loongson.cn, 17746591750@163.com, laurent@vivier.eu, deller@gmx.de
Subject: [PATCH] linux-user/loongarch64: Deliver SIGSEGV for failed bounds
 checks
Date: Thu, 24 Dec 2026 23:18:24 -0500
X-OQ-MSGID: <20261225041824.852782-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.247;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-247.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

When a LoongArch64 program fails a bounds check, for example with
asrtle.d, qemu-loongarch64 delivers SIGSYS. Current Linux delivers SIGSEGV
with si_code SEGV_BNDERR.

QEMU's cpu_loop() still uses the mapping that Linux had before commit
c23e7f01cf62 ("LoongArch: Relay BCE exceptions to userland as SIGSEGV with
si_code=SEGV_BNDERR"). It also reports the PC as the fault address, while
Linux reports the value that failed the check.

Send SIGSEGV with SEGV_BNDERR and use CSR_BADV, which already holds the
checked value, as the fault address. The si_lower and si_upper fields are
still not filled in.

I added a regression test that covers asrtle.d, asrtgt.d, ldgt.d and
ldle.d. It fails on unpatched QEMU and passes with the fix.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5255
AI-used-for: code (partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 linux-user/loongarch64/cpu_loop.c |    2 +-
 tests/tcg/loongarch64/meson.build |    1 +
 tests/tcg/loongarch64/test_bce.c  |   45 +++++++++++++++++++++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/loongarch64/test_bce.c

diff --git a/linux-user/loongarch64/cpu_loop.c b/linux-user/loongarch64/cpu_loop.c
index 27d6eef..a2befb9 100644
--- a/linux-user/loongarch64/cpu_loop.c
+++ b/linux-user/loongarch64/cpu_loop.c
@@ -95,7 +95,7 @@ void cpu_loop(CPULoongArchState *env)
             }
             break;
         case EXCCODE_BCE:
-            force_sig_fault(TARGET_SIGSYS, TARGET_SI_KERNEL, env->pc);
+            force_sig_fault(TARGET_SIGSEGV, TARGET_SEGV_BNDERR, sys->CSR_BADV);
             break;
 
         /*
diff --git a/tests/tcg/loongarch64/meson.build b/tests/tcg/loongarch64/meson.build
index 152bb1d..9095cdf 100644
--- a/tests/tcg/loongarch64/meson.build
+++ b/tests/tcg/loongarch64/meson.build
@@ -12,6 +12,7 @@ foreach t: tcg_tests['multiarch-linux-user']['tests']
 endforeach
 
 tests += {
+  'test_bce.c': {},
   'test_bit.c': {},
   'test_fclass.c': {},
   'test_fcsr.c': {},
diff --git a/tests/tcg/loongarch64/test_bce.c b/tests/tcg/loongarch64/test_bce.c
new file mode 100644
index 0000000..ce615fd
--- /dev/null
+++ b/tests/tcg/loongarch64/test_bce.c
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* Check the siginfo delivered for LoongArch bounds check exceptions. */
+#include <setjmp.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdlib.h>
+
+static sigjmp_buf resume;
+
+static void handler(int sig, siginfo_t *info, void *context)
+{
+    if (sig != SIGSEGV || info->si_code != SEGV_BNDERR ||
+        (uintptr_t)info->si_addr != 2) {
+        _Exit(1);
+    }
+    siglongjmp(resume, 1);
+}
+
+int main(void)
+{
+    struct sigaction sa = { .sa_sigaction = handler, .sa_flags = SA_SIGINFO };
+
+    sigemptyset(&sa.sa_mask);
+    if (sigaction(SIGSEGV, &sa, NULL) || sigaction(SIGSYS, &sa, NULL)) {
+        return 1;
+    }
+
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("asrtle.d %0, %1" : : "r"(2L), "r"(1L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("asrtgt.d %0, %1" : : "r"(2L), "r"(3L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("ldgt.d $zero, %0, %1" : : "r"(2L), "r"(3L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("ldle.d $zero, %0, %1" : : "r"(2L), "r"(1L));
+        return 1;
+    }
+    return 0;
+}
-- 
2.43.0


