Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85142606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dNFsu93e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxio-00064j-Hr; Tue, 22 Dec 2026 06:07:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiS-0005Py-5W
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:37 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiO-0007pi-E9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:35 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1331582eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937651; x=1798542451; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+UnZZvlqxhWtBVTrnabv/+VPV1WXp0zbwUNZ7QhsWtw=;
 b=dNFsu93el/dlW6zaVzbKqJAizS/VwYKgARC9ikOZP9TJswr0z/ck+0z+DYNKVhDUCS
 cQTmz3yd5I8217xkzU40ZyD6+x1ZYW2bcDn75JDpCITPM5lGAs5vWdMIa7CwAAQhGeQ7
 HmdgCCEDmhOlDIe1ZGt0uxVDPFQFtdaTu2X3OJ6Qi1oOjn0lGNOr3aeCKrKfcJoreWfG
 b+9EDQRcxaVDaejdN+dwJUd5aHpH8CNpgB//ncF8eK/wEHFmNwxDtl4p5AZ/bP48FzkX
 pIHTtdvQStZ2bFE6DtJqtYMZzJA3sDne3Y8Tzpuzosqo44l5ZO+Sd4wZ+tQ6i7O7Kte/
 Dbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937651; x=1798542451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+UnZZvlqxhWtBVTrnabv/+VPV1WXp0zbwUNZ7QhsWtw=;
 b=lg4TFOj0clvM+aR2TdU/XbA+hbtUz91SlHEQIb6KafJYpN4CsAjRxbDrymUWzuomwj
 2w+ou4cno2H68cdQG5Avbmd4shRm1RGLkjAJjLT0SAQOzZuytzo+oQx+mLNqe+McpzxX
 IDGcZNFxSKUZycLcAppIp27dnnvW1dmgq/yLFg1xziuPNr7EQIOfpec0+fHXoTr9s3PM
 T5/yOVO6mKZtx+RdkXMstkjyGHyqAlphHrVNNT9nE94FXplA0pHYjYavR3GLVYxgpArh
 UhBH/FXVlgsKzJ021psEx2GdSh7cPRxt5pxbzb9Hkcz2A+qydVqnYMch2iGkIJhFIUsM
 Cagw==
X-Gm-Message-State: AB4q+uHVTF7HTG2x0WIgdX5923pOIw+avmepjpkPedXkfEvSb6zjqqQY
 MAsKjUnyk2oPEFIF0n3XyfMR2mGq1FEEwwB6ja6cWuNn8nagVbmqtotqCSQeIU5y+bzQ9NiN5xq
 45J/9G/I=
X-Gm-Gg: AZFdTZdw25LhIU6IuAA19Qqb+4NAAn7Byjqb+tVKvFzOnq9ciJ2cGWvOygB4zHIFnlM
 qQOOU93m0u8+wzglaAqXUaQml+42AhJU84pYyAZYhFmZn49WI4waHWQf3ao+WsQli51XHsgQleD
 Aef1Evmxx3fh5LtHLezJc28f1uh5MlbKDfU7PD66jmF/sb8pU7qPOrOp1qd5PbnCrYDVk5iVU2A
 ieaWZTi2h77kXSMXMz5Da7N9YqQWqO/4ppkGv/OpKZo29sr/WCrtTf6YpmCqBdO9pq/RdYUwK92
 HyP+KX/F+iYnK1WKmc/iJIDG63yPEdcMvEKXYoIaVn0u1vVr8eznI9V4m8tg3n6XHsTzZEdohJ1
 LKK8sQcZh9AD44+0Ikq3aCO9iM+Y0W5LZ8zrcLu4XHA0wQ2PoTN7pCfuXXWzlhuTJWEtQOWFg52
 CTEJooWL4+7qBPW2vwOIdkckiDRjVZOf21j8JgXBVajY9KhYvmMVW8Ivu+jP+/3vTiwz4PsehbC
 cjs/Hf5F/WvtAzvEkuVZV+Dswb9d3O5g23CDIBbtnx8P0KcNhkDNf2iBerRBYlroT1BHOm7TCvF
 1QCsofbY6gUsZK295BOhL1fddH03xXaiV+GDu+aUB2YONzPjCPXnENFmrOsk9bNzeCLPulUXI9X
 d
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id
 5a478bee46e88-38b145b4e78mr2670567eec.0.1797937650630; 
 Tue, 22 Dec 2026 03:07:30 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 42/52] target/xtensa: Implement debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:01:25 +1100
Message-ID: <20261222110135.3769238-43-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prioritize wp0 over wp1 for the same hit.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/cpu.h        |  1 +
 target/xtensa/cpu.c        |  1 +
 target/xtensa/dbg_helper.c | 13 +++++++++++++
 3 files changed, 15 insertions(+)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index e8a623dac2..969667ce93 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -594,6 +594,7 @@ void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                       MemTxResult response, uintptr_t retaddr);
 hwaddr xtensa_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
+bool xtensa_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp);
 void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit);
 #endif
 void xtensa_cpu_dump_state(CPUState *cpu, FILE *f, int flags);
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index 82fe9b28c0..5520e33b97 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -352,6 +352,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .do_transaction_failed = xtensa_cpu_do_transaction_failed,
     .do_unaligned_access = xtensa_cpu_do_unaligned_access,
     .debug_check_breakpoint = xtensa_debug_check_breakpoint,
+    .debug_check_watchpoint = xtensa_debug_check_watchpoint,
     .debug_excp_handler = xtensa_cpu_debug_excp_handler,
 #endif /* !CONFIG_USER_ONLY */
 };
diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index ae3791ac23..fdeacd0549 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -74,6 +74,19 @@ bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return (env->sregs[IBREAKENABLE] >> bp->id) & 1;
 }
 
+bool xtensa_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
+{
+    CPUXtensaState *env = cpu_env(cs);
+    CPUBreakpoint *wp0 = env->cpu_watchpoint[0];
+
+    /* Watchpoint 0 has priority over watchpoint 1 for the same hit. */
+    QEMU_BUILD_BUG_ON(MAX_NDBREAK != 2);
+    return !(wp0
+             && wp0 != wp
+             && wp0->itree.start <= wp->hitlast
+             && wp->hitaddr <= wp0->itree.last);
+}
+
 static void set_dbreak(CPUXtensaState *env, unsigned i, uint32_t dbreaka,
         uint32_t dbreakc)
 {
-- 
2.53.0


