Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DE3606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=AXNJWChc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTuj-0004Lp-KR; Sat, 26 Dec 2026 10:42:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuW-0003mf-Md; Sat, 26 Dec 2026 10:42:21 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuU-0008GE-Pu; Sat, 26 Dec 2026 10:42:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=3VX+ZSQNYsjtiFO0QHC0R2MYF5143SHYddKyI3Qy4Zk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AXNJWChcpbKuUBWvHjOM2m8sGmJmKSa5CK3Nhy1Ola7SqdfKeejly30FMFkeIj/lV
 jPbpkWqkmJbGY3ywJ4NYavsA10K7TVoRMrs/Ve0+iGdBkAyOgVhBUf2ITV+VqsTU62
 bsM20eCcps0B0FBawqYP2ukdG+E3o2AXsKZf63vVbBIl+PaQq9JG4sRe2RT3acD9r0
 mMi+naGJsJf3DL5onOFoG3UCRowd35l9BF/9YujCjC+E3U8kKl3SxQhfa7oRCfc42v
 eOO1R7KmjuplCae0RG2X9fNlCtcWaTbvV1lVlBMxnraImI9Ho5Tzd6I6LCSCKsJf/q
 6OTgUVJThtz2w==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 326121F6435;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 2FDEF4802FE;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 7B86B107B61; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 89/92] linux-user: convert si_signo in
 target_to_host_siginfo()
Date: Sat, 26 Dec 2026 18:38:15 +0300
Message-ID: <20261226153825.1140725-37-mjt@tls.msk.ru>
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

pidfd_send_signal() converts the signal argument but
target_to_host_siginfo() copies the guest's si_signo as is.  On targets
whose signal numbers differ from the host's (RT signals, MIPS) the
kernel finds sig != si_signo and fails with EINVAL before delivering the
signal.

Convert si_signo in target_to_host_siginfo().  rt_sigqueueinfo() and
rt_tgsigqueueinfo() are unaffected: the kernel overwrites si_signo for
them.

Fixes: cc054c6f139c ("linux-user: Add pidfd_open(), pidfd_send_signal() and pidfd_getfd() syscalls")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit ca7b7030b37726c3e28f6ed57ae5e29a29c8522a)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/signal.c b/linux-user/signal.c
index c68b4e6c208..5eb7eaef36c 100644
--- a/linux-user/signal.c
+++ b/linux-user/signal.c
@@ -486,12 +486,16 @@ void host_to_target_siginfo(target_siginfo_t *tinfo, const siginfo_t *info)
 /* XXX: find a solution for 64 bit (additional malloced data is needed) */
 void target_to_host_siginfo(siginfo_t *info, const target_siginfo_t *tinfo)
 {
-    /* This conversion is used only for the rt_sigqueueinfo syscall,
-     * and so we know that the _rt fields are the valid ones.
+    /*
+     * This conversion is used for the rt_sigqueueinfo, rt_tgsigqueueinfo
+     * and pidfd_send_signal syscalls, and so we know that the _rt fields
+     * are the valid ones.  The first two let the kernel overwrite si_signo,
+     * but pidfd_send_signal requires it to match the signal argument.
      */
     abi_ulong sival_ptr;
 
     __get_user(info->si_signo, &tinfo->si_signo);
+    info->si_signo = target_to_host_signal(info->si_signo);
     __get_user(info->si_errno, &tinfo->si_errno);
     __get_user(info->si_code, &tinfo->si_code);
     __get_user(info->si_pid, &tinfo->_sifields._rt._pid);
diff --git a/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c b/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c
new file mode 100644
index 00000000000..4a317f8c4d0
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-pidfd-siginfo.c
@@ -0,0 +1,80 @@
+/*
+ * pidfd_send_signal() with a siginfo must accept the guest signal numbers.
+ *
+ * The kernel rejects the call with EINVAL unless si_signo matches the signal
+ * number, so the siginfo has to carry the host number of a signal that QEMU
+ * renumbers, such as SIGRTMIN, just like the signal argument does.  A
+ * si_signo that differs from the signal must still be rejected.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <signal.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#if defined(SYS_pidfd_open) && defined(SYS_pidfd_send_signal)
+
+static int send_signal(int pidfd, int sig, int si_signo)
+{
+    siginfo_t si;
+
+    memset(&si, 0, sizeof(si));
+    si.si_signo = si_signo;
+    si.si_code = SI_QUEUE;
+    si.si_value.sival_int = 42;
+    return syscall(SYS_pidfd_send_signal, pidfd, sig, &si, 0);
+}
+
+static void check_delivery(int pidfd, int sig)
+{
+    sigset_t set;
+    siginfo_t si;
+    struct timespec none = { 0, 0 };
+
+    sigemptyset(&set);
+    sigaddset(&set, sig);
+    assert(sigprocmask(SIG_BLOCK, &set, NULL) == 0);
+
+    assert(send_signal(pidfd, sig, sig) == 0);
+
+    /* The signal is already pending, so no time needs to pass. */
+    memset(&si, 0, sizeof(si));
+    assert(sigtimedwait(&set, &si, &none) == sig);
+    assert(si.si_signo == sig);
+    assert(si.si_code == SI_QUEUE);
+    assert(si.si_value.sival_int == 42);
+}
+
+int main(void)
+{
+    int pidfd = syscall(SYS_pidfd_open, getpid(), 0);
+
+    if (pidfd < 0) {
+        /* Too old a kernel, or pidfds are not available. */
+        printf("pidfd_open: %s, skipping\n", strerror(errno));
+        return 0;
+    }
+
+    check_delivery(pidfd, SIGUSR1);
+    check_delivery(pidfd, SIGRTMIN);
+
+    /* A siginfo that names another signal is still an error. */
+    errno = 0;
+    assert(send_signal(pidfd, SIGUSR1, SIGUSR2) == -1 && errno == EINVAL);
+    return 0;
+}
+
+#else
+
+int main(void)
+{
+    return 0;
+}
+
+#endif
-- 
2.47.3


