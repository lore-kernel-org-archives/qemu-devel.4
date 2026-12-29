Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4687D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgi38qIH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidig-0006Cg-8W; Tue, 29 Dec 2026 15:22:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidie-0006Bi-KO
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:22:52 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidid-0003Ns-20
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:22:52 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5753260624;
 Tue, 29 Dec 2026 20:22:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3C7A1F000DA;
 Tue, 29 Dec 2026 20:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798575769;
 bh=4SaIfe0o8JVX37b7Eb6nZlywTLtJOO5RrcNYurg1SNk=;
 h=From:To:Cc:Subject:Date;
 b=kgi38qIHkXRp4JEGoiOCRXIRVBJCtCSt2S0z9P88wdOgwbPWsnAxlW+y9TlrqorGf
 1T5N3uoskUWp9RWwJ/I5O8tVK8G8YGJcspx3n5kfzlpml/EJf7fMUVnXsyLAEJ6jbU
 8ddo8J7ygg23h5+GUyxLBM6Fvx6PzPWQ5PQPkMrVawJlVxIlyu0BTBezMpga0c0nnH
 7MoeG8vQ3iIuIZsrp7JbUaN9jZmFqlDwwCXijtw8gXdBMBSs3ItcvGNGqRyJAqVnqn
 bjQpAxUL329zPKO4c28yJukU4uYwSGmpkQF1BuNcGEPMvbX4z+PuY/7K9kYbpgiy/2
 IMm6d9xLcCBmg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 TAKANO Mitsuhiro <takano32@gmail.com>, Michael Tokarev <mjt@tls.msk.ru>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2] linux-user: Fix msgrcv() testcase on sparc
Date: Tue, 29 Dec 2026 21:21:29 +0100
Message-ID: <20261229202155.43835-2-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
Cc: Richard Henderson <richard.henderson@linaro.org>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Michael Tokarev <mjt@tls.msk.ru>
Cc: Alex Bennée <alex.bennee@linaro.org>
---
v2: changed casts

 linux-user/syscall.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 2308163d78..4345cdcb1e 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4676,7 +4676,12 @@ static abi_long do_ipc(CPUArchState *cpu_env,
                     break;
                 }
 
+#if defined(TARGET_SPARC)
+                /* sparc is special, see sparc_ipc() in kernel */
+                ret = do_msgrcv(first, (uintptr_t) tmp, second, fifth, third);
+#else
                 ret = do_msgrcv(first, tswapal(tmp->msgp), second, tswapal(tmp->msgtyp), third);
+#endif
 
                 unlock_user_struct(tmp, ptr, 0);
                 break;
-- 
2.98.0


