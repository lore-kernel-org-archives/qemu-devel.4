Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40CC606A336
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shadow.mov header.i=@shadow.mov header.a=rsa-sha256 header.s=default header.b=hws84HrF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNsm-0001Yg-CA; Wed, 23 Dec 2026 10:04:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNi5-0004gA-6T
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:57 -0500
Received: from [115.124.28.43] (helo=out28-43.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNhz-0003OT-RF
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shadow.mov; s=default;
 t=1798037440; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=qeOZAKJhuzZ9Hr+Pdhzf3Y8t2obFMHma2P7OwZ2rGI0=;
 b=hws84HrFZUpPMbeEw554vgP1v5S9kgPFEWd5TmL8y44D5rpJX70uVlDxEGogW7V+rwzH3ZUGfYXP96tuvLA4y7AOURyl6FhWOXrxQroDB4Uvmfkw95YkM10+eJSWZbPmBEMKcCf1HbWQW+IwBcvlYCNIJy6WrekGf/dH38UsieZyXikt11yuRBtfrmhxSm75NxNFEWXE27YQ96fn8TfYLf1AC1D6KyJcmOgffUPfXd2mgMqV0N28BURUcC//hySROKK+MuyGcYgHREDkJTT8mh3FbZEmivGopxvKhmSR0MaYUUXpubnbuTRWGZnGbA0MxIlv9WEYHbEZbeSxsLPgWQ==
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.08172356|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.0452714-0.00106996-0.953659;
 FP=17283244821692613854|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033068002237; MF=me@shadow.mov; NM=1; PH=DS; RN=2;
 RT=2; SR=0; TI=SMTPD_---.kUYlsPs_1798037128; 
Received: from shadow.mov(mailfrom:me@shadow.mov
 fp:SMTPD_---.kUYlsPs_1798037128 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 22:45:28 +0800
From: ShadowMov <me@shadow.mov>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com
Subject: [PATCH 1/2] target/i386/tcg: flush the TLB on SMM entry and exit
Date: Wed, 23 Dec 2026 22:45:10 +0800
Message-ID: <20261223143435.18141-2-me@shadow.mov>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223143435.18141-1-me@shadow.mov>
References: <20261223143435.18141-1-me@shadow.mov>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.28.43 (deferred)
Received-SPF: pass client-ip=115.124.28.43; envelope-from=me@shadow.mov;
 helo=out28-43.mail.aliyun.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 10:03:41 -0500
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When entering SMM from real mode, CR0 and CR4 may
remain unchanged, so the TLB may not be flushed.
If a stale TLB entry is used, the CPU may fetch
instructions from VGA RAM rather than SMRAM.
Flushing the TLB when entering and exiting SMM
will avoid this failure.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4708
AI-used-for: code
Signed-off-by: ShadowMov <me@shadow.mov>
---
 target/i386/tcg/system/smm_helper.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/i386/tcg/system/smm_helper.c b/target/i386/tcg/system/smm_helper.c
index ae70575..00070e3 100644
--- a/target/i386/tcg/system/smm_helper.c
+++ b/target/i386/tcg/system/smm_helper.c
@@ -19,6 +19,7 @@
 
 #include "qemu/osdep.h"
 #include "cpu.h"
+#include "exec/cputlb.h"
 #include "exec/helper-proto.h"
 #include "exec/log.h"
 #include "tcg/helper-tcg.h"
@@ -156,6 +157,11 @@ void do_smm_enter(X86CPU *cpu)
 
     env->msr_smi_count++;
     env->hflags |= HF_SMM_MASK;
+    /*
+     * SMM selects a different address space without changing the MMU
+     * index.  Entry from real mode need not change CR0 or CR4 either.
+     */
+    tlb_flush(CPU(cpu));
     if (env->hflags2 & HF2_NMI_MASK) {
         env->hflags2 |= HF2_SMM_INSIDE_NMI_MASK;
     } else {
@@ -347,6 +353,8 @@ void HELPER(rsm)(CPUX86State *env)
     }
     env->hflags2 &= ~HF2_SMM_INSIDE_NMI_MASK;
     env->hflags &= ~HF_SMM_MASK;
+    /* Discard translations from the SMM address space on return. */
+    tlb_flush(CPU(cpu));
 
     qemu_log_mask(CPU_LOG_INT, "SMM: after RSM\n");
     log_cpu_state_mask(CPU_LOG_INT, CPU(cpu), CPU_DUMP_CCOP);
-- 
2.54.0 (Apple Git-157)


