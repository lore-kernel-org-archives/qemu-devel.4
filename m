Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385F1606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=UGqh1San
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTyS-0003Np-Qo; Sat, 26 Dec 2026 10:46:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTxM-0001Uf-QE; Sat, 26 Dec 2026 10:45:16 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTxJ-0002md-Dv; Sat, 26 Dec 2026 10:45:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=FU/X95xh5XKVfZRo6HuXqeCL4oXnPLvb247XnyZU2hE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=UGqh1SanL5kI+u30Nv12c6fRYBvVbLMbeJ3g+rDgNJSyUksX7ADcN1jcNCdpiPRyC
 Avr4edMci09E5GXIInhVMcDZ7BnQ/qtTYU9b8XXJwfnpe70MPqe67mrjJEZYrXaLi0
 PgyL058mwFP2HCJkY/v7byOZwxA/h516KS+7pkZZUJFC0kJpe7fbRbctrvwy7mpPxB
 rF1hZYIydhSww5rxUBlK6JcULd2ERQyeb28pvcOHQsF+5ko6+BQfViYDRxBssHSUtO
 I81kp10o+D6bouvbURi0DReYOUTyfmq3fH3iJtKxc66qTupomu8GcZD2RvZNpS0NU/
 wcmZoUZPLrq4g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 56A901F63E8;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 5467C4802CC;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 01EC4107B09; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 90/97] linux-user: return EINVAL when mremap's
 new_size rounds to zero
Date: Sat, 26 Dec 2026 18:38:38 +0300
Message-ID: <20261226153849.1140905-34-mjt@tls.msk.ru>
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

target_mremap() does not check that new_size survives page alignment.  A
new_size that rounds to 0 reaches mmap_find_vma() as a length of zero: a
32-bit guest hits the assert in page_find_range_empty(), and a 64-bit
guest gets ENOMEM where the kernel reports EINVAL.

Return EINVAL when the aligned new_size is 0, before any mapping is
touched.

Fixes: 4c13048e02d9 ("linux-user: Use page_find_range_empty for mmap_find_vma_reserved")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit faeb2f0706dcda6832ef1116fb8e9b4a4e13d785)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 14d7edfb81f..54e4497827d 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1129,6 +1129,11 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
+    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+        errno = EINVAL;
+        return -1;
+    }
+
     if (((flags & MREMAP_FIXED) &&
          !guest_range_valid_untagged(new_addr, new_size)) ||
         ((flags & MREMAP_MAYMOVE) == 0 &&
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 848c1970294..6e719dc2769 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -467,6 +467,27 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == EFAULT);
 
+    /*
+     * A new size which is, or rounds up to, zero is invalid.  Use the raw
+     * syscall: musl's mremap() fails a new size of SIZE_MAX with ENOMEM
+     * before entering the kernel.
+     */
+    addr = mmap(NULL, pagesize, PROT_READ, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+    fail_unless(addr != MAP_FAILED);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)0, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, SIZE_MAX,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    munmap(addr, pagesize);
+
     fprintf(stdout, " passed\n");
 }
 
-- 
2.47.3


