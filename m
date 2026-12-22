Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3C8606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jML8PDUv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfJ-0005le-Us; Tue, 22 Dec 2026 06:04:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxed-0004f6-IB
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:44 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeb-0001sP-CB
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:39 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so1564206eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937415; x=1798542215; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OdjD9xlCkbo7QWxBRrdKddhyA+N2r7u8Wqq+euktGsk=;
 b=jML8PDUviYimZM2CpMPdkyTvrDogUENAC3q/JwSNWm7gguY12Qvn/YphF5a9WNgE8N
 MY1bzMfhgv5JR7mz6rR3FWrQwjVHZcbBCSOSwkGGC6OUPQBJRPGOrl4uwKjVBEqjWHyq
 qW6RfDZ+oUaTHb4Cozjsryd8o4Ts3g1wxMa9GnnxoxmjXmlOQxsYFRpXUUnFjfzHJveh
 jsATI7A7c/jNE5VUDMaFTDHqEMpjgWFzclVZCdi8CJkiu7v48TPbxWVNv5sTQmGw5xue
 Q8rJqsIu0lHcA9WgAKXKp7x1sELv66FJCzY/tGz3JwZ2/ETnPR7Pq5aTLneB6h221DKb
 4z1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937415; x=1798542215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OdjD9xlCkbo7QWxBRrdKddhyA+N2r7u8Wqq+euktGsk=;
 b=LtawGPWGXLVkKBKxuUu27oiJ3d1foOZU+PvUVNYzpc0by2i5Lkje9/KkSfQshpRQq5
 WK9qhrT3SMxWJjNUOXf5WlQd/O0QuvPlPSnaqQrYbvl0EtxI/a9wEfUmyOHy/A6iYB2t
 +YNQVSVpAolV88KeQztgDlyy/3u1rt3H7dNo6GrUV1lpxu9h/5f42GyuntlMONvMX+9H
 NA/JYhKjsgT2exSEePTrU3Wr8qLOK5iWZJrNZh7Cda3UnnddhJvzvT4fGFnWF496rtiT
 8LNS5h22RR4qLvEqAws9iSyG3qlx83f32taE2/bJWIRLfnlSNLr05CvQU8NJ8IDqDOY9
 4ciA==
X-Gm-Message-State: AB4q+uEfwnZxHvXW8MXqd4k/2DFTWoiK1j5uUS0yrtGNv2YK3dKiAvZN
 /hY1EhdCuJBtWOmdIVvKYbfF67nTgc+CoM3TKFsZZ1yyrTRuhYY2Iup1uFz8ZaybxuGAI7KBut6
 kIjzUWGc=
X-Gm-Gg: AZFdTZeIKg5Y4HXQLfbzK5MwtwxWxzhc/zqr1TrLD2womnX6MACgk9uWw51ogX46NJV
 rNAEKmoA92uPBQkcGHdvOtNaGm/gFpoN6PsPWK1uGazBHY0e3CzinveVPw3ieoEF52B5UwTHq6P
 aWFQW/+K21rTlw5CZCgOpGSmx+R+V5INL7+P8VwbXcyKeI7F8vnAfjQw9UdYUDe10K/yueI0lGh
 Qtc7fhsCrBEV5xrvNmeIFkCFIxGi/Qq4P5mXAKr2pDu2JlxSpO8DOBrdq0LtJmJdAJDFOOBsc3u
 9QQ+e3UQgYCQUWKZQQ/pOr3mlSNygZ/yMxnzPBC59FNrUIDxzmI0gD2JTDl22KIC+2e9Q2b0Y5J
 RoisfiUmc9/GUnSqs7dKyFe+WTNbrUxfuxh26QXE9wMSpPRs7Am80Degk9CUmf0jc5nnC/FrQcg
 pNrfsWoni1On3gJ8xqhApMteZvGiDsFfP8V7fJC45gdIq28rUxdIaJEW8dr4jUs/kR1mB5jkxDt
 ovmHr9NVOflrcWoMzx14fh7GMkBjbEw6Uhn2DnIJTxSFIscXZD8lqQ5oVYtofC8GXTOiWoj5LFI
 bnfAJU+YnwbLOXu8GFVvcBqBTwrB7RH6+1VNWWvMLS+w5liGlz4BTRagd4Ztv6zJXUZNXmbi42K
 L
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id
 5a478bee46e88-38b278d06eamr2245757eec.15.1797937414909; 
 Tue, 22 Dec 2026 03:03:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>
Subject: [PATCH v4 28/52] accel/tcg: Pass breakpoint hit to debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:11 +1100
Message-ID: <20261222110135.3769238-29-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Record the CPUBreakpoint in check_for_breakpoints_slow, into a new
CPUState field, so that the as-yet unconverted target debug_excp_handler
functions won't see it.  Clear it as it is used.

Only call debug_excp_handler for BP_CPU.

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  1 +
 accel/tcg/cpu-exec.c  | 33 ++++++++++++++++++++++++---------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index de557e4796..01af20843f 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -539,6 +539,7 @@ struct CPUState {
     /* gdbstub and target (both system only) watchpoints */
     IntervalTreeRoot watchpoints;
     CPUBreakpoint *watchpoint_hit;
+    CPUBreakpoint *breakpoint_hit; /* system only */
 
     void *opaque;
 
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 14ebd9c93d..f12a352562 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -363,6 +363,12 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
     return false;
 
  found:
+    bp->hitaddr = pc;
+    bp->hitlast = pc;
+    bp->hitattrs = MEMTXATTRS_UNSPECIFIED;
+#ifndef CONFIG_USER_ONLY
+    cpu->breakpoint_hit = bp;
+#endif
     cpu->exception_index = EXCP_DEBUG;
     return true;
 }
@@ -687,19 +693,28 @@ static bool cpu_poll_while_halted(CPUState *cpu)
 
 static void cpu_handle_debug_exception(CPUState *cpu)
 {
-    const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
-    IntervalTreeNode *n;
+    CPUBreakpoint *hit = cpu->watchpoint_hit;
 
-    for (n = interval_tree_iter_first(&cpu->watchpoints, 0, -1); n;
-         n = interval_tree_iter_next(n, 0, -1)) {
-        CPUBreakpoint *wp = container_of(n, CPUBreakpoint, itree);
-        if (wp != cpu->watchpoint_hit) {
-            wp->flags &= ~BP_WATCHPOINT_HIT;
+    if (hit) {
+        IntervalTreeNode *n;
+
+        for (n = interval_tree_iter_first(&cpu->watchpoints, 0, -1); n;
+             n = interval_tree_iter_next(n, 0, -1)) {
+            CPUBreakpoint *wp = container_of(n, CPUBreakpoint, itree);
+            if (wp != hit) {
+                wp->flags &= ~BP_WATCHPOINT_HIT;
+            }
         }
+    } else {
+        hit = cpu->breakpoint_hit;
+        if (!hit) {
+            return;
+        }
+        cpu->breakpoint_hit = NULL;
     }
 
-    if (tcg_ops->debug_excp_handler) {
-        tcg_ops->debug_excp_handler(cpu, cpu->watchpoint_hit);
+    if (hit->flags & BP_CPU) {
+        cpu->cc->tcg_ops->debug_excp_handler(cpu, hit);
     }
 }
 #endif /* !CONFIG_USER_ONLY */
-- 
2.53.0


