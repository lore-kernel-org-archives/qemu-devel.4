Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08319606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Shq3bRz9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifDK-0007jr-SF; Tue, 29 Dec 2026 16:58:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xifCz-0007WL-Df
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:58:25 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xifCx-0003ps-Ly
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:58:17 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 37E4C60626;
 Tue, 29 Dec 2026 21:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE661F000D9;
 Tue, 29 Dec 2026 21:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798581493;
 bh=VLtsuvaeXsCgqLtEVs6roFsfroc/SQHJxsqknXvr5/I=;
 h=From:To:Cc:Subject:Date;
 b=Shq3bRz9invjQneVvszywKIKtQdJRkd2wmVuRVNKyQX03qz12p1J3biCGnWGAiJBs
 dmcNDI3Lrhc6h5Nl9LEGeFcx7jFzAFq14RF4aUzlBplmdOxjN8i963XK+HLbiub2My
 GBFN1nj52SYCkYZZrW3kmtqQaYUsToh4omDBP3ZsQR5GLsiG7ZERVq8JEF8coCbLq7
 TL79RtxTeOxNbmy2Ah7SoOou3/83UDysy5sFV0D/5PniFzZbOnWA6lAvfIjIYmNR9/
 Knpk8YtBWbVTMU9/ad0s6k0MUheVo9Ona1FyPy98Q7r0ONCGo7lqJWpLOSQfB3bTF9
 YE9ZlhNr8X/sQ==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Michael Tokarev <mjt@tls.msk.ru>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v3] linux-user: Fix msgrcv() testcase on sparc
Date: Tue, 29 Dec 2026 22:51:21 +0100
Message-ID: <20261229215808.52295-1-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
based on feedback from Richard Henderson:
v3: rearranged code, avoid casts, depend on SPARC64
v2: changed casts

 linux-user/syscall.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2308163d78..d8b94bbc07 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4666,6 +4666,10 @@ static abi_long do_ipc(CPUArchState *cpu_env,
         switch (version) {
         case 0:
             {
+#if defined(TARGET_SPARC64) && !defined(TARGET_ABI32)
+                /* 64-bit sparc is special, see sparc_ipc() in kernel */
+                ret = do_msgrcv(first, ptr, second, fifth, third);
+#else
                 struct target_ipc_kludge {
                     abi_long msgp;
                     abi_long msgtyp;
@@ -4679,6 +4683,7 @@ static abi_long do_ipc(CPUArchState *cpu_env,
                 ret = do_msgrcv(first, tswapal(tmp->msgp), second, tswapal(tmp->msgtyp), third);
 
                 unlock_user_struct(tmp, ptr, 0);
+#endif
                 break;
             }
         default:
-- 
2.98.0


