Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8671A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 23:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=odbRZ8Yw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj2jz-0005JR-J3; Wed, 30 Dec 2026 18:05:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj2jq-0005Ip-2u; Wed, 30 Dec 2026 18:05:48 -0500
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xj2jl-0005HQ-Lc; Wed, 30 Dec 2026 18:05:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798671930;
 bh=8NnYwo4qKr1DXMlf8BulG5M1iBNdpOaGBLIC4BxOGhE=;
 h=From:To:Cc:Subject:Date;
 b=odbRZ8YwSCKr+o/cY01Zv7ORiq3ymVpWXC1QSR1haL+hdqnHmNs0xKB159Gq1nggs
 ktvUgoAHWKnTS8czCVvltc8IFXTte6xK2KmQGpmRIIUgFMDI4tx7XhaTaVMjOsV3+8
 EjCFweXfnmmdcF352EyqtggisrkQPLKXTZmfhi1w=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id 15991490; Thu, 31 Dec 2026 07:05:25 +0800
X-QQ-mid: xmsmtpt1798671925tx449wy7z
Message-ID: <tencent_F1FFB91ECD706FD36A94266747ADB385E006@qq.com>
X-QQ-XMAILINFO: McwOTXfJnVVLPPKyxKlxRBjC8uMykBNFhDCbiYX1MGnPE4zptk9WlB36XpSBEZ
 znaSC6/UZ/HkZD/R5VTb9z4nTEbhghdtRsRjMfhEDEVlbkj/3ceOVsm3Hg3dTo7fBn1ivo6ad87g
 tusABV06Fw7fkd3gEgnTuwA/ByqrDdRLbpSKEz1DicGkwFO4EHwhhFh0DQKcZtEos9WV8+Z0mXoB
 FWacMrjmwxE92sVOD4GqEUh/aFrnuaJYCQ+gXnCPz+GzhAu/X8VyEuc7JOQsWCxP4YiHAtZ9VGX2
 oE4x4qnMZiBlQDSLQVkqbUuP35aO2sTpHGnkaDPSj4txTUC0de0Ih3aiUXpPG79Qo3FXMBzpiEdr
 0Re+PRT4tKBgy7+YQC/Ylqr3gzpr3Wud8rN4/SU6VvHxSqVa0ovWa+qb3UiXiwK6Amsz/51/muiy
 AH5Z5QaYJ4LyICk91DGQMgsQCYEjMtQr1glZEiX0OtkFf4yyKQaT3k0R+HHYw04HJgnQRDB22ZG0
 icQJH3FgPQw7dxEcHzH/WC4mG2nLj0yB3E9xzs4zUOcAKrEsAUoVCAryWBAvzCAGDSXaS8iBxcm9
 i0pNzlCIksQdxR9jkW31CXTMkdsKipn1UG0drkXuRLp8RQq+DnDC3bU2POUUSDJ7KEB/HZSQPLmR
 9ch50Mcl3s2gfapDVJ/aZ+FhowFKXjlPGl2LwJVDoB0weB6zYynYYyZBTgTZNF4tWo2lLE0EBxQf
 vzJ3CKFJ5kz+i0aaEF1SIFfwSpmgjlIuAO8/XXEIkSj6rMdsLI6zUDofeEeTgxFAUMqmooPjP6EL
 3pnnQE17ApyNVAytDYeeoXPiW2KcYCjCiunJ+z0yELa82j67BuhEZh2/AcfJo8TT/XPGR3KeTzTo
 bINGmOSSzET7b+mSCkoWngbGpfGNaCZu9hjujwUFv5BFnUOQ4XcJAYUE0AWAW+/OSq/eJRZah4X7
 nA6+Rws/MSqwI0gBzoH1Zko1dIIRW4RNs8MsR1fQ//65F7jtShZRhW60OViJFyls5Y94a+lK6SWG
 rAgE9Ylv7XuEMqJsjWhOywXwywSxmngXCijcgJF4uVYY/XdjX0RDp8HAnLsY6XdgyTORs6iEnsos
 ocWhIORwl3E/+jFTdzkjmoFRz9VgQxHBMZRRCVUPmb2pw48tbgd0He1l2rAjL5zTGFnuqF
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-ppc@nongnu.org
Cc: npiggin@gmail.com,
	rathc@linux.ibm.com
Subject: [PATCH] target/ppc: Check CPU features for xxspltw and xxspltib
Date: Wed, 30 Dec 2026 18:05:24 -0500
X-OQ-MSGID: <20261230230524.3856466-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.49;
 envelope-from=quintin.kong@foxmail.com; helo=out162-62-57-49.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

