Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC007606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=jlUIUbA+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTw0-0006ch-7O; Sat, 26 Dec 2026 10:43:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvO-00063R-Pw; Sat, 26 Dec 2026 10:43:15 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvM-0004mE-UI; Sat, 26 Dec 2026 10:43:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=6k5VsZ1aP6KbQsL4jo11WJgI81KTyanBw7Xsg05ef58=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=jlUIUbA+8uOokFsdzPid1iRxeK12UvBsRtQKvG0ipYGapyLMFUiLhsK5a/8/6cR8z
 nHYVAeD8hByx0Z5NADiKDvTX9dInvZutU8qSBXUb3Y/8JYuGhgXS8dYv5wnMtexQub
 y2+vY2TGcmfmoxSw9NpQo2tZQHI8tJnig4gHX4BMNaICl2zmtVYjFzaCsLZ5DsD2es
 r2IA70jd3YAb0Of8XTgSgUQxZ28xCPQp4S4j2JvM5qPFF5TPCQW1N+vSkcQOXkDInb
 DSqOYaMiSHwkaJ1eEGPtckxmkl+eY8JQ8Xpk1FjV7QxTAyZNDdOMUaL+Mmv7dqI5JL
 INBEahjDZYoJQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 691081F63EF;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 66D154802D0;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 0B3C1107B11; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 93/97] linux-user: add SEM_STAT_ANY,
 MSG_STAT_ANY and SHM_STAT_ANY
Date: Sat, 26 Dec 2026 18:38:41 +0300
Message-ID: <20261226153849.1140905-37-mjt@tls.msk.ru>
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

semctl(), msgctl() and shmctl() have no case for the *_STAT_ANY commands
added in Linux 4.17, so they fall through to the default and return
EINVAL without calling the host.  These commands fill the same buffer as
IPC_STAT and *_STAT.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 63f2c41d93f4578f712d89c7c02de342366c1cdc)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 9062abecb75..cabbf24fb20 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4100,6 +4100,7 @@ static inline abi_long do_semctl(int semid, int semnum, int cmd,
 	case IPC_STAT:
 	case IPC_SET:
 	case SEM_STAT:
+       case SEM_STAT_ANY:
             err = target_to_host_semid_ds(&dsarg, target_su.buf);
             if (err)
                 return err;
@@ -4321,6 +4322,7 @@ static inline abi_long do_msgctl(int msgid, int cmd, abi_long ptr)
     case IPC_STAT:
     case IPC_SET:
     case MSG_STAT:
+    case MSG_STAT_ANY:
         if (target_to_host_msqid_ds(&dsarg,ptr))
             return -TARGET_EFAULT;
         ret = get_errno(msgctl(msgid, cmd, &dsarg));
@@ -4558,6 +4560,7 @@ static inline abi_long do_shmctl(int shmid, int cmd, abi_long buf)
     case IPC_STAT:
     case IPC_SET:
     case SHM_STAT:
+    case SHM_STAT_ANY:
         if (target_to_host_shmid_ds(&dsarg, buf))
             return -TARGET_EFAULT;
         ret = get_errno(shmctl(shmid, cmd, &dsarg));
diff --git a/tests/tcg/multiarch/linux/linux-sysv-stat-any.c b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
new file mode 100644
index 00000000000..487634e70b9
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
@@ -0,0 +1,124 @@
+/*
+ * Test SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+#include <sys/sem.h>
+#include <sys/shm.h>
+
+#ifndef SEM_STAT_ANY
+#define SEM_STAT_ANY 20
+#endif
+#ifndef MSG_STAT_ANY
+#define MSG_STAT_ANY 13
+#endif
+#ifndef SHM_STAT_ANY
+#define SHM_STAT_ANY 15
+#endif
+
+union sem_arg {
+    int val;
+    struct semid_ds *buf;
+    unsigned short *array;
+};
+
+typedef int (*ctl_fn)(int idx, int cmd, void *buf);
+
+static int sem_ctl(int idx, int cmd, void *buf)
+{
+    union sem_arg arg = { .buf = buf };
+
+    return semctl(idx, 0, cmd, arg);
+}
+
+static int msg_ctl(int idx, int cmd, void *buf)
+{
+    return msgctl(idx, cmd, buf);
+}
+
+static int shm_ctl(int idx, int cmd, void *buf)
+{
+    return shmctl(idx, cmd, buf);
+}
+
+static const struct {
+    ctl_fn ctl;
+    int info, stat, stat_any;
+    size_t size;
+} kinds[] = {
+    { sem_ctl, SEM_INFO, SEM_STAT, SEM_STAT_ANY, sizeof(struct semid_ds) },
+    { msg_ctl, MSG_INFO, MSG_STAT, MSG_STAT_ANY, sizeof(struct msqid_ds) },
+    { shm_ctl, SHM_INFO, SHM_STAT, SHM_STAT_ANY, sizeof(struct shmid_ds) },
+};
+
+/* Find the index of @id by trying every index up to the highest in use. */
+static int find(int kind, int id, int cmd, void *ds)
+{
+    union {
+        struct seminfo s;
+        struct msginfo m;
+        struct shm_info h;
+    } info;
+    int i, max;
+
+    max = kinds[kind].ctl(0, kinds[kind].info, &info);
+    assert(max >= 0);
+    for (i = 0; i <= max; i++) {
+        if (kinds[kind].ctl(i, cmd, ds) == id) {
+            return i;
+        }
+    }
+    return -1;
+}
+
+/*
+ * Room for any of the structures, aligned as they need: QEMU reads the
+ * guest buffer through its own structure type.
+ */
+union ds {
+    struct semid_ds s;
+    struct msqid_ds m;
+    struct shmid_ds h;
+    char pad[512];
+};
+
+static void test(int mode)
+{
+    int ids[3], kind, idx;
+    union ds ds[3], ds2;
+
+    ids[0] = semget(IPC_PRIVATE, 1, IPC_CREAT | mode);
+    ids[1] = msgget(IPC_PRIVATE, IPC_CREAT | mode);
+    ids[2] = shmget(IPC_PRIVATE, 4096, IPC_CREAT | mode);
+    assert(ids[0] != -1 && ids[1] != -1 && ids[2] != -1);
+
+    for (kind = 0; kind < 3; kind++) {
+        assert(kinds[kind].size <= sizeof(ds2));
+        /* *_STAT_ANY finds the object even when its mode denies access. */
+        memset(&ds[kind], 0xa5, sizeof(ds[kind]));
+        idx = find(kind, ids[kind], kinds[kind].stat_any, &ds[kind]);
+        assert(idx != -1);
+        if (mode) {
+            /* With read permission, *_STAT_ANY matches *_STAT. */
+            memset(&ds2, 0xa5, sizeof(ds2));
+            assert(find(kind, ids[kind], kinds[kind].stat, &ds2) == idx);
+            assert(memcmp(&ds[kind], &ds2, kinds[kind].size) == 0);
+        }
+    }
+
+    assert(semctl(ids[0], 0, IPC_RMID) == 0);
+    assert(msgctl(ids[1], IPC_RMID, NULL) == 0);
+    assert(shmctl(ids[2], IPC_RMID, NULL) == 0);
+}
+
+int main(void)
+{
+    test(0);
+    test(0600);
+    return EXIT_SUCCESS;
+}
-- 
2.47.3


