Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8A8606A320
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=ReAqgope
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTub-0003pr-1y; Sat, 26 Dec 2026 10:42:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuT-0003bM-9Z; Sat, 26 Dec 2026 10:42:17 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTuR-0004Vx-0T; Sat, 26 Dec 2026 10:42:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=NGkX526CSDNCEJf9fOWpmtN5Um64McXMf3Tm5BNLFTs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ReAqgopeMNhNFvtAZRbT/qzn3oT1wMSMsRvhxpwYaBXBPUUf1dvS3WvuMvEmRBtyq
 X5mGG4pRvRmcN0LFeBKH8em4atCTA59+m1T9tAJOyXxVtVCu2Wehg3G3Mz/1CO8mYe
 B2pMelV7aVb7cx2Z1oFpsWET0SwA4jm8nZZyFY3XsJusA+5OclSZiZ7R56KnVRugCy
 UCHvZJg/hw7jKPblXER/7BqU6c0Xmx/6xOIbHpUVgmbL9L50WWdmjjcxwCv7y9YdQZ
 xnWaDDEO4jHsnhHcQKDgJ11mD3YdWuHbH4BpYIj84eTrdvOeBYEmdNGeBO4JRE79mh
 2K1U2fnkxMnuw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 3C2C31F63DC;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3A0A84802C6;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id E2D53107AFD; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 84/97] linux-user: return the timeout from
 getsockopt(SO_RCVTIMEO, SO_SNDTIMEO)
Date: Sat, 26 Dec 2026 18:38:32 +0300
Message-ID: <20261226153849.1140905-28-mjt@tls.msk.ru>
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

do_getsockopt()'s get_timeout: label zeroes the length it hands back as
soon as the destination address is non-NULL:

    /* special case: destination address is NULL, return 0 */
    if (optval_addr) {
        len = 0;
    }

The condition is inverted, so an ordinary getsockopt(SO_RCVTIMEO) call
succeeds with optlen 0 and leaves the caller's timeval untouched.  Drop
the block: the host getsockopt() has already produced the timeval and
the length that goes with it.

Fixes: 08dc3e240fc0 ("linux-user: Allow getsockopt() with NULL optval address")
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit c49e2aa44a0e41d019824457fd28fc35d244c170)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index ec5302ffa52..b02375b9d29 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2651,10 +2651,6 @@ get_timeout:
             if (ret < 0) {
                 return ret;
             }
-            /* special case: destination address is NULL, return 0 */
-            if (optval_addr) {
-                len = 0;
-            }
             if (len == sizeof(struct target__kernel_sock_timeval)) {
                 if (copy_to_user_timeval64(optval_addr, &tv)) {
                     return -TARGET_EFAULT;
diff --git a/tests/tcg/multiarch/linux/linux-null-buffer.c b/tests/tcg/multiarch/linux/linux-null-buffer.c
index b099803c574..75c4623ab50 100644
--- a/tests/tcg/multiarch/linux/linux-null-buffer.c
+++ b/tests/tcg/multiarch/linux/linux-null-buffer.c
@@ -11,6 +11,9 @@
  * and copies the result out itself, so it would follow the NULL pointer
  * before the kernel's answer could be seen.
  *
+ * getsockopt() of a timeout option follows the same rule: a NULL buffer
+ * with a zero length succeeds, one with room for a timeval is EFAULT.
+ *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
 #define _GNU_SOURCE
@@ -18,6 +21,7 @@
 #include <errno.h>
 #include <stdlib.h>
 #include <sys/random.h>
+#include <sys/socket.h>
 #include <sys/syscall.h>
 #include <sys/sysinfo.h>
 #include <sys/time.h>
@@ -28,6 +32,8 @@ int main(void)
     char buf[8];
     struct itimerval it;
     struct sysinfo si;
+    int fds[2];
+    socklen_t len;
 
     /* A zero-length request is not rejected for a NULL buffer. */
     errno = 0;
@@ -39,6 +45,17 @@ int main(void)
     errno = 0;
     assert(syscall(SYS_getitimer, ITIMER_REAL, NULL) == -1 && errno == EFAULT);
 
+    assert(socketpair(AF_UNIX, SOCK_STREAM, 0, fds) == 0);
+    len = 0;
+    assert(syscall(SYS_getsockopt, fds[0], SOL_SOCKET, SO_RCVTIMEO,
+                   NULL, &len) == 0);
+    len = sizeof(struct timeval);
+    errno = 0;
+    assert(syscall(SYS_getsockopt, fds[0], SOL_SOCKET, SO_RCVTIMEO,
+                   NULL, &len) == -1 && errno == EFAULT);
+    close(fds[0]);
+    close(fds[1]);
+
     /* The ordinary calls still work. */
     assert(getrandom(buf, sizeof(buf), 0) == sizeof(buf));
     assert(sysinfo(&si) == 0);
diff --git a/tests/tcg/multiarch/linux/linux-test.c b/tests/tcg/multiarch/linux/linux-test.c
index 0fa3165602f..5eec3111a3a 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -295,6 +295,7 @@ static void test_socket(void)
     int server_fd, client_fd, fd, pid, ret, val;
     struct sockaddr_in sockaddr;
     struct sockaddr_in server_addr;
+    struct timeval tv;
     socklen_t len, socklen;
     uint16_t server_port;
     char buf[512];
@@ -312,6 +313,24 @@ static void test_socket(void)
     if (val != SOCK_STREAM)
         error("getsockopt");
 
+    /*
+     * A receive timeout must read back as it was set.  Use a separate
+     * socket, as accept() on server_fd would honour the timeout, and a
+     * whole number of seconds, as the kernel rounds the microseconds to
+     * jiffies.
+     */
+    fd = chk_error(socket(PF_INET, SOCK_STREAM, 0));
+    tv.tv_sec = 2;
+    tv.tv_usec = 0;
+    chk_error(setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)));
+    memset(&tv, 0, sizeof(tv));
+    len = sizeof(tv);
+    chk_error(getsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, &len));
+    if (len != sizeof(tv) || tv.tv_sec != 2 || tv.tv_usec != 0) {
+        error("getsockopt SO_RCVTIMEO");
+    }
+    chk_error(close(fd));
+
     pid = chk_error(fork());
     if (pid == 0) {
         client_fd = client_socket(server_port);
-- 
2.47.3


