Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E831606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=PDE4zAMe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjRJX-0007Q4-Vw; Thu, 31 Dec 2026 20:20:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJV-0007P8-7a; Thu, 31 Dec 2026 20:20:13 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRJP-0001k2-2s; Thu, 31 Dec 2026 20:20:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798766400;
 bh=ECIU6v6JIvGReKIWfTkf4B5ZZKEPSGLuaaYIyT/pq6Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PDE4zAMeWgN2jbPJB7NOnNJczvJQ3C8uwHQPJs0XPyiZSnjrXsU3+4FgS2UYrOQ0s
 0eXYBsi50vcRo5617HChnPvw39s3z95AXtnrjKhBPVRY6Yk75C19ICl+XXnumYS2Oy
 M7GMlXcspWUAyYs+q8N1BPj37tLWdz4/dsjGYYW0=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 4F4A7AA6; Fri, 01 Jan 2027 09:19:52 +0800
X-QQ-mid: xmsmtpt1798766397tcd33nq0m
Message-ID: <tencent_9D8C3AB30A129DB7D3E8F65EAF2668A6740A@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJGgN59vB7773IKxFeMdOYukF1SpjIIipRPjy/cpkkU/HFksxZLY
 sruG8mJPM96BTC7Vj9c4i1w6Ux/PEXprY80dK1iagjPrF4Gfu121md175lu3MWpWpjAkyq/z/dcL
 GT44KFqPVan7AW5cSVSKWbDQkmsm6RgxfgQJngmsRtMQ+u52Qn/chM4Zd/GW6kX5KSW0dCXTU92b
 SPhpCPmll9WfAzhqO7u3mhJBKX46HTplN5ZmpV1oZrsHrfyeZH0zs8gKli55Gu6kumb5s9+igzKs
 COZxyr/4zNUs2L0b0yJsXY5rTQVv0+F0fBnj+r7kdfzsCgLiOfIL6Pp9qADmZOMnAULrr4opizXx
 Gr9+utBKBus8uCipRhTAkU8Q8eP6WX0JWeNqO2k4TWYYZuUVuDmeU9b1EwDj751jeYgshaypNf5i
 Vq9OJDFj7Y1ul1DsXkQBPlL5lZKkiR9XQFFR5o83C17RvkxlmSNaiKB3kfNklRkBcCEKvaupOEL/
 ig1WhiUx/gOV1DBrUxiF7IrjOgDnz5Jf64sunMpdj3q69bndO9nEZS2+IeaO0i7ycTbj8zYGftwI
 +vjL2b00TBXUy4Io5fv4/TBg33Q47CCdbcUX28rCJJSI/cOYNICRAB4GlC4ksVz5Qw7M27L8Tn9g
 2zq/ipEq5UqoW2TPE4GeJefJ/QOEgfj/CqKSdlYzMLMUhkEl4VgjZL0PksJSk0GtKHrwNIQ/QoOp
 fHWiZt/lwV5/knA/u6bYiWlaY2GhCP5QK53ePp5b/rN1xb7Tr+O0fEQDLU+03htYz0i8Dhdq1Fod
 /vmTqEk5AnO7c+XfXNC+qxARfXaIMPJGFjfJNLPo7r7m4SE8b/Ha50u07qmZNRdh/3tINg35gJgG
 LoUhTUhxxK80NNUCK8ugw1sD6SeSrqY//7UFNVZ+AhOYWZphKVrVP9n4z2kXG0/6HmCIUxXbAh4m
 HXzdWWeTGfFDNFVzOaHnUsqmXBdxaSicNikHptScZIHHyYP4Ha7j1f+p6YIB1HDOv82oj7t9fCdD
 JeIcAkRyh1hL85FahzU8Tu4kCrCrOfEzycWq31TVyjuU0GOuRyp3NRVatPhSW6x9hfmV8nsaIs7i
 9Ji866BQVbTQz3Ong=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 3/3] tests/tcg/arm: Test LDRD and MRRC with PC as a destination
Date: Thu, 31 Dec 2026 20:19:52 -0500
X-OQ-MSGID: <20270101011952.3778996-3-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
References: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.43;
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the two UNPREDICTABLE instructions of this series. The test accepts
a signal, which is what QEMU now gives, and fails if QEMU aborts.

AI-used-for: test
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 tests/tcg/arm/load-pc-pair.c | 39 ++++++++++++++++++++++++++++++++++++
 tests/tcg/arm/meson.build    |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 tests/tcg/arm/load-pc-pair.c

diff --git a/tests/tcg/arm/load-pc-pair.c b/tests/tcg/arm/load-pc-pair.c
new file mode 100644
index 0000000..2105ed8
--- /dev/null
+++ b/tests/tcg/arm/load-pc-pair.c
@@ -0,0 +1,39 @@
+/*
+ * Test that LDRD and MRRC with PC as a destination do not abort QEMU.
+ * Both are UNPREDICTABLE, so the test accepts any signal.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <setjmp.h>
+#include <signal.h>
+#include <string.h>
+
+static sigjmp_buf env;
+
+static void handler(int sig)
+{
+    siglongjmp(env, 1);
+}
+
+int main(void)
+{
+    static long long data;
+    struct sigaction sa;
+
+    memset(&sa, 0, sizeof(sa));
+    sa.sa_handler = handler;
+    sigaction(SIGILL, &sa, NULL);
+    sigaction(SIGSEGV, &sa, NULL);
+    sigaction(SIGBUS, &sa, NULL);
+
+    if (!sigsetjmp(env, 1)) {
+        asm volatile("mov r0, %0\n\t"
+                     ".inst 0xe080e0df"     /* ldrd lr, pc, [r0], pc */
+                     : : "r"(&data) : "r0", "lr", "memory");
+    }
+    if (!sigsetjmp(env, 1)) {
+        asm volatile(".inst 0xec5f1f09"     /* mrrc p15, 0, r1, pc, c9 */
+                     : : : "r1", "memory");
+    }
+    return 0;
+}
diff --git a/tests/tcg/arm/meson.build b/tests/tcg/arm/meson.build
index 6e49823..4ef0a2c 100644
--- a/tests/tcg/arm/meson.build
+++ b/tests/tcg/arm/meson.build
@@ -34,6 +34,7 @@ tests += {
     'cflags': ['-lm', '-march=armv8.2-a+fp16', '-mfpu=neon-fp-armv8'],
     'expected_output': 'fcvt.ref',
   },
+  'load-pc-pair.c': {'cflags': ['-marm'], 'qemu_args': ['-cpu', 'max']},
   'pcalign-a32.c': {'cflags': ['-marm']},
   'issue4448.c': {},
   'test-arm-opt-ror.c': {'cflags': ['-marm']},
-- 
2.43.0


