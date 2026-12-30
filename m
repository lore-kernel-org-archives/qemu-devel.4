Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC88606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TXokr0Nf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikXN-0005Wd-8f; Tue, 29 Dec 2026 22:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xikXH-0005Vc-5J
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:39:35 -0500
Received: from out203-205-221-221.mail.qq.com ([203.205.221.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xikX9-0002l1-UB
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:39:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798601960;
 bh=DtveAOXGVzmzw4eFenmQ4YaFBDkMlPOZdT1j20Km/AU=;
 h=From:To:Cc:Subject:Date;
 b=TXokr0NfJmc0M2zSLHpmwZBdo4QxUVxo7rRvnZe+Sz5O67xeKlsuN1gw70yDE9p60
 RgKzDZQobz5QTHRbBru4jAI019I/2OXRU8+6Mnxzz3GHxTxrxkuScN96THj7fi8isi
 7ma9hV9QXp7VeC80id6RLckfjx6Im1CSxhvkBAAI=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 9D123AE8; Wed, 30 Dec 2026 11:39:17 +0800
X-QQ-mid: xmsmtpt1798601957tewu8g11v
Message-ID: <tencent_F8AC626A8674543A53087E9CC3D1A8F5CE0A@qq.com>
X-QQ-XMAILINFO: OdpilHhB3DiumS3WZMNGx7R0d8teP3YmxDlbcdYxyHFtsoPnxy8p7sw4R9zzLx
 vb8jiuChfBO1GuSVIJkk+xdVJldC45F7NvGF/I1QkQSAseT8xXea00Od+uWjBv0Ddi4RfDNRCucl
 5gWEES3dJ1OSB9ZMdss4AfOewMMXhfp3xmh48jHT75wQ7+cYRpoiEiLEelsTcImB4mWSrYwKtztr
 azfVRtWepXedtExjO5Er3Z9gSS96M78MTG9JvgkbztFhmn0M/9xSitwo6wzPeNMXbpzrxFOYtJy9
 gNmTaZgjdrdhW9tWOv4hMO1zE+7iXRZbGPX4OI86RhwO/fDSYBTfY7ZRgi+BScxhOIzv8nnNYBz9
 dENlBwHqWvEQVGZ5KYDbyO58v2vLSDccyDFlUbdbz2s2es3WX89mXjogU1WcYX1QnTvQ/1KnOJ/A
 d99MBFj40hwHeWp0uIHPbPtmCPg3IxQAs8T/8tQAZ6iuGpQkuI9Kh/9wJYY9we12atLf2T0LxOG5
 rveoKGcLQznkinvWcqaLDNvIKvIj/fXEJQMEjywx8UVGMQ3sEEJ/91Hb9+cFMTHV/Znr9HmE8FZg
 oIdwou5ylemHLQru1YoO8NaV3G6sdOA7oC5EWP7j1GxNmpd7YTD7P3T+ADP70h0VjF1HFpQ8CjDd
 q8LXvOUPC4uz0TTc6UqkUHfTdB/hC3tpAO4I636Y7o2bpCsYw9aoc86gJntDhTQbvlcj0fUka3GF
 8SoNV/S3Epybz1jef7T+3505E5bGKpDmsU/OPSiyVPrrjvgQvVJcY3C+904TLIT3HCcLsMzyCjEf
 f+YhdOB967euOJScC9w0mpGzk8nE5ev4RO1xg45v8nrGwPFM9Ly9X3MFmXkCWp+X5bYb64xY0tua
 t7gZ+FDWptzkugAWvTKJ2XnucoAnygbZnQfAYcVCEQVFbtwEB9R4Qj0AzZwL7g+hygCoWt8PjePg
 6fKTS/Q+FqQ2jyVxVYulyhHsp76rM8HFYk4T7m3WG7FZkqJLFCG8ZS3qiZ64bzb0suY2Y57xPhqn
 0l7EMQEhmjXYqq/5FbifVIJTggTfB6u+Zjt3bT64rhO2pV5QrNCKxAMrMMttxmv7cgPldiWj2q5K
 OstOGr
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de
Subject: [PATCH] linux-user/i386: Clear the direction flag for signal handlers
Date: Tue, 29 Dec 2026 22:39:16 -0500
X-OQ-MSGID: <20261230033916.4188446-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.221;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-221.mail.qq.com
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The direction flag (DF) in x86 sets the direction of string
instructions: the addresses go up if DF is clear, and down if it is set.

When a signal arrives while DF is set, QEMU leaves it set for the signal
handler. For example, if the memory holds "1234567message" and the
handler copies "message" with "rep movsb", QEMU copies "234567m" instead:
the "m" and the six bytes before it. This also overwrites the memory
before the destination.

Linux clears DF before it calls the handler, as the ABI requires on
function entry. Do the same in setup_frame() and setup_rt_frame(), and
add a test.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5306
AI-used-for: tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

---
 linux-user/i386/signal.c     |    4 ++--
 tests/tcg/i386/meson.build   |    1 +
 tests/tcg/i386/signal-df.c   |   48 ++++++++++++++++++++++++++++++++++++++++++
 tests/tcg/x86_64/meson.build |    1 +
 4 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/linux-user/i386/signal.c b/linux-user/i386/signal.c
index 9650fac..ad00cd1 100644
--- a/linux-user/i386/signal.c
+++ b/linux-user/i386/signal.c
@@ -522,7 +522,7 @@ void setup_frame(int sig, struct target_sigaction *ka,
     cpu_x86_load_seg(env, R_ES, __USER_DS);
     cpu_x86_load_seg(env, R_SS, __USER_DS);
     cpu_x86_load_seg(env, R_CS, __USER_CS);
-    env->eflags &= ~TF_MASK;
+    env->eflags &= ~(TF_MASK | DF_MASK);
 }
 #endif
 
@@ -613,7 +613,7 @@ void setup_rt_frame(int sig, struct target_sigaction *ka,
     cpu_x86_load_seg(env, R_ES, __USER_DS);
     cpu_x86_load_seg(env, R_CS, __USER_CS);
     cpu_x86_load_seg(env, R_SS, __USER_DS);
-    env->eflags &= ~TF_MASK;
+    env->eflags &= ~(TF_MASK | DF_MASK);
     return;
 
 give_sigsegv:
diff --git a/tests/tcg/i386/meson.build b/tests/tcg/i386/meson.build
index d80522a..d11527d 100644
--- a/tests/tcg/i386/meson.build
+++ b/tests/tcg/i386/meson.build
@@ -9,6 +9,7 @@ tests += {
     'cflags': ['-ffreestanding', '-fno-stack-protector', '-nostdlib'],
   },
   'modify-ldt.c': {},
+  'signal-df.c': {},
   'test-aes.c': {'cflags': ['-O1', '-msse2', '-maes']},
   'test-i386-adcox.c': {'cflags': ['-O2']},
   'test-i386-blendv.c': {'cflags': ['-msse4.1']},
diff --git a/tests/tcg/i386/signal-df.c b/tests/tcg/i386/signal-df.c
new file mode 100644
index 0000000..c0fe296
--- /dev/null
+++ b/tests/tcg/i386/signal-df.c
@@ -0,0 +1,48 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Test that the direction flag is clear on entry to a signal handler,
+ * and that it is restored on return.
+ */
+#include <assert.h>
+#include <signal.h>
+#include <stdio.h>
+#include <string.h>
+
+static const char text[] = "1234567message";
+static char buf[17];
+
+static void handler(int sig)
+{
+    const char *from = text + 7;    /* "message" */
+    char *to = buf + 8;
+    long len = 7;
+
+    /* If DF is set, this copies "234567m" to buf + 2 instead. */
+    asm volatile("rep movsb\n\tcld"
+                 : "+S"(from), "+D"(to), "+c"(len) : : "memory", "cc");
+}
+
+static void test(int flags)
+{
+    struct sigaction sa = { .sa_handler = handler, .sa_flags = flags };
+    char c[2], *p = c + 1;
+
+    memset(buf, '.', 16);
+    assert(sigaction(SIGTRAP, &sa, NULL) == 0);
+
+    /* The handler runs at int3.  DF must be set again for stosb. */
+    asm volatile("std\n\tint3\n\tstosb\n\tcld"
+                 : "+D"(p) : "a"(0) : "memory", "cc");
+
+    fprintf(stderr, "%s\n", buf);
+    assert(strcmp(buf, "........message.") == 0);
+    assert(p == c);
+}
+
+int main(void)
+{
+    /* On i386, these use different signal frames. */
+    test(0);
+    test(SA_SIGINFO);
+    return 0;
+}
diff --git a/tests/tcg/x86_64/meson.build b/tests/tcg/x86_64/meson.build
index 5de9469..b99a425 100644
--- a/tests/tcg/x86_64/meson.build
+++ b/tests/tcg/x86_64/meson.build
@@ -26,6 +26,7 @@ test_mmx_h = custom_target('test_mmx_h',
 
 tests += {
   '../i386/modify-ldt.c': {},
+  '../i386/signal-df.c': {},
   '../i386/test-i386-ssse3.c': {},
   '../i386/test-3dnow.c': {
     'cflags': ['-I', meson.current_build_dir(),


