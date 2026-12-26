Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDA6606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=oUh913Xd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTwL-0000Pl-9p; Sat, 26 Dec 2026 10:44:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwJ-0000I3-7G; Sat, 26 Dec 2026 10:44:11 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwH-00024Z-30; Sat, 26 Dec 2026 10:44:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=LmInlMmzd83mj193l4yrlqp1bTcZoXpKWrOwMn67I+Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=oUh913XddbNzjR1Sjqj9UWfhm6ebfB5IIQQiia63Q0yYSOYM1SBG59eAf9SBAzpta
 v/VUk6bCP8gHjIfeDgepqC3KZzo9m/Cx1f25W/cLO8iL/wHJaoKUfIKDBgJUVxX4//
 hUKM88V7wyl7NfTpQEWxwVCC8QKJXKpfcky0TdbgOlzTWXarx0M0qCm7YJ2KRKeEcW
 liI3WGdNRv5wh1EteOB7xiMgnyE6z5LSQ9fyyaTtNuAcAmEKBDR50bl/QVdloIZ7MM
 W999E85kcNNkWTh3ulPCD2BKvFEozgdRsAxMDR1M/mIstB6tXc+yAAf2/v6xnGDC8g
 tZjbrrfZXZxwQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E09901F6417;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id DE3224802EF;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 4B6D2107B43; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Artemii Mashanov <ralerrdirsardx@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 74/92] linux-user/x86_64: fix modify_ldt ABI and lm
 handling
Date: Sat, 26 Dec 2026 18:38:00 +0300
Message-ID: <20261226153825.1140725-22-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Artemii Mashanov <ralerrdirsardx@gmail.com>

Linux uses a 16-byte user_desc on x86_64, with a 32-bit base_addr.
QEMU expects 24 bytes instead and rejects valid modify_ldt writes.

Use a 32-bit base_addr and swap it accordingly. Ignore lm when
building LDT entries, matching Linux. Add a shared i386/x86_64
regression test for the ABI size and descriptor contents.

