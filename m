Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB71606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WL9SvQVT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNIR-0001SY-TN; Thu, 31 Dec 2026 16:02:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNIH-0001QZ-7t; Thu, 31 Dec 2026 16:02:41 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNIC-0003ee-Gc; Thu, 31 Dec 2026 16:02:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798750946;
 bh=+K6o0tTtzxLRe5XU92IqshUotBoh09MLIPD+RB1fgcY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=WL9SvQVTrQMifX0idEBI4QhS5HfUNCuE59jt3tbmQXhAK6WMMkYYRhl4+ODVLibOf
 nKQiZ7xymQJs48XiZxVTZmxO15wwgmTnjVrg1UH3on+JcKWeyf/UIfLWCqwOXsPIlb
 xRXnxQcQxNSchcxY6K7KAUNaODTelJyqxNATSCvE=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 90B2843; Fri, 01 Jan 2027 05:02:16 +0800
X-QQ-mid: xmsmtpt1798750943t7yle3ik5
Message-ID: <tencent_CF6724C1DF73119A87DE8BD522CDB10E5E07@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL9fGEdd9lK7QpjZ3dBhgzdxyI1gqaF0N5a/Ug4vvB+jBnMI1Nuq
 EmfKhUGcKTjJo1sOmlpX4N3PUHPOjZ0oIg4Ky1m2NETzCrEUK8DkFDwYMf8osLxyPiXEwvWI89kc
 xGPk8kmYAZcwB4cF4JCp/I+yoK+KNWqouaQj++SH+l2IwomJo4doY7pJrk+NjqhSAHYBWOiD/1at
 r0z9BW8tj+0wymZnjQzG/I4GElp8FCuNOdB/hRKZOLirsLVoqcRIl3GMXMdYg99MvxnTs1PyoH1s
 zYBdnoO494hi7k0XtUfWsbJfXyosgmem4saO+8VADLzUr2XyrKGvEfyJbDVwlOfIvuNFfmlzQWmc
 99achB6n8cu4y8WE9tV814MYDK1MILY7xDzJ4lHU1MwPmw0eXXzszlpBJ5diijo1vErdIKWsfia/
 tfYVKzIjUzap7qswMwe8EStZePcZMEiTb9URUjNWiejIVxwyWxfBHg88GufSohQkE59sB6xB+mE4
 9/43c/fXbvwuVlUIr1QiHRaPbQxq2xpodc6bPJWSE/Ci2FIGGxGrEMvkBSRyqUUfVsjew4YlGEcB
 mp/OzNg0aBWPrMNrgO6u5gorQd4LlBmWQaZmibWIz5hYnDYS+WjFr4vZPuXmBcYCx1mcVW15YJvt
 PMb38yLYhaR2ZnFfLq1TQ+fTpSuP8STmPSGOeKrtPtv5D5bDmUwvxesCFmLnUh98ZIDzcb1DOKjS
 o+fPn13qgIUnQ7hKGpH+M9vwFHf6mEG4qy41cq0ccVu0SsLvdt+5VPqg7gpz9KcK72DdcXTb+gGN
 PW93PNW0eO5nM2l0cWdrvOqL3xpjd4QhoyxoafUiRLxpP8jw3v8e1SN6xDFABq0t/txx10BHbllL
 B3EStTLVEf+HuptxkVjIHbP2VeyanaW0VzdEJdVqG/acsbjG8AqXS1b6sV2CGbIcBDs2rJ4695K9
 pUx5qjefVAYgbm1K6J6oRZdwCxnWnoL58TKUytzEw2BbJJqKsRKzdvNRzisqNXIu9AQKMPtoLcsH
 QGTcad2IMj3bZnnhc5HnIo3GSIP9liZhJAenkzN/BjfxPrdKzy+PI2p+D/hjcz6jitH3wGfiG83t
 ajetD/NoLJHHb0CnPa+nTKkDks5WvDIm9nx1mjfFjeitqyyyetBDq1IBi/c/o9JjXTpMyq
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 4/4] tests/tcg/aarch64: Test MTE with SVE, LDAPUR and STLUR
Date: Thu, 31 Dec 2026 16:02:16 -0500
X-OQ-MSGID: <20261231210216.4046631-4-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
References: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.52;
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that SVE, LDAPUR and STLUR accesses fault if the MTE tag is wrong,
and do not fault if it is right.

