Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078CD606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Rr2LWY3Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgwbF-0008N0-6K; Thu, 24 Dec 2026 23:08:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgwb3-0008Jr-K0; Thu, 24 Dec 2026 23:08:03 -0500
Received: from out162-62-57-64.mail.qq.com ([162.62.57.64])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgwau-0007x9-0o; Thu, 24 Dec 2026 23:07:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798171659;
 bh=ewaUCif/D9FrujqecK24xWFqpIbj6IY3OmiwNHNXO1c=;
 h=From:To:Cc:Subject:Date;
 b=Rr2LWY3ZfXmG0MvSMt0CTH1Y39us6V22l82+wg/fS0/F89GDi40sPW8FTU4TpIvEw
 SoL8WqkRynbB91d3ryZ9ZdnS1EBI80wcIyPaG3QriK22Siiuu/dNeb9TIIOYlipdfD
 8rm0zsc+Dwoxyio3QygQqrPztVn5DbWqmKzLqHmg=
Received: from Dell265.. ([198.137.20.39])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 1E286675; Fri, 25 Dec 2026 12:07:34 +0800
X-QQ-mid: xmsmtpt1798171654t8mevedzf
Message-ID: <tencent_8D8E3C6714C19E73731A98DEA755244DE607@qq.com>
X-QQ-XMAILINFO: OMnOd1LQeIg0pJ75ACnIcVBN+zdbhWCli/OPAfN+0KAJyNGRS+wXQGkqOtE15N
 x0cMEOdMJaThBVcCoJ8yoOLM29nyfoT2Tc41v8eMNRcIbDhyHl0CBfGMfBDpu6t+A4fVgXhHFBzU
 lkwS4S0MDRnHNWCfm3mqyzJWzYUQBcCuen4nsfmfOreU5Tf8vMQU27wx4/1GzLhrovMY6jBWmpU/
 41BjepqCz3a20j0VWlp0eGmfKjTneJLuKp8n0pLFCf2bJG6YlX//EXRQok17Q3LEUbJXuSOJDOmF
 owWysdiWF9Y62jtInTr6NpbJrcVyvjLJeEkwiHYiIzT4xKW9MmN3M3ihHRFqOvMjbYKwz8QFy+CQ
 QWLTa79m/8vYYRddC+vElYyPJbh74qCudxbjffA2rNnBlOjtdSYGDeFjaWhHiqQsYaWFJY2fuQiO
 Ak8BL9RW7x7wEIuquiJiNQQMpMSKmvWyJi3HTpl8910S3j+TK5VwOZC3Dm/k6ORt25OakPVNzhFv
 wjzyoz6YbR8oR+Ss7Y+UOvFWPyLCKDk/5CIe9m4ylEc43cWWGGNN3o+K56QRQIkcZgAYQ4x7pVZ9
 dVAXl99Bx63mN96PRSu6s/juEDvMG6CcsbxEpNpRcOS250LwNitsmtIrYG7cmk0zi3X3MFjWT1Km
 eM2FI8WC7gTLSArpDGxJ5mNCtRxyaNE+m1OxU5hkDEuBnRTzQeL8jq3CrB5RzD5Lj9PniHrrZ9vf
 xEz3lgmbctYvt467xCCWsn20xEcx0comXR+D/lW0XCrv18KnquK8LbzyTYt9IiL/qr0X9kng9aO2
 GjT02j8+Am7e7SF2yMpkR2lUqTGCKtmgUDJDaja7I/VOaRmwXXP45mWaQnnoexosNnNErfibtrMY
 bYbMZ4EGg/Yx1xk24hQaDawooXvWRMsi0uaKBbCRSEq18abAVARgEoeb2tUhW88N0aB91mkBhZ6G
 vxciPc71QAtEplTIEHpFOmB4dGMasfwDhbTMZQuOEb87HYlZTnTk6w7tPKSqrgFQtVg0PwzuVgFj
 LoDMq+LFGZEmZ2ALHiCN2GiwtbfLEmpPBPenhxaO7zY2KTYxKWCYsdXWowqlooiwrrjwuSn0ywJG
 faJsuo
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org,
	npiggin@gmail.com,
	rathc@linux.ibm.com
