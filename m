Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806B8606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=my83yxer
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTu3-0002sh-4G; Sat, 26 Dec 2026 10:41:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu2-0002rx-1a; Sat, 26 Dec 2026 10:41:50 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu0-0000HV-6h; Sat, 26 Dec 2026 10:41:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=STw8vhMZMJQGqNo+VRy5/NW3TGLe1CgD0J/uXTaO//s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=my83yxerc9oNokl2r0H5KFLtvUu9SiJdXZqIDRapbK1JzU6Jva7by45MDmfqhuT8/
 DpP6PHJi1XL2MoDbrBgCqOYLwg0Eoswb1vv4Pgz64JOT7feRY9D0mcr0rHPwnP0IGM
 HGFnVFJHLFpPLp1xFZltlMLCRGHaZSlcwBGQQ4kRnSnmsl0D1NVVnJebZNzXgy/FDG
 BvVVuXDpl20hII/fcJyFI53pzmzfymZ1Bw0pbUCq0rkc+MWi8iQ8+PnCAzmfpECvgU
 uV3hSc1Ugoo2YSc8GghlQ3ZHPa3RsdJJu2+onqXvv39DaOyhvQL50CzlPSUKyX/2T6
 5Otz49ju6Czog==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4DC051F63E4;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4B9134802CA;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id EFB0E107B05; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 88/97] linux-user: check the ifc_buf pointer in
 SIOCGIFCONF
Date: Sat, 26 Dec 2026 18:38:36 +0300
Message-ID: <20261226153849.1140905-32-mjt@tls.msk.ru>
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

do_ioctl_ifconf() hands the result of lock_user() for target_ifc_buf to
thunk_convert() without looking at it.  An ifc_buf that cannot be locked,
NULL or a length that reaches past the mapping, leaves argptr NULL and
QEMU writes the first ifreq[] through it.

Report EFAULT when the buffer cannot be locked and there is at least one
ifreq to copy.

Fixes: 059c2f2cd773 ("linux-user: convert ioctl(SIOCGIFCONF, ...) result.")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 94c98460f94256955405028509e8bc6caf084a39)
(Mjt: drop changes to tests/tcg/multiarch/meson.build, since Makefile
 in there in <11.2.0 picks up the tests automatically)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 02421400c57..a1bf75aa2f0 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4896,6 +4896,10 @@ static abi_long do_ioctl_ifconf(const IOCTLEntry *ie, uint8_t *buf_temp,
         if (target_ifc_buf != 0) {
             /* copy ifreq[] to target user */
             argptr = lock_user(VERIFY_WRITE, target_ifc_buf, target_ifc_len, 0);
+            if (!argptr && nb_ifreq > 0) {
+                ret = -TARGET_EFAULT;
+                nb_ifreq = 0;
+            }
             for (i = 0; i < nb_ifreq ; i++) {
                 thunk_convert(argptr + i * target_ifreq_size,
                               host_ifc_buf + i * sizeof(struct ifreq),
diff --git a/tests/tcg/multiarch/linux/linux-ifconf.c b/tests/tcg/multiarch/linux/linux-ifconf.c
new file mode 100644
index 00000000000..d4b3281db4d
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-ifconf.c
@@ -0,0 +1,65 @@
+/*
+ * SIOCGIFCONF must report EFAULT, not crash, when there is something to
+ * write and the guest buffer is unusable.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <net/if.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+int main(void)
+{
+    struct ifconf ifc;
+    struct ifreq req[64];
+    void *bad;
+    int s;
+
+    s = socket(AF_INET, SOCK_DGRAM, 0);
+    if (s < 0) {
+        return EXIT_SUCCESS; /* no IPv4 sockets here */
+    }
+
+    /* A NULL buffer asks for the size needed. */
+    memset(&ifc, 0, sizeof(ifc));
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+    if (ifc.ifc_len == 0) {
+        return EXIT_SUCCESS; /* no IPv4 addresses, nothing to write */
+    }
+
+    /* A buffer that can hold the result works. */
+    memset(&ifc, 0, sizeof(ifc));
+    ifc.ifc_len = sizeof(req);
+    ifc.ifc_req = req;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+    assert(ifc.ifc_len > 0);
+
+    /* An unusable buffer is reported, not followed. */
+    bad = mmap(NULL, 65536, PROT_NONE,
+               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(bad != MAP_FAILED);
+    memset(&ifc, 0, sizeof(ifc));
+    ifc.ifc_len = sizeof(struct ifreq);
+    ifc.ifc_buf = bad;
+    errno = 0;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == -1 && errno == EFAULT);
+
+    ifc.ifc_len = sizeof(struct ifreq);
+    ifc.ifc_buf = (char *)1;
+    errno = 0;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == -1 && errno == EFAULT);
+
+    /* Nothing to write needs no buffer. */
+    ifc.ifc_len = 0;
+    ifc.ifc_buf = bad;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+
+    return EXIT_SUCCESS;
+}
-- 
2.47.3


