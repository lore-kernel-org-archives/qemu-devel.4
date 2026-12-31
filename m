Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F881606A684
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ade8FkWV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjKWi-000685-M5; Thu, 31 Dec 2026 13:05:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKWU-000629-6F; Thu, 31 Dec 2026 13:05:12 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.53])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKWQ-00016T-8X; Thu, 31 Dec 2026 13:05:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798740299;
 bh=VvtA8rKNj9v+M3g2mR05oM8++TtTQWGWFSXtlY9xJ7Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ade8FkWVfBWJ42oxeUcGU0QxLh/fKq0c5YHYPGam0uls7OHlV95U8yfbQaT9X5JVt
 bt+ymOHu52weh4vZx9lIvhiXU4LLNAXhncdm/o6Ey6X07JZLXIxGA2lj6wARIy8b0v
 vT1HL1sp1rtOQZwNFNQw8bvYtaF8+iUYvp7x01Rc=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 134B867C; Fri, 01 Jan 2027 02:04:52 +0800
X-QQ-mid: xmsmtpt1798740295tvu0v59gr
Message-ID: <tencent_32DC8B66A0F7699548B3A143C4D94C10ED05@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uTPnipod7vzqQCm5778tU/upfSRcY5948NUQstCoi3Ii3L98eHz
 uG2IeOZE715WmtuQnLSxpdke2IxDLM5hgqiJIcp9m1Tyvdh4/SMDr4Bh56L35SCo/Al1ksrmIoaM
 2xpD++qjQRCnT+p3w0E4f55XZ+C7MSJpBFbeJtOKkdZ1d9mruPyBkRxziH1ew+A7aAb9xnI/oxUr
 shIUrqOXAQwxGFkWiJCVqkWXUi01gIt5nAFoLx2Ba3IKAGJlXP/jeQ7VOTf4BuApjHablKUfNg+h
 GnWeZMMN+PMuk/E7Qgo6+tSdhJ4xC8lu6bnPzghhrGsurCO290JTtsEO5bImAYJBGFgG3vsrSFtK
 TeMxOzA6tctmEpEtmymEa7Jn7RtMz2kVYdfTW1ppFmseP4BxOunPu9jDwAGCe7urABF+/7HpbufV
 9heJm/5q4Ix620LOGCB8I/DTo9ZBpQMx+TZB4ozomKBa3RklRjz5FvK19sdlFhh+47Gm72r9AQwu
 xzAJhz5qUTDSZGSNjaeT22TREwmYg7PGcJT8Xq5WYwVPwQDWJcadeHHmIDg3RKch268I0f2EBZGd
 oy5N96Tt+ktz020dGXlnQTvnKliq3EROEH+bwr/PRtTMIPK4825KHUbc5qKT3rsMQwONGslXmPyz
 hdgE5fu0LAgovS4X+z2WC2Xy0Z52invWYpD1Jn4Y2wg5gEHL0rBgLpFF6ygVaZtQSImRSKubhl00
 X7qDdJBQq9kIog6NswhKeJcnWQQqCfaPTrog8kJb8mgvZljjvVNHG82hCBYjUUxWiPtLX2j0uQ8Z
 9+ttXIE3H8dVg854DxcPA5QwJMeVAyTipAf/lL+/v9AQ9wp77p+vZnku56QUVK5zywczgRUcU/WL
 WRqKlkPSOuokgRKIovDneRr3XPuV23SQzMauosfRZZ2epWa/PAxqop5EVdKsDOjV9bVwHNQDa+N4
 KEpwTJ1NBKkT/pzhrV0Srp8eOGLckmb2kyOb/1dpO8nxPdrGfiE1YTJiJLGP683GlmsnB0jFX8/w
 qrhgm4DVt6EYP8AYI7ZZTG0ApgUrirW08lVXfhe8f6bINDnTyMhWq170hwg+0P4+QCvyCbjWi8gf
 Qsq5HYFFQezo7/VNYagRgyz8CE8EYREbk6ceqelLpiLaomsQHG4yZyHDQmVQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-ppc@nongnu.org
Cc: npiggin@gmail.com,
	rathc@linux.ibm.com
Subject: [PATCH v2 2/2] tests/tcg/ppc64: Test xxspltw and xxspltib without VSX
Date: Thu, 31 Dec 2026 13:04:52 -0500
X-OQ-MSGID: <20261231180452.220069-2-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_CC631DACCEA98209E71E34DCBD93AB299A08@qq.com>
References: <tencent_CC631DACCEA98209E71E34DCBD93AB299A08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.53;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Check that both instructions raise SIGILL on a CPU without VSX.

AI-used-for: tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 tests/tcg/ppc64/meson.build         |  8 +++++-
 tests/tcg/ppc64/vsx-splat-illegal.c | 40 +++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/ppc64/vsx-splat-illegal.c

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
-- 
2.43.0