Subject: [PATCH] target/ppc: Treat wait as a no-op in user mode
Date: Thu, 24 Dec 2026 23:07:33 -0500
X-OQ-MSGID: <20261225040733.756351-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.64;
 envelope-from=quintin.kong@foxmail.com; helo=out162-62-57-64.mail.qq.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a PowerPC64LE program executes wait, qemu-ppc64le itself aborts with
"Unknown exception 0x10001" instead of continuing the program.

For wait with WC=0, do_wait() marks the CPU as halted and raises EXCP_HLT.
In system emulation an interrupt can wake the CPU up again. The PowerPC
linux-user cpu_loop() has no case for EXCP_HLT, so it calls cpu_abort().

Do not halt in user mode, so that wait is a no-op there and the program
continues with the next instruction. Power ISA v3.1 allows execution to
resume early, so software must not depend on the wait condition. System
emulation is unchanged.

I added a regression test that executes wait. It aborts on unpatched QEMU
and passes with the fix on PPC64LE.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5257
AI-used-for: code (partial), tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 target/ppc/translate/storage-ctrl-impl.c.inc |    4 +++-
 tests/tcg/ppc64/meson.build                  |    1 +
 tests/tcg/ppc64/wait.c                       |    7 +++++++
 3 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/ppc64/wait.c

diff --git a/target/ppc/translate/storage-ctrl-impl.c.inc b/target/ppc/translate/storage-ctrl-impl.c.inc
index d4d6ab7..da4ce9d 100644
--- a/target/ppc/translate/storage-ctrl-impl.c.inc
+++ b/target/ppc/translate/storage-ctrl-impl.c.inc
@@ -326,8 +326,9 @@ static bool do_wait(DisasContext *ctx, arg_X_wait *a)
 
     /*
      * wait without WC field or with WC=0 waits for an exception / interrupt
-     * to occur.
+     * to occur.  User mode has no interrupts to wait for, treat it as a no-op.
      */
+#ifndef CONFIG_USER_ONLY
     if (wc == 0) {
         TCGv_i32 t0 = tcg_constant_i32(1);
         tcg_gen_st_i32(t0, tcg_env,
@@ -335,6 +336,7 @@ static bool do_wait(DisasContext *ctx, arg_X_wait *a)
         /* Stop translation, as the CPU is supposed to sleep from now */
         gen_exception_nip(ctx, EXCP_HLT, ctx->base.pc_next);
     }
+#endif
 
     /*
      * Other wait types must not just wait until an exception occurs because
diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
index fb0bb7f..a229fc2 100644
--- a/tests/tcg/ppc64/meson.build
+++ b/tests/tcg/ppc64/meson.build
@@ -28,6 +28,7 @@ tests += {
   '../ppc64/test-aes.c': {},
   '../ppc64/vector.c': {'cc_feat': 'power10', 'qemu_args': ['-cpu', 'POWER10']},
   '../ppc64/vsx_f2i_nan.c': {'cc_feat': 'power8'},
+  '../ppc64/wait.c': {'qemu_args': ['-cpu', 'POWER10']},
   '../ppc64/xxspltw.c': {},
   '../multiarch/sha512.c': {
     'exe_name': 'sha512-vector',
diff --git a/tests/tcg/ppc64/wait.c b/tests/tcg/ppc64/wait.c
new file mode 100644
index 0000000..1706bfb
--- /dev/null
+++ b/tests/tcg/ppc64/wait.c
@@ -0,0 +1,7 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* A wait instruction must not stop a user-mode program. */
+int main(void)
+{
+    asm volatile(".long 0x7c00003c");   /* wait, ISA v3.0 encoding, WC=0 */
+    return 0;
+}
-- 
2.43.0


