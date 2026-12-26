Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3EA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=hoqltXAq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU2I-0004aA-Kf; Sat, 26 Dec 2026 10:50:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0Q-0007ML-Iu; Sat, 26 Dec 2026 10:48:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0C-00030f-Ll; Sat, 26 Dec 2026 10:48:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299553; bh=wg5EzS3pp5HsGS9M7yFeHBJeZkqpDtYmff5HyBKi4lc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hoqltXAqaSavv2GeowBNos8MwGCSMYEIK24LniQpLQl+4qj+GBWJjdqToj5/2J5FD
 Cwc7tjW+0apBaIxyxA8kBLhOUyloQc7yGycqYcCfYrOSv+lwTc+tkvSysAv/RIjE0V
 DcH+N6f/sTrg7IkWHpwuC8PVJ9MX7XGiKYWj8vr75fbbd5elcRc68x4tZ4q0mv/vgk
 kg0V0rFoj1e+DRItOQMwYAFGXi47hVM8k5Td2I9+NV4wRzrZl9YjQRUuUbhZdfZgqE
 XirwCoTGbyK9a6QbzakMdLB3tdRGdJVjTBY0zLVMlXMnndR8OuyZ8jDG57PhV0IQvT
 SndT9MkPTRlYw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0D3F71F6425;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0AF1B4802F6;
 Sat, 26 Dec 2026 18:39:13 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 61D0B107B51; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 Helge Deller <deller@gmx.de>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 81/92] linux-user: validate the filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Sat, 26 Dec 2026 18:38:07 +0300
Message-ID: <20261226153825.1140725-29-mjt@tls.msk.ru>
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

The kernel's bpf_check_basics_ok() rejects a NULL filter, a zero length
and a length above BPF_MAXINSNS with EINVAL before allocating anything.
do_setsockopt() goes straight to lock_user() and g_try_new(), so those
calls return EFAULT or ENOMEM where the kernel says EINVAL.

Check the three conditions once the program has been read and before the
instructions are locked, in the kernel's order.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
(cherry picked from commit 01b2aaf181da103818f7c2a0afca9f2e9afc56b4)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2cee71d1de5..1746ef46016 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2437,6 +2437,12 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                 }
 
                 fprog.len = tswap16(tfprog->len);
+                /* Like the kernel's bpf_check_basics_ok() */
+                if (!tfprog->filter || fprog.len == 0 ||
+                    fprog.len > BPF_MAXINSNS) {
+                    unlock_user_struct(tfprog, optval_addr, 1);
+                    return -TARGET_EINVAL;
+                }
                 tfilter = lock_user(VERIFY_READ, tswapal(tfprog->filter),
                                     fprog.len * sizeof(*tfilter), 1);
                 if (!tfilter) {
diff --git a/tests/tcg/multiarch/linux/linux-sockopt-filter.c b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
index 41fb1c55128..bf42bb0ca99 100644
--- a/tests/tcg/multiarch/linux/linux-sockopt-filter.c
+++ b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
@@ -72,5 +72,13 @@ int main(void)
     errno = 0;
     assert(attach(fd, insn, 64) == -1 && errno == EFAULT);
 
+    /* EINVAL comes first, whatever the array looks like. */
+    errno = 0;
+    assert(attach(fd, insn, 0) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, NULL, 1) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, insn, BPF_MAXINSNS + 1) == -1 && errno == EINVAL);
+
     return EXIT_SUCCESS;
 }
-- 
2.47.3