The instructions xxspltw and xxspltib abort QEMU on CPUs without VSX.
Such a CPU does not know these instructions, so Linux should report
SIGILL to the program. Instead, QEMU itself crashes.

In November 2021, both instructions were moved to QEMU's new decoder. The
old code checked that the CPU has them, but this check got lost in the
move. Put the checks back, and add a test.

This also makes xxspltib illegal on POWER7 and POWER8, because it was
added in POWER9.

Fixes: 30dfca8d8f83 ("target/ppc: moved XXSPLTW to using decodetree")
Fixes: 6166fced10f6 ("target/ppc: moved XXSPLTIB to using decodetree")
AI-used-for: code(partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 target/ppc/translate/vsx-impl.c.inc |  3 +++
 tests/tcg/ppc64/meson.build         |  8 +++++++-
 tests/tcg/ppc64/vsx-splat-illegal.c | 40 +++++++++++++++++++++++++++++++++++++
 3 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/target/ppc/translate/vsx-impl.c.inc b/target/ppc/translate/vsx-impl.c.inc
index 95003be..67154e7 100644
--- a/target/ppc/translate/vsx-impl.c.inc
+++ b/target/ppc/translate/vsx-impl.c.inc
@@ -1637,6 +1637,7 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
 {
     int tofs, bofs;
 
+    REQUIRE_INSNS_FLAGS2(ctx, VSX);
     REQUIRE_VSX(ctx);
 
     tofs = vsr_full_offset(a->xt);
@@ -1654,6 +1655,8 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
 
 static bool trans_XXSPLTIB(DisasContext *ctx, arg_X_imm8 *a)
 {
+    REQUIRE_INSNS_FLAGS2(ctx, ISA300);
+
     if (a->xt < 32) {
         REQUIRE_VSX(ctx);
     } else {
diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
index fb0bb7f..e004ebb 100644
--- a/tests/tcg/ppc64/meson.build
+++ b/tests/tcg/ppc64/meson.build
@@ -52,7 +52,13 @@ if 'qemu-ppc64' in emulators
       'folder': 'ppc64',
       'gdb_arch': 'ppc64',
       'qemu': emulators['qemu-ppc64'],
-      'tests': tests,
+      # Little-endian CPUs always have VSX, so this test is big-endian only.
+      'tests': tests + [{
+        'vsx-splat-illegal.c': {
+          'cflags': ['-nostdlib', '-mcpu=970'],
+          'qemu_args': ['-cpu', '970'],
+        },
+      }],
     }
   }
 endif
diff --git a/tests/tcg/ppc64/vsx-splat-illegal.c b/tests/tcg/ppc64/vsx-splat-illegal.c
new file mode 100644
index 0000000..bd2cb26
--- /dev/null
+++ b/tests/tcg/ppc64/vsx-splat-illegal.c
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Test that xxspltw and xxspltib raise SIGILL on a CPU without VSX.
+ * Do not use libc, because it may need a newer CPU.
+ */
+#include <asm/unistd.h>
+#include <linux/signal.h>
+
+static void syscall4(long nr, long a, long b, long c, long d)
+{
+    register long r0 asm("r0") = nr;
+    register long r3 asm("r3") = a;
+    register long r4 asm("r4") = b;
+    register long r5 asm("r5") = c;
+    register long r6 asm("r6") = d;
+
+    asm volatile("sc" : "+r"(r0), "+r"(r3), "+r"(r4), "+r"(r5), "+r"(r6)
+                 : : "r7", "r8", "r9", "r10", "r11", "r12", "cr0", "ctr",
+                 "memory");
+}
+
+static void handler(int sig)
+{
+    static int count;
+
+    if (++count == 2) {
+        syscall4(__NR_exit, 0, 0, 0, 0);
+    }
+    asm volatile(".long 0xf00002d0");   /* xxspltib 0,0 */
+    syscall4(__NR_exit, 1, 0, 0, 0);
+}
+
+void _start(void)
+{
+    struct sigaction sa = { .sa_handler = handler, .sa_flags = SA_NODEFER };
+
+    syscall4(__NR_rt_sigaction, SIGILL, (long)&sa, 0, sizeof(sa.sa_mask));
+    asm volatile(".long 0xf0000290");   /* xxspltw 0,0,0 */
+    syscall4(__NR_exit, 1, 0, 0, 0);
+}


