Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18074606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=JiHLN/nQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTzC-0005pW-9a; Sat, 26 Dec 2026 10:47:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTyg-0003yy-Ra; Sat, 26 Dec 2026 10:46:40 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTyf-0007bq-6X; Sat, 26 Dec 2026 10:46:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=/DTbJ16C8TAclZ2kTUnGak9YOt3oSz8lwdxnxLL5kPA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JiHLN/nQN/w/adWcLkB+mBQZCowJLjuZB3kMD5j6NWBWNbLymr0A6zIy/xHpmq1La
 b06A31Iz6WFm8ez1ClHyQPCqSI8MEpamvNbBZRye0yiyx7ojb4M2zODgGPG1BiwfVI
 JOh2TDcnQn6W5LdPQUJiwIJirKtfNP4eXuG7cxpRj6k5E3LBIc/uBdBBmmZe698v+n
 QxLz4Q/MGJ/e1Kwwjoxlry2t0wcU1CxKHsDIALB3ECRClglTcpXklC1zCeBxCiguDH
 KV3TA6kiO4SjpOJwVzf98qDAWK2mzup/GVshkOrOlOvpBRb2qdFFuMbXZS8qdRS0qq
 ibq4gzzGIshtw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 1BA741F642B;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 18F254802F9;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 6B5EA107B57; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 84/92] linux-user: reject a zero length after page
 rounding in mprotect
Date: Sat, 26 Dec 2026 18:38:10 +0300
Message-ID: <20261226153825.1140725-32-mjt@tls.msk.ru>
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

target_mprotect() aligns len to the guest page size and then only asks
guest_range_valid_untagged() whether the range is usable.  For a 64-bit
guest a length that rounds to 0 passes that test -- start + 0 does not
overflow -- and page_set_flags() marks the whole address space from 0 to
-1 as allocated.

Treat a rounded length of 0 as an invalid range, as munmap and madvise
already do; the kernel returns ENOMEM for it.

Fixes: 7bdc1acc249b ("linux-user: Rewrite target_mprotect")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit e5be1f4f1dbff19a9eda7468aa388f018598fd9c)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index c2ba689148c..19d4366457c 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -189,7 +189,7 @@ int target_mprotect(abi_ulong start, abi_ulong len, int target_prot)
         return 0;
     }
     len = TARGET_PAGE_ALIGN(len);
-    if (!guest_range_valid_untagged(start, len)) {
+    if (len == 0 || !guest_range_valid_untagged(start, len)) {
         return -TARGET_ENOMEM;
     }
 
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index fd9055a90eb..263a2e12014 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -30,6 +30,7 @@
 #include <unistd.h>
 #include <errno.h>
 #include <sys/mman.h>
+#include <sys/syscall.h>
 
 #define D(x)
 
@@ -452,6 +453,14 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == ENOMEM);
 
+    /*
+     * Attempt to protect a length that wraps to zero when rounded up.
+     * Use the raw syscall: musl's mprotect() rounds the length itself,
+     * so the wrapped length of 0 would never reach QEMU.
+     */
+    fail_unless(syscall(SYS_mprotect, NULL, SIZE_MAX, PROT_NONE) == -1);
+    fail_unless(errno == ENOMEM);
+
     /* Attempt to remap a region which exceeds the bounds of memory. */
     addr = mremap((void *)((uintptr_t)pagesize * 10), SIZE_MAX & ~(size_t)pagemask, pagesize, 0);
     fprintf(stdout, "%s mremap addr=%p", __func__, (void *)addr);
-- 
2.47.3


