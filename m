Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7528C606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=R4E3L2lw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiaXd-0008Pf-Uy; Tue, 29 Dec 2026 11:59:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xiaXa-0008PL-1p
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 11:59:14 -0500
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xiaXV-0001NK-Dn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 11:59:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798563539;
 bh=fHWtrf5yQmODwfeyMIBx9Gkvmk3ILdolGP8c6wzzGEg=;
 h=From:To:Cc:Subject:Date;
 b=R4E3L2lwEVbrMURZJ9czG+Tb7e/a428mTOOi3+T9sX8VZECvCdkFi0iXM/ypm6VWH
 p8y1OnafgSrGDhLUjMu1SB1GJE7UCML2frb7yonVDESnsHgcscib5gQoJd7ofBVOic
 9JDSSQGJFvgh3aPkOZ+ZB3Mzdn1llE/MCOWksKHs=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id EB624EFF; Wed, 30 Dec 2026 00:58:54 +0800
X-QQ-mid: xmsmtpt1798563534tihqhe0n0
Message-ID: <tencent_A2C2B9040D4EAFE8EA95A67247963380E006@qq.com>
X-QQ-XMAILINFO: Nr8YfRCXK4tZoBwAE4aJ6p7/3dw3Vpw+7DgJW2zKEwMqoV1m5wcDkcHjDM7g1f
 q4EUPQn1wZqcghiR6mW8RVAqlbIg0o6Pkl9C4BqXukpxF3B9mK6F6xhBMiL+DD/GGmgDcz6/t/8F
 b0HUDT0fvKyzb7JZAyTvIr929dACMsbpsGih9+grNstQewRAhaX3e9e6rhqwQo6xlufWCxj5qa2V
 EH4MH+7/8xc/KvEmZkusILSgTY7C0O7nWLTlrBQXrG+C/z6jNVT9ZK0tlD+yDfEOwe/piED+VlaZ
 Xu1U5eCfq3TLssypPzTcBbUEXnhaoXa4auwmSjzRUtUwIDpp9pdaIqGVZUKn9m6y4YG4al3fHuV9
 WQT1fSgdLVwIL8uVUEaKOZnyQxofh/D8OkO/Bf0AQ+Eu7r4yZoZOMcVReuhOAFfZMJDC46W134Jj
 iR4JBO55qHPCDN2q5nIlQEIqFGJ4hUHBHC7vxdJ/ZGaMYIv+Ow4q4STRZtPFwopp5dwRtbxo31SD
 9Ynjm5dhScHESOU3nhYn/UwrxNNhlrdnOaVx6d55uOWzrBeIWBh/0iDsRwjdMOsXLVQUDMRh9m9B
 Eu9e0O34IC0F68oWfn6shDmqjuYXqvkVhIPn361PCAPuVm4PBaI0VqFKojiyi07JI3m21k81dOl8
 RLdBd78Qjui2RdzMgAxcny3Cw1+YX8SnR4OG/seqOmhqDKqxvb05aifDkXggSsj1aXaJS5AX25LC
 mjkf9UGG0r/S0SMPTN56qb/mBpDJXZuNRhqDEpEn8T6q6eCirGplH9ZcOtW6BmO5Z5yU8Ith0aC9
 vIGeH+K6EoyfqAB5JIjYgBaEaj00ChjJCdDBn7HGRC9NfobM31myrpCRlO0E5MwfxRLxXeSPO1/D
 tiSokq51vuBX3UqYV4pTcrp6PUvY2jL2qsZHan8fgypyec0KJ9gLtah3/CW7nNsOmOiyjX1NSjNE
 74T6KvLQjPauDA6+fWgzMBMvwpRCw8YTW9JxuUScUbFL1Rw9nalbonmo5QMjrV/k8+iMXoAKak5e
 vrNNzAem4CZ+Bc0WqNnG8aOUWZS8Rz/n62q3eKeTegAPDrxAzTBgr+xN5M1ax55N9ljFSzsw==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: maobibo@loongson.cn, 17746591750@163.com, laurent@vivier.eu, deller@gmx.de
Subject: [PATCH v2] linux-user/loongarch64: Deliver SIGSEGV for failed bounds
 checks
Date: Tue, 29 Dec 2026 11:58:53 -0500
X-OQ-MSGID: <20261229165853.3884361-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.252;
 envelope-from=quintin.kong@foxmail.com; helo=out162-62-57-252.mail.qq.com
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

Send SIGSEGV with SEGV_BNDERR and use exception.badv, which already holds
the checked value, as the fault address. The si_lower and si_upper fields are
still not filled in.

I added a regression test that covers asrtle.d, asrtgt.d, ldgt.d and
ldle.d. It fails on unpatched QEMU and passes with the fix.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5255
AI-used-for: code (partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
Changes in v2:
- In v1, the test used a misaligned address, which gives SIGBUS on real
  hardware. It passed on QEMU because of another issue, a missing
  alignment check. The test now uses an aligned address, so that it
  reaches the bounds check.
- Use exception.badv, because CSR_BADV is no longer set in user mode
  with the series below.

Based-on: <20261228091028.2732953-1-maobibo@loongson.cn>

 linux-user/loongarch64/cpu_loop.c |  3 ++-
 tests/tcg/loongarch64/meson.build |  1 +
 tests/tcg/loongarch64/test_bce.c  | 45 +++++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/linux-user/loongarch64/cpu_loop.c b/linux-user/loongarch64/cpu_loop.c
--- a/linux-user/loongarch64/cpu_loop.c
+++ b/linux-user/loongarch64/cpu_loop.c
@@ -95,7 +95,8 @@ void cpu_loop(CPULoongArchState *env)
             }
             break;
         case EXCCODE_BCE:
-            force_sig_fault(TARGET_SIGSYS, TARGET_SI_KERNEL, env->pc);
+            force_sig_fault(TARGET_SIGSEGV, TARGET_SEGV_BNDERR,
+                            env->exception.badv);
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
index 0000000..994b9d2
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
+        (uintptr_t)info->si_addr != 8) {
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
+        asm volatile("asrtle.d %0, %1" : : "r"(8L), "r"(0L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("asrtgt.d %0, %1" : : "r"(8L), "r"(16L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("ldgt.d $zero, %0, %1" : : "r"(8L), "r"(16L));
+        return 1;
+    }
+    if (sigsetjmp(resume, 1) == 0) {
+        asm volatile("ldle.d $zero, %0, %1" : : "r"(8L), "r"(0L));
+        return 1;
+    }
+    return 0;
+}
-- 
2.43.0


