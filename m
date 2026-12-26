Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61165606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=xCHe1vOv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTwl-0000pT-82; Sat, 26 Dec 2026 10:44:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwM-0000TF-Ck; Sat, 26 Dec 2026 10:44:15 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwK-0002i5-JE; Sat, 26 Dec 2026 10:44:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=CAUEPXsu5R4uLnjNTOiNse14bMsGdBrWNQimMU7LORs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=xCHe1vOvvdAqoQVgZYfq4w3f0LDwdMt2tq3glcuthvnMlgpK/Gvq4AUESQjOkrnaM
 DEoFAOZDryjLgak84r7WXm+ytxoFovOy4jzzFUFSt0hN67nm7t0dcdMMhkNKo5BnN/
 I9VYWmmtjh+9Kx9r28mK9lYyK198F5Dsr9YIqeJ/K9hRbXvS0MiOG2HgYgalhZRlBn
 ixW2xpU1oITTOcm1UzdCYoa6Lc7Xp4t2nScJ3KuvldTXJVJqOQlSlhV1o6qEWPwmOZ
 eXlwVOE+4XyWmV+lk8x+sbLme7ne8zTECOULaJBilpS8coQw0Cj3egGqu0uyRl48dz
 qyk/SYjmRw2ng==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 28C901F6431;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 264164802FC;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 7513A107B5D; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 87/92] linux-user: do not write mtype when msgrcv
 fails
Date: Sat, 26 Dec 2026 18:38:13 +0300
Message-ID: <20261226153825.1140725-35-mjt@tls.msk.ru>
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

do_msgrcv() stores host_mb->mtype into the guest's buffer unconditionally,
so a failed call (EINVAL, E2BIG, ENOMSG, ...) still overwrites the mtype
field the caller set up, with whatever the uninitialised host buffer
holds.

Write the mtype only when the host call returned a message, as bsd-user
already does.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit e7ac9cf0354beae56c0533adea7416e98e9944ff)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index b35174b870f..e73c7320737 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4450,7 +4450,9 @@ static inline abi_long do_msgrcv(int msqid, abi_long msgp,
         unlock_user(target_mtext, target_mtext_addr, ret);
     }
 
-    target_mb->mtype = tswapal(host_mb->mtype);
+    if (!is_error(ret)) {
+        target_mb->mtype = tswapal(host_mb->mtype);
+    }
 
 end:
     if (target_mb)
diff --git a/tests/tcg/multiarch/linux/linux-msgrcv.c b/tests/tcg/multiarch/linux/linux-msgrcv.c
new file mode 100644
index 00000000000..73ccbe23c0e
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-msgrcv.c
@@ -0,0 +1,79 @@
+/*
+ * A failed msgrcv() must leave the message type in the guest buffer alone,
+ * and a successful one must fill it in.
+ *
+ * The buffer starts with a marker in mtype.  If msgrcv() fails, the kernel
+ * never touches the user buffer, so the marker has to survive; copying
+ * back whatever the emulator's host-side buffer holds would show up here.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include <assert.h>
+#include <errno.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/msg.h>
+
+#define MARKER 0x1234
+
+struct msg {
+    long mtype;
+    char mtext[16];
+};
+
+static void init(struct msg *m)
+{
+    memset(m, 0, sizeof(*m));
+    m->mtype = MARKER;
+}
+
+int main(void)
+{
+    struct msg m;
+    int id = msgget(IPC_PRIVATE, IPC_CREAT | 0600);
+
+    assert(id >= 0);
+
+    /* Empty queue. */
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);
+    assert(errno == ENOMSG);
+    assert(m.mtype == MARKER);
+
+    /* Message too long for the buffer, without MSG_NOERROR. */
+    m.mtype = 7;
+    strcpy(m.mtext, "hello");
+    assert(msgsnd(id, &m, sizeof("hello"), 0) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, 2, 0, IPC_NOWAIT) == -1);
+    assert(errno == E2BIG);
+    assert(m.mtype == MARKER);
+
+    /* No message of the requested type. */
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 8, IPC_NOWAIT) == -1);
+    assert(errno == ENOMSG);
+    assert(m.mtype == MARKER);
+
+    /* A truncated message succeeds and reports its type. */
+    init(&m);
+    assert(msgrcv(id, &m, 2, 0, IPC_NOWAIT | MSG_NOERROR) == 2);
+    assert(m.mtype == 7);
+    assert(memcmp(m.mtext, "he", 2) == 0);
+
+    /* So does an empty one. */
+    m.mtype = 9;
+    assert(msgsnd(id, &m, 0, 0) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == 0);
+    assert(m.mtype == 9);
+
+    /* Removed queue. */
+    assert(msgctl(id, IPC_RMID, NULL) == 0);
+    init(&m);
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);
+    assert(errno == EIDRM || errno == EINVAL);
+    assert(m.mtype == MARKER);
+
+    return 0;
+}
-- 
2.47.3


