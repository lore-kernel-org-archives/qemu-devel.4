Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3625606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=vimVDUBR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTug-00049m-Cz; Sat, 26 Dec 2026 10:42:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuY-0003rQ-UE; Sat, 26 Dec 2026 10:42:24 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuX-0000Bp-2G; Sat, 26 Dec 2026 10:42:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=QyQMDsBKZLTejbyfE9g5+o71hvfY8fd9prtJwffl7q0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=vimVDUBRX2gusMpogI3KDUv4txV5vEIlcT4UZNQ2eD2K+5KJzW+Xkna3lJ5l6VQSw
 PoLTC7kUslNZYnVge20lKCfDUULoYVGP8ch/FQH3+Y9UYdYgQzI3DeWV15/rTpR1/3
 eHjcRM1qQvMWbp7PEVqw/Xk+XKpp9udhff4zRP045Xs6KgeLid0LyJtw+6sqa1y/Vo
 S/QLxvvdt2L8v9TF719f8EuQl5StN1btYBxFrLffYEhvmXWEJs5KOoNSqsvWWlEKJ9
 MXd7Fg1CjrTYbu8HEx1WF/VrIQ3ZIuhbFSTokjGjeCKE6dAi6xH05uDNqnrU9kVioE
 Uv3hDqCQehJcw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 367F31F6437;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 343DB4802FF;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 7F190107B63; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 90/92] linux-user: align target_time64_t like a pair
 of longs
Date: Sat, 26 Dec 2026 18:38:16 +0300
Message-ID: <20261226153825.1140725-38-mjt@tls.msk.ru>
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

target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
differ by four bytes, so everything after target_ipc_perm -- qnum,
cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
silently drops msg_qbytes.

Give target_time64_t the alignment of abi_ulong.  Where the long is
64-bit nothing changes.

Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big endian architectures")
Fixes: dc6fd6425ea1 in 10.0.x (v10.0.13)
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 5b583977bdf7a98c9300d5df57b0107111692b72)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 1dc47fb1672..496649fc254 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4225,7 +4225,12 @@ static inline abi_long do_semtimedop(int semid,
 }
 #endif
 
-#define target_time64_t         abi_ullong
+/*
+ * On a 32-bit target the kernel's msqid64_ds stores each timestamp as
+ * a pair of unsigned longs, so it is aligned like abi_ulong, not like
+ * abi_ullong.
+ */
+typedef uint64_t target_time64_t __attribute__((aligned(ABI_LONG_ALIGNMENT)));
 #define target_swap_time64(x)   tswap64(x)
 
 struct target_msqid_ds
diff --git a/tests/tcg/multiarch/linux/linux-test.c b/tests/tcg/multiarch/linux/linux-test.c
index 572567d71b9..f376072f478 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -40,6 +40,7 @@
 #include <dirent.h>
 #include <setjmp.h>
 #include <sys/shm.h>
+#include <sys/msg.h>
 #include <assert.h>
 
 #define STACK_SIZE 16384
@@ -554,6 +555,43 @@ static void test_shm(void)
     chk_error(shmdt(ptr));
 }
 
+static void test_msg(void)
+{
+    struct {
+        long mtype;
+        char mtext[4];
+    } buf = { 1, "abc" };
+    struct msqid_ds ds;
+    unsigned long qbytes;
+    int msqid;
+
+    msqid = chk_error(msgget(IPC_PRIVATE, IPC_CREAT | 0600));
+
+    chk_error(msgsnd(msqid, &buf, 3, 0));
+
+    /* Every field after the times must be at the offset the kernel uses. */
+    memset(&ds, 0, sizeof(ds));
+    chk_error(msgctl(msqid, IPC_STAT, &ds));
+    if (ds.msg_qnum != 1 || ds.msg_cbytes != 3 || ds.msg_lspid != getpid()) {
+        error("msgctl(IPC_STAT) qnum=%lu cbytes=%lu lspid=%d",
+              (unsigned long)ds.msg_qnum, (unsigned long)ds.msg_cbytes,
+              (int)ds.msg_lspid);
+    }
+
+    /* msg_qbytes must reach the kernel in IPC_SET. */
+    qbytes = ds.msg_qbytes;
+    ds.msg_qbytes = qbytes / 2;
+    chk_error(msgctl(msqid, IPC_SET, &ds));
+    memset(&ds, 0, sizeof(ds));
+    chk_error(msgctl(msqid, IPC_STAT, &ds));
+    if (ds.msg_qbytes != qbytes / 2) {
+        error("msgctl(IPC_SET) msg_qbytes=%lu, expected %lu",
+              (unsigned long)ds.msg_qbytes, qbytes / 2);
+    }
+
+    chk_error(msgctl(msqid, IPC_RMID, NULL));
+}
+
 int main(int argc, char **argv)
 {
     test_file();
@@ -569,5 +607,6 @@ int main(int argc, char **argv)
 
     test_signal();
     test_shm();
+    test_msg();
     return 0;
 }
-- 
2.47.3


