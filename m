Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A1B606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=TRuH0DDN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU2Z-0006V2-6g; Sat, 26 Dec 2026 10:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0m-0007T1-BL; Sat, 26 Dec 2026 10:48:57 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0c-0006J8-Po; Sat, 26 Dec 2026 10:48:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=4l7pNTVeTThULKK1h7+UTRnal+5Fo+2xs9wy9/zy7qg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TRuH0DDNS8bjrWmA6YJpI6XrqSQAPT1J6aMSBiqNgJeQc05nI1Em8iaMhnwXGgXcF
 zexofRQXvE3OZ9zJnoqJEq26oKD69Yr3tsy83VN08uW7zLbUQPeXVvFph8AI9OVIF7
 3aB1xDIuP0xphDWhptrRZ8W4AL9pQ2JvXcpn7LL+RkrVByuCJJmWABI9ZJV7K632Fb
 WVNoKNflL0lGVAHzei2X5h05trp46Eq+m7sxy/HOKcae4ha0ZuQkX6onDUPECoWrpt
 tf+eg0Zswq4FT7OosnvkHf//wLqiF+8LBzMwgBvzNMbXOmCe+DE7spBwYoPFC7zTJ/
 qDqkFABYVceYg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E89931F63D4;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E65374802C2;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D59E5107AF5; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>, 
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 80/97] linux-user/mmap: reject writable
 MAP_SHARED_VALIDATE fragments
Date: Sat, 26 Dec 2026 18:38:28 +0300
Message-ID: <20261226153849.1140905-24-mjt@tls.msk.ru>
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

The old check here failed to catch MAP_SHARED_VALIDATE.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit f7e0ee65b735a87b3bed352498eef6b5a0d2fbcf)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index cc0c2ee6c27..4e3e360edef 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -347,7 +347,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
     int host_prot_old, host_prot_new;
 
     if (!(flags & MAP_ANONYMOUS)
-        && (flags & MAP_TYPE) == MAP_SHARED
+        && (flags & MAP_TYPE) != MAP_PRIVATE
         && (prot & PROT_WRITE)) {
         /*
          * msync() won't work with the partial page, so we return an
-- 
2.47.3


