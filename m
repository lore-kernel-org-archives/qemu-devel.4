Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D2C606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=PnY1JOj0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1h-0001UJ-As; Sat, 26 Dec 2026 10:49:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0q-0007T8-Az; Sat, 26 Dec 2026 10:49:01 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0m-0007pr-BD; Sat, 26 Dec 2026 10:48:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=QREx/A0Td710OreTDhSuDy8uRMDS30CHLw6IYWUMKD4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PnY1JOj0IrWFF1eGimho2nWQ+Ef+ZZ0TGtBZ9SGJLxikyVkHvTVcjq/hDzmjAL77T
 GE6ddB5sy+k/TYdIZmA7BYFiRB6kpMcakGx+wgLlrcfoo/+H/Nkb59aRW5Mj/huYuP
 ibh+dZmFSivODiHChTYqvWtzNyAdC2P4cAdrNGEvSynmxN99lpWfSrqjCVK4VN44SA
 qu2buD7wf1ZNzU5HKkZXTCeXWWSEhptMpAeQKgPPTDzok5pdbZpZy63RshVhQvbmvO
 aDVnfYO1Fkrlp0vLFqHteoxegFThZfAfmsW0KjtO1xTQE70ttmpTvvf3IZ1PdxkcAo
 8vJTtIDDtAFZA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 102371F63D6;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0D6424802C3;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D8FEC107AF7; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>, 
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 81/97] linux-user/mmap: fix MAP_SHARED_VALIDATE for
 guest page size != host page size
Date: Sat, 26 Dec 2026 18:38:29 +0300
Message-ID: <20261226153849.1140905-25-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

From: Alex Rønne Petersen <alex@alexrp.com>

MAP_SHARED_VALIDATE | MAP_ANONYMOUS is a nonsensical combination and would
result in the guest seeing EINVAL for a valid MAP_SHARED_VALIDATE mapping
when the guest page size differs from the host page size.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit b5e782c2cb08bc15b1fb2a0528908b835a2d2494)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 4e3e360edef..f57192d75a7 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -293,6 +293,21 @@ static int do_munmap(void *addr, size_t len)
     return munmap(addr, len);
 }
 
+/*
+ * Modify @flags to be correct for an anonymous host mapping that
+ * stands in for part of a guest file mapping when host and guest
+ * page sizes differ.
+ */
+static int file_anon_flags(int flags)
+{
+    /* Nothing to do for guest anonymous mappings */
+    if (flags & MAP_ANONYMOUS) {
+        return flags;
+    }
+
+    return (flags & ~MAP_TYPE) | MAP_PRIVATE | MAP_ANONYMOUS;
+}
+
 /*
  * Perform a pread on behalf of target_mmap.  We can reach EOF, we can be
  * interrupted by signals, and in general there's no good error return path.
@@ -377,7 +392,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
          */
         void *p = mmap(host_start, host_page_size,
                        target_to_host_prot(prot),
-                       flags | MAP_ANONYMOUS, -1, 0);
+                       file_anon_flags(flags), -1, 0);
         if (p != host_start) {
             if (p != MAP_FAILED) {
                 do_munmap(p, host_page_size);
@@ -680,7 +695,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
              * The entire map is beyond the end of the file.
              * Transform it to an anonymous mapping.
              */
-            flags |= MAP_ANONYMOUS;
+            flags = file_anon_flags(flags);
             fd = -1;
             offset = 0;
         } else if (offset + len > sb.st_size) {
@@ -694,7 +709,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
 
     if (flags & (MAP_FIXED | MAP_FIXED_NOREPLACE)) {
         if (fileend_adj) {
-            p = mmap(want_p, len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+            p = mmap(want_p, len, host_prot, file_anon_flags(flags), -1, 0);
         } else {
             p = mmap(want_p, len, host_prot, flags, fd, offset);
         }
@@ -743,7 +758,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
          * top of that.
          */
         host_len = len + TARGET_PAGE_SIZE - host_page_size;
-        p = mmap(want_p, host_len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+        p = mmap(want_p, host_len, host_prot, file_anon_flags(flags), -1, 0);
         if (p == MAP_FAILED) {
             return -1;
         }
-- 
2.47.3


