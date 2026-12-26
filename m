Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B36606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=u3LeCzej
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTth-00028h-Io; Sat, 26 Dec 2026 10:41:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTtc-00025I-0r; Sat, 26 Dec 2026 10:41:24 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTta-0007rp-3U; Sat, 26 Dec 2026 10:41:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=cSAXl0+xuAhjr2dD1iksAEg5au3LC4m/Cr+NODGQxqw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=u3LeCzejWOFuIrKRGnDkW99XvZArPlBxqscCuKuX0fIWVQFpK2yZwZHb8A48C1FrM
 iX/buYfXVDyr+l6XXRlUDP8xilS+3hh7H8IC3uLoS61CHZ9/0jy8a7D5XS6N61c99s
 WiZQmgvci0zwPvdrnj9u1lGZ6C0e1/qw/+mVO1MCjRstZPxaAAvJcpPAXpVMMEfSdD
 3LSoGGq1vbmTFVwVbBADOz8EzAkmBtbUnojxKqxHXG7jH7bKFs0mVnotsowMXsf7N5
 HcgDj8xyQT89AScDPxPshKnPttmewasw6twq8YK5+9DkTNgjdYL4FwKIB76b5zsKD2
 1g6tum10woGQA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4979F1F63E2;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 473CD4802C9;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id EC834107B03; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 87/97] linux-user: lock msgsz bytes of the message in
 msgsnd
Date: Sat, 26 Dec 2026 18:38:35 +0300
Message-ID: <20261226153849.1140905-31-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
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

do_msgsnd() locks the target struct msgbuf with lock_user_struct(), which
covers the mtype only, and then copies msgsz bytes out of the text that
follows it.  When the text crosses into an unmapped page the copy reads
past the locked region and QEMU dies with an internal SIGSEGV.

Lock sizeof(abi_long) + msgsz bytes with lock_user(), the range the
kernel reads in load_msg().

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 4e464e0a52ec1c6426b970d8e34c366cc639ec02)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 7856d815d1b..02421400c57 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4357,11 +4357,13 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
         return -TARGET_EINVAL;
     }
 
-    if (!lock_user_struct(VERIFY_READ, target_mb, msgp, 0))
+    target_mb = lock_user(VERIFY_READ, msgp, sizeof(abi_long) + msgsz, 1);
+    if (!target_mb) {
         return -TARGET_EFAULT;
+    }
     host_mb = g_try_malloc(msgsz + sizeof(long));
     if (!host_mb) {
-        unlock_user_struct(target_mb, msgp, 0);
+        unlock_user(target_mb, msgp, 0);
         return -TARGET_ENOMEM;
     }
     host_mb->mtype = (abi_long) tswapal(target_mb->mtype);
@@ -4382,7 +4384,7 @@ static inline abi_long do_msgsnd(int msqid, abi_long msgp,
     }
 #endif
     g_free(host_mb);
-    unlock_user_struct(target_mb, msgp, 0);
+    unlock_user(target_mb, msgp, 0);
 
     return ret;
 }
diff --git a/tests/tcg/multiarch/linux/linux-msgsnd-range.c b/tests/tcg/multiarch/linux/linux-msgsnd-range.c
new file mode 100644
index 00000000000..498b79ad0fa
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-msgsnd-range.c
@@ -0,0 +1,68 @@
+/*
+ * msgsnd() must read exactly the message the caller describes.
+ *
+ * The kernel fetches the message type and then msgsz bytes of text, so
+ * the part of the buffer that has to be readable is sizeof(long) + msgsz
+ * bytes.  Place the buffer right in front of an unreadable page: a text
+ * that runs into it is EFAULT, and a message that ends exactly at the
+ * boundary is sent.  This holds for any msgsz, including 0, where only
+ * the message type is read.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/mman.h>
+#include <sys/msg.h>
+#include <unistd.h>
+
+#define TEXT_LEN 16
+
+/* A multiple of any page size, so the boundary is a page boundary. */
+#define REGION_SIZE (1024 * 1024)
+
+/* Put a message with @avail readable text bytes at the end of the region. */
+static long send_at_end(int q, char *end, size_t avail, size_t msgsz)
+{
+    long mtype = 1;
+    char *buf = end - sizeof(long) - avail;
+
+    memcpy(buf, &mtype, sizeof(mtype));
+    memset(buf + sizeof(long), 'x', avail);
+    errno = 0;
+    return msgsnd(q, buf, msgsz, IPC_NOWAIT);
+}
+
+int main(void)
+{
+    char *map = mmap(NULL, 2 * REGION_SIZE, PROT_READ | PROT_WRITE,
+                     MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    char *end = map + REGION_SIZE;
+    int q;
+
+    assert(map != MAP_FAILED);
+    assert(mprotect(end, REGION_SIZE, PROT_NONE) == 0);
+
+    q = msgget(IPC_PRIVATE, 0600);
+    if (q < 0) {
+        /* SysV IPC is not available here. */
+        return EXIT_SUCCESS;
+    }
+
+    /* The whole text is readable. */
+    assert(send_at_end(q, end, TEXT_LEN, TEXT_LEN) == 0);
+
+    /* The text runs into the unreadable page. */
+    assert(send_at_end(q, end, TEXT_LEN, TEXT_LEN * 4) == -1);
+    assert(errno == EFAULT);
+
+    /* An empty text needs only the message type to be readable. */
+    assert(send_at_end(q, end, 0, 0) == 0);
+
+    msgctl(q, IPC_RMID, NULL);
+    return EXIT_SUCCESS;
+}
-- 
2.47.3


