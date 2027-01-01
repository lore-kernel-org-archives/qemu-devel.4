Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EC2606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 18:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYTj3PA7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjgzm-0004Mq-Fm; Fri, 01 Jan 2027 13:04:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xjgzK-0004MB-RL; Fri, 01 Jan 2027 13:04:28 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>)
 id 1xjgzJ-0005Kj-AP; Fri, 01 Jan 2027 13:04:26 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9BFCA41E8D;
 Fri,  1 Jan 2027 18:04:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB94D1F000C4;
 Fri,  1 Jan 2027 18:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798826661;
 bh=RTFFJTc0xiKxulmjAx3K0BXSihOVFPryTzc6RB0xHr8=;
 h=From:To:Cc:Subject:Date;
 b=SYTj3PA7nkxR2zCczahAfqEN7mqhomg8GQnhtJl3tjnT2ScsDZpkYLH6gGWTaxHSp
 XcXpStLQ+O8A9LR/9GXyHkQ4qQGAxsZJd2mGz86rw0sDLoYfHtQC7E8ymS2puomtIH
 2YZ7fIHZLLTdMUAwUTO8HpQ14XPXHtfOYXo1IYYVKPEaDI7h4+UpSEKwQ1TpLZsLHU
 TKycMqRRsro3OtY1eY+3h7CSY9DDNPII5F9tlmhqwL/2keph3KmYcrV4e26n+BnIGC
 8DjaLwff1Tlt/PkOWxg00Z+ptkVaRg9QQ8W40ulDcrZd/7BGxyQCnWFyJD93VDhIdX
 /dXh44kXNxZcw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
	qemu-stable@nongnu.org
Subject: [PATCH 1/2] linux-user: Fix shmctl() on sparc
Date: Fri,  1 Jan 2027 19:03:36 +0100
Message-ID: <20270101180401.208006-2-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

shmctl() on sparc passes the ptr directly.

Cc: qemu-stable@nongnu.org
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index c891b25676..a3206e4351 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4656,11 +4656,15 @@ static abi_long do_ipc(CPUArchState *cpu_env,
         break;
 
     case IPCOP_semctl: {
+#if defined(TARGET_SPARC)
+        ret = do_semctl(first, second, third, ptr);
+#else
         /* The semun argument to semctl is passed by value, so dereference the
          * ptr argument. */
         abi_ulong atptr;
         get_user_ual(atptr, ptr);
         ret = do_semctl(first, second, third, atptr);
+#endif
         break;
     }
 
-- 
2.98.0


