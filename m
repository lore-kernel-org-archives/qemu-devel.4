Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1D7606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hQoMGyFm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxiV-0005PI-Qg; Tue, 22 Dec 2026 06:07:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiN-00050Y-3r
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:32 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiK-0006uy-CR
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:30 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so1570256eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937647; x=1798542447; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rPr+mA0p3ru+/SvSV8QMq1YHQb8Ak3yJ1NewKxcHKUs=;
 b=hQoMGyFmHT/AKZlQLdDgv9ZW4IufWzAU8JrUNuKLLe38CWbmh2qEmTjtADn35NvBVp
 /EG0OnE0e9Wp6EMVLyCMb/nSxeKMrL8gtVqPjpArpwG++F4qewpoEnkG7F+qD8sEecD+
 pg9ip2sU2/vsGIHJG6Vf2564Q2p/2Edbxp8KxVtV5Lt9hAQhMzOaWasBv5/jI14GBAyh
 h9BH1IcMBOgroy6KT+qT7atyrepcJGki8eUB3eArIswzzHntAbLg51ulsisBImE5M+d7
 zj7SftEuRwOfBH04nqLOvmHpvVxeT8ACLm7LHZB6Ay6pR2DZe0E29+68li9A72C/pw+1
 00sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937647; x=1798542447;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rPr+mA0p3ru+/SvSV8QMq1YHQb8Ak3yJ1NewKxcHKUs=;
 b=NWbJZ7+zc7F7DdWVkKM0aAJ8WWIOmG4KO04zU3j2gLhTTXiPUxzF0aRw4FG43ShJpm
 tgae+nf94/htPR7nHimPFxN4Y2TGV/TiGkvytKlo+sdVhIPuaLy/2Sh59kBh/wdLnhs4
 NbYGz4Bjc8b9FQcNQ8M9y7upWdbP3sMz+tk0qTuowh+OqfYiRFWzEpxlpoFPRcdCXB6R
 DpTLzr80Jl94UU5uTQz/x3gw2+mrbots5/x+CvrHpm0UMT3Xn7sZBhCUZbGMX2BOSl2r
 QeesbRzdNmX8xkpAaAa8Rr3DoeeqoggDJIozYKXNGVkrH8ISKWmqIq5DJ02CEZazq2GJ
 6jCg==
X-Gm-Message-State: AB4q+uGabhQf90eYVRv4C+1WO8RluaKgs+vBahT84QzPOHGh1pC7JVx9
 aHk0dtp2IWLiXDjhwX3+VNiSnVr+U9YAuwlVX98R1PDjNyb9tBmedQAGlyDu2e5s/H78f7m3VbP
 T2653Gf8=
X-Gm-Gg: AZFdTZdmLNkLSP6UQ1jZtb7065RWDVVZtA+1Ub0he3xWbl4BoVTpwExt8SJ4AegZ9pZ
 k7NAZkteJ3pfNpdOqORw2sCQA6k/BpXKHgs629dIZdMNsmPVHXI3gPuSzy6+uMVpTJApLe5ZUKB
 pQaRhGMLJLjlnrLSYhBQ4yBxbomWbcs5RYZ+DCVF9GRQpaKFT3unqGotoWedokwWzL8B8hbYhan
 eFyEk0MEgigCXb8QOfgmo6UEs7wTvDOg64DQcwX39y2cjE86dKGaFHYNnVi8brnGsvfLo+vYfdh
 7lSChz71j1eYPpA6D4vn+X1uMupaLAsi/Bme9texDHyuQSq+h1YJFfZMKnSJrUUkoJCeu+YUHBk
 ddm/DarZUEEMQ1kg873PcPnn9gLaWgiso14fDIAsiUEJjFekDBS7tZoHj4M2izvCU/OJzWJG0gj
 qLMhWkSotCi5k7coBKZH1NxtpChQ2fCx+j9m3+uYBAVq2pcE7S4ZAx/K7A+FSGtSQyy+7iEKEtf
 5+d9sp1AKRGSH52nwTa+UXHaypWbfTsOp804XNyArJ74XG6VIKSoPmO2lOakHrL8znn7C4cK3Wv
 FozgPIk8nFm6lK0+wrRH3eHejJmtVONKbZmgJq4L6rOJSDvO4zpLwtDVGQmrVnI0yGU2CNZ/nmh
 y
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id
 5a478bee46e88-38b278d05d0mr2173791eec.14.1797937646721; 
 Tue, 22 Dec 2026 03:07:26 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:26 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 41/52] target/xtensa: Rename xtensa_breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:24 +1100
Message-ID: <20261222110135.3769238-42-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename to xtensa_cpu_debug_excp_handler, since it also handles
watchpoints, and that's the name of the tcg_ops cpu hook.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/cpu.h    | 2 +-
 target/xtensa/cpu.c    | 2 +-
 target/xtensa/helper.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 5ed070657b..e8a623dac2 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -594,7 +594,7 @@ void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                       MemTxResult response, uintptr_t retaddr);
 hwaddr xtensa_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
-void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
+void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit);
 #endif
 void xtensa_cpu_dump_state(CPUState *cpu, FILE *f, int flags);
 void xtensa_count_regs(const XtensaConfig *config,
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index ba8ed91e6d..82fe9b28c0 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -352,7 +352,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .do_transaction_failed = xtensa_cpu_do_transaction_failed,
     .do_unaligned_access = xtensa_cpu_do_unaligned_access,
     .debug_check_breakpoint = xtensa_debug_check_breakpoint,
-    .debug_excp_handler = xtensa_breakpoint_handler,
+    .debug_excp_handler = xtensa_cpu_debug_excp_handler,
 #endif /* !CONFIG_USER_ONLY */
 };
 
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index aa012068de..7643e97b2c 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -220,7 +220,7 @@ static uint32_t check_hw_breakpoints(CPUXtensaState *env)
     return 0;
 }
 
-void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
+void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUXtensaState *env = cpu_env(cs);
 
-- 
2.53.0