Based on the diagnosis and proposed fix by naehrwert in issue #4691.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4691
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit f95dd84daebe0571610082e4630a4cc4e8afe4bc)
(Mjt: omit meson.build changes in tests/tcg, Makefile there
 in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2d16a82a73e..82f9b2332c5 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -6228,7 +6228,7 @@ static abi_long write_ldt(CPUX86State *env,
     struct target_modify_ldt_ldt_s ldt_info;
     struct target_modify_ldt_ldt_s *target_ldt_info;
     int seg_32bit, contents, read_exec_only, limit_in_pages;
-    int seg_not_present, useable, lm;
+    int seg_not_present, useable;
     uint32_t *lp, entry_1, entry_2;
 
     if (bytecount != sizeof(ldt_info))
@@ -6236,7 +6236,7 @@ static abi_long write_ldt(CPUX86State *env,
     if (!lock_user_struct(VERIFY_READ, target_ldt_info, ptr, 1))
         return -TARGET_EFAULT;
     ldt_info.entry_number = tswap32(target_ldt_info->entry_number);
-    ldt_info.base_addr = tswapal(target_ldt_info->base_addr);
+    ldt_info.base_addr = tswap32(target_ldt_info->base_addr);
     ldt_info.limit = tswap32(target_ldt_info->limit);
     ldt_info.flags = tswap32(target_ldt_info->flags);
     unlock_user_struct(target_ldt_info, ptr, 0);
@@ -6249,11 +6249,6 @@ static abi_long write_ldt(CPUX86State *env,
     limit_in_pages = (ldt_info.flags >> 4) & 1;
     seg_not_present = (ldt_info.flags >> 5) & 1;
     useable = (ldt_info.flags >> 6) & 1;
-#ifdef TARGET_ABI32
-    lm = 0;
-#else
-    lm = (ldt_info.flags >> 7) & 1;
-#endif
     if (contents == 3) {
         if (oldmode)
             return -TARGET_EINVAL;
@@ -6300,7 +6295,6 @@ static abi_long write_ldt(CPUX86State *env,
         ((seg_not_present ^ 1) << 15) |
         (seg_32bit << 22) |
         (limit_in_pages << 23) |
-        (lm << 21) |
         0x7000;
     if (!oldmode)
         entry_2 |= (useable << 20);
diff --git a/linux-user/x86_64/target_syscall.h b/linux-user/x86_64/target_syscall.h
index fb558345d30..94382bb32a6 100644
--- a/linux-user/x86_64/target_syscall.h
+++ b/linux-user/x86_64/target_syscall.h
@@ -45,7 +45,7 @@ struct target_pt_regs {
 #if 0 // Redefine this
 struct target_modify_ldt_ldt_s {
 	unsigned int  entry_number;
-        abi_ulong     base_addr;
+        abi_uint      base_addr;
 	unsigned int  limit;
 	unsigned int  seg_32bit:1;
 	unsigned int  contents:2;
@@ -58,7 +58,7 @@ struct target_modify_ldt_ldt_s {
 #else
 struct target_modify_ldt_ldt_s {
 	unsigned int  entry_number;
-        abi_ulong     base_addr;
+        abi_uint      base_addr;
 	unsigned int  limit;
         unsigned int flags;
 };
diff --git a/tests/tcg/i386/modify-ldt.c b/tests/tcg/i386/modify-ldt.c
new file mode 100644
index 00000000000..4bfa4eadcb2
--- /dev/null
+++ b/tests/tcg/i386/modify-ldt.c
@@ -0,0 +1,72 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#define _GNU_SOURCE
+#include <asm/ldt.h>
+#include <assert.h>
+#include <errno.h>
+#include <stdint.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+static void check_entry(const struct user_desc *desc, int func,
+                        uint64_t expected)
+{
+    uint64_t entries[2];
+
+    assert(syscall(SYS_modify_ldt, func, desc, sizeof(*desc)) == 0);
+    assert(syscall(SYS_modify_ldt, 0, entries, sizeof(entries)) ==
+           sizeof(entries));
+    /* Linux sets the accessed bit when installing a descriptor. */
+    assert((entries[desc->entry_number] & ~(UINT64_C(1) << 40)) == expected);
+}
+
+int main(void)
+{
+    struct user_desc desc = {
+        .entry_number = 1,
+        .base_addr = 0x89abcdef,
+        .limit = 0x54321,
+        .seg_32bit = 1,
+        .limit_in_pages = 1,
+        .useable = 1,
+    };
+    const unsigned int invalid_sizes[] = {0, 15, 17, 24};
+
+    _Static_assert(sizeof(desc) == 16, "modify_ldt user_desc must be 16 bytes");
+    for (unsigned int i = 0;
+         i < sizeof(invalid_sizes) / sizeof(invalid_sizes[0]); i++) {
+        long ret = syscall(SYS_modify_ldt, 0x11, &desc, invalid_sizes[i]);
+
+        /* Linux returns int-sized errors; libc may have translated them. */
+        assert((int)ret == -EINVAL || (ret == -1 && errno == EINVAL));
+    }
+    for (int func = 1; func <= 0x11; func += 0x10) {
+        for (int contents = MODIFY_LDT_CONTENTS_DATA;
+             contents <= MODIFY_LDT_CONTENTS_CODE; contents += 2) {
+            uint64_t expected = UINT64_C(0x89c5f2abcdef4321);
+
+            desc.contents = contents;
+            if (contents == MODIFY_LDT_CONTENTS_CODE) {
+                expected |= UINT64_C(1) << 43;
+            }
+            if (func == 0x11) {
+                expected |= UINT64_C(1) << 52;
+            }
+            check_entry(&desc, func, expected);
+#ifdef __x86_64__
+            desc.lm = 1;
+            check_entry(&desc, func, expected);
+            desc.lm = 0;
+#endif
+        }
+    }
+    desc = (struct user_desc) {
+        .entry_number = 1,
+        .read_exec_only = 1,
+        .seg_not_present = 1,
+    };
+#ifdef __x86_64__
+    desc.lm = 1;
+#endif
+    check_entry(&desc, 0x11, 0);
+    return 0;
+}
-- 
2.47.3


