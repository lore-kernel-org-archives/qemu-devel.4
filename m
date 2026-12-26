Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F925606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=nRHi4cNG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1X-0000GT-8G; Sat, 26 Dec 2026 10:49:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0B-0007FF-21; Sat, 26 Dec 2026 10:48:21 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU06-00028K-CM; Sat, 26 Dec 2026 10:48:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=R2kEPj1PvpbYG1NTyc+ATNGu5Rs9g9AZElgnzjMBj6Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nRHi4cNGi91FzB5dKQMVuU+j729eVGB7jB8FEEcQpJoA3AZklH5tBGqpxjZ49WwNO
 2IKqW29nujViIr+9jRh3M1PqR8Vkrn9VPV9hnBmWugmkzvzgj4W6zB/ul1c0WQEEfS
 2RoKi6/GmHnYbOp6nrpo/smG6y0ErBmfIqDDdYs7hw0zttKPJuqydUSdQxwXHr/Hn2
 uqmqZMXAtLEV5Xne99eXBHl3Sd0VZat++G2oAku7xpU1jIZ7tlnlMLDh+Cr/NH5qB0
 eOi6UuGkEwo+6mgAuGWlAqehLBbqxnIYNbn+3r9/ZqTCUnNtlBlw/rVuvWQ29eO4V/
 89vw+yaoDW+zw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 03EC91F6421;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 016CF4802F4;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 5B768107B4D; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 79/92] linux-user: return the timeout from
 getsockopt(SO_RCVTIMEO, SO_SNDTIMEO)
Date: Sat, 26 Dec 2026 18:38:05 +0300
Message-ID: <20261226153825.1140725-27-mjt@tls.msk.ru>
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
Fixes: b76d44e9775e in 10.0.x series (v10.0.10)
Cc: qemu-stable@nongnu.org
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit c49e2aa44a0e41d019824457fd28fc35d244c170)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index ed98a91577d..b5469276328 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2655,10 +2655,6 @@ get_timeout:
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
index bf6e0fda262..572567d71b9 100644
--- a/tests/tcg/multiarch/linux/linux-test.c
+++ b/tests/tcg/multiarch/linux/linux-test.c
@@ -294,6 +294,7 @@ static void test_socket(void)
     int server_fd, client_fd, fd, pid, ret, val;
     struct sockaddr_in sockaddr;
     struct sockaddr_in server_addr;
+    struct timeval tv;
     socklen_t len, socklen;
     uint16_t server_port;
     char buf[512];
@@ -311,6 +312,24 @@ static void test_socket(void)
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


