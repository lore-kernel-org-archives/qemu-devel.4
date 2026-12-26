Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2356606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=VYljs8iT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTw6-0007Pj-Lq; Sat, 26 Dec 2026 10:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvv-0006VJ-Js; Sat, 26 Dec 2026 10:43:49 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvs-0001jj-Vu; Sat, 26 Dec 2026 10:43:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=mDgUPpy7b5gCMXpTYBoJdh8XWKQ8cKE7ARvWSYgBdQs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VYljs8iTCN1v9jcOOYfRWRHmUniO4Ndpl51aptQ5xXZU3PPr06VevGAqjxx17hSZI
 8jtMSxv85NhbVehUxsJz3AAsBl3M2N/TsAYm6Iu25TWLAuhDtvzsWPf170LqT76T9K
 1a8uHq4/DBnG6tTxN/uHY/9HxCOnoFbmMTfe8tR7ZcQWsc12V8eV4MAP6Sd8f8W7HC
 dfPnquA6M9Y42A4ua2JBReCwKfiy8gxfj0LjPRMYI5WUt1qAf6x2FW15Ffj7Un/Vlb
 Smn1cymZqAxeWfiLkppcXdwS7Xlb93ElDm+nCB1YKrCyYPnjIMy5G4j8khskho1L5m
 KbtgnMU+CbVfA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 7B0F31F63F7;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 78B924802D4;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 1174C107B19; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 95/97] linux-user: align target_time64_t like a pair
 of longs
Date: Sat, 26 Dec 2026 18:38:43 +0300
Message-ID: <20261226153849.1140905-39-mjt@tls.msk.ru>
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

target_time64_t is abi_ullong, so it is 8-byte aligned on every target.
The kernel's 32-bit msqid_ds lays the timestamps out as pairs of 32-bit
longs, aligned like abi_ulong.  On arm, mips and mipsel the two views
differ by four bytes, so everything after target_ipc_perm -- qnum,
cbytes, lspid -- shifts: IPC_STAT reports the wrong fields and IPC_SET
silently drops msg_qbytes.

Give target_time64_t the alignment of abi_ulong.  Where the long is
64-bit nothing changes.

Fixes: 9e3df3019d21 ("linux-user: Fix msqid_ds struct wrt 32-bit big endian architectures")
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 5b583977bdf7a98c9300d5df57b0107111692b72)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index cabbf24fb20..0cd82a206f9 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4221,7 +4221,12 @@ static inline abi_long do_semtimedop(int semid,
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
index 5eec3111a3a..7588ba8819a 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -41,6 +41,7 @@
 #include <dirent.h>
 #include <setjmp.h>
 #include <sys/shm.h>
+#include <sys/msg.h>
 #include <assert.h>
 
 #define STACK_SIZE 16384
@@ -555,6 +556,43 @@ static void test_shm(void)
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
@@ -570,5 +608,6 @@ int main(int argc, char **argv)
 
     test_signal();
     test_shm();
+    test_msg();
     return 0;
 }
-- 
2.47.3