For SVE, also check an access to two 16-byte blocks where only the first
one has the right tag, and an access where the elements of the block with
the wrong tag are inactive.

AI-used-for: tests
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 tests/tcg/aarch64/meson.build |  1 +
 tests/tcg/aarch64/mte-11.c    | 68 +++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 tests/tcg/aarch64/mte-11.c

diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
index 2033356..fee476c 100644
--- a/tests/tcg/aarch64/meson.build
+++ b/tests/tcg/aarch64/meson.build
@@ -51,6 +51,7 @@ tests += {
   'mte-8.c': {'cc_feat': 'mte'},
   'mte-9.c': {'cc_feat': 'mte'},
   'mte-10.c': {'cc_feat': 'mte'},
+  'mte-11.c': {'cc_feat': 'mte'},
 }
 tests += {
   'mte-8.c': {
diff --git a/tests/tcg/aarch64/mte-11.c b/tests/tcg/aarch64/mte-11.c
new file mode 100644
index 0000000..2228b2f
--- /dev/null
+++ b/tests/tcg/aarch64/mte-11.c
@@ -0,0 +1,68 @@
+/*
+ * Memory tagging, SVE and LDAPUR/STLUR accesses.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <setjmp.h>
+#include <stdbool.h>
+#include "mte.h"
+
+static sigjmp_buf env;
+
+static void handler(int sig, siginfo_t *info, void *uc)
+{
+    assert(info->si_code == SEGV_MTESERR);
+    siglongjmp(env, 1);
+}
+
+/* Run INSN with the address P in x9, and check if there is a tag fault. */
+#define TEST(p, fault, insn)                                            \
+    do {                                                                \
+        if (sigsetjmp(env, 1) == 0) {                                   \
+            asm volatile(".arch_extension sve\n\t"                      \
+                         "mov x9, %0\n\t" insn                          \
+                         : : "r"(p) : "x0", "x9", "v0", "p0", "p1",     \
+                         "memory");                                     \
+            assert(!fault);                                             \
+        } else {                                                        \
+            assert(fault);                                              \
+        }                                                               \
+    } while (0)
+
+int main(void)
+{
+    struct sigaction sa = { .sa_sigaction = handler, .sa_flags = SA_SIGINFO };
+    char *mem, *p1, *p2;
+
+    enable_mte(PR_MTE_TCF_SYNC);
+    mem = alloc_mte_mem(32);
+
+    /* Bytes 0 to 15 have tag 1, and bytes 16 to 31 have tag 2. */
+    p1 = mem + (1ul << 56);
+    p2 = mem + (2ul << 56);
+    asm("stg %0, [%0]" : : "r"(p1));
+    asm("stg %0, [%0]" : : "r"(p2 + 16));
+
+    sigaction(SIGSEGV, &sa, NULL);
+
+    /* Bytes 0 to 15. Every CPU with SVE can load 16 bytes at once. */
+    TEST(p1, false, "ptrue p0.b, vl16\n\t" "ld1b {z0.b}, p0/z, [x9]");
+    TEST(p2, true, "ptrue p0.b, vl16\n\t" "ld1b {z0.b}, p0/z, [x9]");
+    TEST(p2, true, "ptrue p0.b, vl16\n\t" "st1b {z0.b}, p0, [x9]");
+
+    /* Bytes 8 to 23: tag 1 is right only for the first half. */
+    TEST(p1 + 8, true, "ptrue p0.b, vl16\n\t" "ld1b {z0.b}, p0/z, [x9]");
+    TEST(p1 + 8, true, "ptrue p0.b, vl16\n\t" "st1b {z0.b}, p0, [x9]");
+
+    /* Bytes 16 to 23, with the address of byte 8. Its tag does not matter. */
+    TEST(p2 + 8, false, "ptrue p0.b, vl16\n\t" "ptrue p1.b, vl8\n\t"
+         "bic p0.b, p0/z, p0.b, p1.b\n\t" "ld1b {z0.b}, p0/z, [x9]");
+
+    TEST(p1, false, "ldapur x0, [x9, #8]");
+    TEST(p2, true, "ldapur x0, [x9, #8]");
+    TEST(p1, false, "stlur x0, [x9, #8]");
+    TEST(p2, true, "stlur x0, [x9, #8]");
+
+    return 0;
+}
-- 
2.43.0


