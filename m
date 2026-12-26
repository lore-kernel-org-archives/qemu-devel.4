Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FDF606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=QeADv/Dw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTt8-00011z-OB; Sat, 26 Dec 2026 10:40:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt3-00010V-81; Sat, 26 Dec 2026 10:40:49 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt1-0002ZV-Ft; Sat, 26 Dec 2026 10:40:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=QjtLBhlKPIQugmmZr849hJJ7l3kUHgyA/SEsz7CFBLk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=QeADv/DwrFUdZR+66YUiSMDGbnwqW8IlXNVc2sYR9Zk1iv0MeJ0CkavrteMYolQy7
 2z47fD7QJFfIpkZ/5P26OvHGJea+Hysy/pGNisT0BHPLvvQyH1G7ZyHUJWtaWh14XY
 rxdkwmz+lx9yu4K5YGWcI04ReQgUFqIZYTtul7rpw8/kQCvKDnV3yIuaB94Jx8PiZw
 soorb+teCh56FABlde0GeAKdv885ZG2tIXF2Pl+Hne2Z2uy0OXobzkpsnN9a9V3KPo
 aCX86OIvuXhzHYFvflLX/eZYifHQDNY6G4zCacdN2mErCoZOeSKDJbLpxyx+KfX4Hd
 I/5HW9QJvRl8Q==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id EA02A1F641B;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E79074802F1;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 51DC4107B47; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>, 
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 76/92] linux-user/mmap: fix MAP_SHARED_VALIDATE for
 guest page size != host page size
Date: Sat, 26 Dec 2026 18:38:02 +0300
Message-ID: <20261226153825.1140725-24-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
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
index 47ac39c944b..c2ba689148c 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -286,6 +286,21 @@ static int do_munmap(void *addr, size_t len)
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
@@ -370,7 +385,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
          */
         void *p = mmap(host_start, host_page_size,
                        target_to_host_prot(prot),
-                       flags | MAP_ANONYMOUS, -1, 0);
+                       file_anon_flags(flags), -1, 0);
         if (p != host_start) {
             if (p != MAP_FAILED) {
                 do_munmap(p, host_page_size);
@@ -673,7 +688,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
              * The entire map is beyond the end of the file.
              * Transform it to an anonymous mapping.
              */
-            flags |= MAP_ANONYMOUS;
+            flags = file_anon_flags(flags);
             fd = -1;
             offset = 0;
         } else if (offset + len > sb.st_size) {
@@ -687,7 +702,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
 
     if (flags & (MAP_FIXED | MAP_FIXED_NOREPLACE)) {
         if (fileend_adj) {
-            p = mmap(want_p, len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+            p = mmap(want_p, len, host_prot, file_anon_flags(flags), -1, 0);
         } else {
             p = mmap(want_p, len, host_prot, flags, fd, offset);
         }
@@ -736,7 +751,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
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


