Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C0F606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN8NYnU+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xid7W-0001x4-Na; Tue, 29 Dec 2026 14:44:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xid7U-0001w5-Q3
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:44:28 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xid7T-00032A-2D
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:44:28 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84149414F6;
 Tue, 29 Dec 2026 19:44:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DD11F000DA;
 Tue, 29 Dec 2026 19:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798573458;
 bh=Ze0gI6DwB+sYMRjkzgsKBu1TlOoVBoHFaIFXrHHR4Oc=;
 h=From:To:Cc:Subject:Date;
 b=oN8NYnU+lpAMgufcxn5lrHLWHhzoQnvMfHBwCh5xG0HANOBHfuqZkki7XgUiQsiHD
 gn5XALV6V1p49SdVOHEa08mBDcqXGkx1CjYWBts+TJTKtkLHJGNl5uXQrVCX9D6LY6
 7ShXtabx2SpAJRCS3PBawd5hWhhq+Hnul/c0GDG/83VDTi1teTTLjENDycWgCzBya2
 M1ekinFFg1V4lK3d62FljcXdyLRciovimQGknpGffo8jLsMA/vm+YJcBZsFs4EV4xe
 2LfQsGjEBQdOqNJEikzWPnHsYx5ozkln98g2xmN3FUre7yNcevDrCF2iAQQqEynlWO
 Y0KwuqaJDTZaQ==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Michael Tokarev <mjt@tls.msk.ru>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: Fix msgrcv() testcase on sparc
Date: Tue, 29 Dec 2026 20:44:02 +0100
Message-ID: <20261229194402.27959-1-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

On sparc msgrcv() calls the ipc() syscall with a very special encoding
of the parameters. See the sparc_ipc() function in kernel for details.
This patch fixes the testcase introduced by commit e7ac9cf0354b
("linux-user: do not write mtype when msgrcv fails").

Fixes: e7ac9cf0354b ("linux-user: do not write mtype when msgrcv fails")
Signed-off-by: Helge Deller <deller@gmx.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Michael Tokarev <mjt@tls.msk.ru>
Cc: Alex Bennée <alex.bennee@linaro.org>
---
 linux-user/syscall.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2308163d78..579969e577 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4675,8 +4675,12 @@ static abi_long do_ipc(CPUArchState *cpu_env,
                     ret = -TARGET_EFAULT;
                     break;
                 }
-
+#if defined(TARGET_SPARC)
+                /* sparc is special, see sparc_ipc() in kernel */
+                ret = do_msgrcv(first, (unsigned long)tmp, (size_t)second, fifth, (int)third);
+#else
                 ret = do_msgrcv(first, tswapal(tmp->msgp), second, tswapal(tmp->msgtyp), third);
+#endif
 
                 unlock_user_struct(tmp, ptr, 0);
                 break;
-- 
2.98.0


