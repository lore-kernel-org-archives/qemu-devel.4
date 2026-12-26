Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69B3606A320
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Eb/u8DTu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1Z-0000dY-Rs; Sat, 26 Dec 2026 10:49:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0Q-0007MK-IT; Sat, 26 Dec 2026 10:48:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0C-00030a-Lo; Sat, 26 Dec 2026 10:48:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=QdKX1omARQihJvr39XjG02zUfhdp5UiGX3dN1rcSb0w=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Eb/u8DTu0N4YFlizHp6gyNyxprJEaRyPOC5D18rYrbP6DVM847B1hg3te7G3V/AxF
 evZQmMS7wK6LS2+ig3XrzmPZee23f7uOUjB3I3+R1SKN/vpFTYcBiZNhmXLaF9rEoA
 b/BUV+9S2/zMCSLeWcqbCqDgEzfOk/izWzOoqk4P0FQZaMTZTIkiuE4PEeCZwOGmYo
 wy3hLvgKFqg21YXCfnRqF0JsMhFmV4brHRtWmP11Z6NpRCnn3bEMWhwS3yazdGdjch
 VwiEB/5fTH5ibxN08pHMrAI+S3LLnxnfPpOAd3c0+Wec1fAWg0fzMNVaKAwO139nEK
 VyWWlbcl2xkFQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 088121F6423;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 062A34802F5;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 5E8CD107B4F; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 80/92] linux-user: lock the whole filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Sat, 26 Dec 2026 18:38:06 +0300
Message-ID: <20261226153825.1140725-28-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

do_setsockopt() locks the target struct sock_fprog with lock_user_struct(),
which covers a single struct sock_filter, and then copies fprog.len
instructions out of that address.  A filter that reaches the end of a
mapped page makes the following instructions unreadable and QEMU dies
with an internal SIGSEGV in do_setsockopt().

Lock fprog.len instructions with lock_user() and unlock the same range.

Fixes: f57d419241e7 ("linux-user: Add setsockopt(SO_ATTACH_FILTER)")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 084b7ced1c0b2e380e5f6bc20d16257ea9a93004)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index b5469276328..2cee71d1de5 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2435,16 +2435,18 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                 if (!lock_user_struct(VERIFY_READ, tfprog, optval_addr, 0)) {
                     return -TARGET_EFAULT;
                 }
-                if (!lock_user_struct(VERIFY_READ, tfilter,
-                                      tswapal(tfprog->filter), 0)) {
+
+                fprog.len = tswap16(tfprog->len);
+                tfilter = lock_user(VERIFY_READ, tswapal(tfprog->filter),
+                                    fprog.len * sizeof(*tfilter), 1);
+                if (!tfilter) {
                     unlock_user_struct(tfprog, optval_addr, 1);
                     return -TARGET_EFAULT;
                 }
 
-                fprog.len = tswap16(tfprog->len);
                 filter = g_try_new(struct sock_filter, fprog.len);
                 if (filter == NULL) {
-                    unlock_user_struct(tfilter, tfprog->filter, 1);
+                    unlock_user(tfilter, tswapal(tfprog->filter), 0);
                     unlock_user_struct(tfprog, optval_addr, 1);
                     return -TARGET_ENOMEM;
                 }
@@ -2460,7 +2462,7 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                                 SO_ATTACH_FILTER, &fprog, sizeof(fprog)));
                 g_free(filter);
 
-                unlock_user_struct(tfilter, tfprog->filter, 1);
+                unlock_user(tfilter, tswapal(tfprog->filter), 0);
                 unlock_user_struct(tfprog, optval_addr, 1);
                 return ret;
         }
diff --git a/tests/tcg/multiarch/linux/linux-sockopt-filter.c b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
new file mode 100644
index 00000000000..41fb1c55128
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
@@ -0,0 +1,76 @@
+/*
+ * setsockopt(SO_ATTACH_FILTER) must check the whole filter array.
+ *
+ * The array holds sock_fprog.len instructions.  When it ends before that,
+ * at an unmapped page, the kernel fails with EFAULT.  Before looking at the
+ * array, it also rejects an empty one, a NULL one and one longer than
+ * BPF_MAXINSNS with EINVAL.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <sys/auxv.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+/*
+ * The kernel's <linux/filter.h> is not available to every cross toolchain,
+ * so define what the test needs.
+ */
+#define BPF_RET        0x06
+#define BPF_K          0x00
+#define BPF_MAXINSNS   4096
+
+struct sock_filter {
+    uint16_t code;
+    uint8_t jt;
+    uint8_t jf;
+    uint32_t k;
+};
+
+struct sock_fprog {
+    unsigned short len;
+    struct sock_filter *filter;
+};
+
+static int attach(int fd, struct sock_filter *insn, unsigned short len)
+{
+    struct sock_fprog prog = { .len = len, .filter = insn };
+
+    return syscall(SYS_setsockopt, fd, SOL_SOCKET, SO_ATTACH_FILTER,
+                   &prog, sizeof(prog));
+}
+
+int main(void)
+{
+    long pagesize = getauxval(AT_PAGESZ);
+    char *map = mmap(NULL, 2 * pagesize, PROT_READ | PROT_WRITE,
+                     MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    struct sock_filter *insn;
+    int fd = socket(AF_UNIX, SOCK_DGRAM, 0);
+
+    assert(map != MAP_FAILED);
+    assert(fd >= 0);
+    assert(mprotect(map + pagesize, pagesize, PROT_NONE) == 0);
+
+    /* The array has room for a single instruction. */
+    insn = (struct sock_filter *)(map + pagesize - sizeof(*insn));
+    *insn = (struct sock_filter){ .code = BPF_RET | BPF_K, .k = 0xffff };
+
+    errno = 0;
+    assert(attach(fd, insn, 1) == 0);
+
+    /* Claiming more instructions than the array holds fails. */
+    errno = 0;
+    assert(attach(fd, insn, 2) == -1 && errno == EFAULT);
+    errno = 0;
+    assert(attach(fd, insn, 64) == -1 && errno == EFAULT);
+
+    return EXIT_SUCCESS;
+}
-- 
2.47.3


