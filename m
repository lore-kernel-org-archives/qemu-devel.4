Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5600A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b3smZFQF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxiP-0005Ag-Rm; Tue, 22 Dec 2026 06:07:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiI-0004tb-Po
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:28 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiG-0006BL-Va
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:26 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38abd922fc3so1131141eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937643; x=1798542443; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mojZwA/zP2Zv5G0+Bw9v7LSnB4/OVr6BU6rYFA4nD1E=;
 b=b3smZFQFYOM2/JJGnKkkVxwWOH0YGW5gR7muPufsizi4zdOVkddsXrZVxPSAhp1OX5
 WsN3/1Cbzvl7Rgwgd6GLqD5WILvHAIRLHR9bpGENNGabDiWlJOXo39AqRCMAig3xh/9b
 if2k+//Y6KXeTTzF7ajUDUVOP9OOQs3ThEz8uePG8bx3W3KZp3y3axMHHLXqQE3THpGR
 wnv5/IhmYHdwO2JBKQG0ZaN874VrKjTW3vVKHCWHUf5slEyLPeHgAfwiNRruSqBdxogM
 QAE+QkahOPiR5unjAZmQMl7r0e8PqP3+QndR93GsLwPwlNSHFbbo9XaKhgdWyZ7ULmFs
 8b0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937643; x=1798542443;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mojZwA/zP2Zv5G0+Bw9v7LSnB4/OVr6BU6rYFA4nD1E=;
 b=Gt9SD4fm7nqOLmI0rU6J23FuyJrG+QT7Vnc6ycx0L7bxyJBTjURWf2bEmd6mC6KMrF
 HIGu3S+EJvJjCilma8RDvluF4eTKBHQFuyh81qndXWjgnWuFMJOYE9iY74vlecUE2xFG
 niWPQMbrCNqeL0r+fFG4fhRhMRS7ehz7jR66nUMloBATghAbzBI4B1Pr53co/fRfDxVd
 PVsQcJ7B7j4Mbpqw6mC+t3491k08ltLDfKA3XaRwq3uxH1cHFnjFhuycTy64OPLKkG1T
 Asvyv7HlgJuVmO6HTErzCcpx7fVloAdgIst/tuh0oL7WxgiwwzTbn6qEqJ9vYiUigo5b
 AoUw==
X-Gm-Message-State: AB4q+uH/q3oZxDigX56bvmOTLYQfR1hb3qT5hqhWt0pO9eK8rBgDRAO9
 Wlm7QkM/pIxh1xuRFOzqsvg4UVqBJ5r/pj0jSYjjRBSg1jEwRMWPWrnP6DBKcz8hisZB3J6ksMo
 LZEHpTHY=
X-Gm-Gg: AZFdTZe6l6v+UFNOgZWULb+3lxVDtZ0PgbrLvTSG1ubJvsm/39oqQTfk5hXxmfH0iK1
 KkElICQVxx+Auii//A5c8olnykrhfFBs37LB7zjtVnPZqmT2d4/rRnftGbF0TXN/mjixSwzMSMo
 qpaZeXAHogV2bpo+iR6Gk7ya5XlnuEtvpSJb8ZIZ6Oc6WnzXRHg3KWxNhY3C4CIaAbCxw8YYE8t
 0NyVyecYSVfOQk6v0qzmGV+xmLS6r7evK3W1mjd59QVflpocBDLsAcA3ZjstvVMI2tW9QE6ofNt
 hsOWarZFu0vuxa/A9ccEuPrglg3mka30BolPrKQiwhftl7bR0O+twk6VAwXXrAJgwK7qDCM5uJo
 Dlqg8cNN1PAcJgvSG0E4zRAYaP0hL92/KjjcNx0QqWHuQxiis2/TnJkbwi+3Qz15OFYABvsQBP7
 9+BfX5Q4cCI4RFA+pg7vGBe4VTo/DDviL7fGUBN9xQB/JQe1lqJZzUyM12GYauB437/8y5B6SHC
 v4PPN6YpvT+5XZ/VTHHWp5f+IcPwzjhnzsAZ49pdlN49pZGAIeaAHQekHL20khHhM9QWRnek0c9
 JoZqpUqg3iY4G8Xz0qE39j8NL2UVWSmoGRoHXOBYbNWAqEYgjn3jk3o=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id
 5a478bee46e88-38b181e6c60mr2111980eec.2.1797937643353; 
 Tue, 22 Dec 2026 03:07:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 40/52] target/xtensa: Restrict xtensa_breakpoint_handler to
 system mode
Date: Tue, 22 Dec 2026 22:01:23 +1100
Message-ID: <20261222110135.3769238-41-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/cpu.h    | 2 +-
 target/xtensa/cpu.c    | 2 +-
 target/xtensa/helper.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 7e1f10366d..5ed070657b 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -594,6 +594,7 @@ void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                       MemTxResult response, uintptr_t retaddr);
 hwaddr xtensa_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
+void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
 #endif
 void xtensa_cpu_dump_state(CPUState *cpu, FILE *f, int flags);
 void xtensa_count_regs(const XtensaConfig *config,
@@ -623,7 +624,6 @@ void xtensa_translate_init(void);
 void xtensa_translate_code(CPUState *cs, TranslationBlock *tb,
                            int *max_insns, vaddr pc, void *host_pc);
 void **xtensa_get_regfile_by_name(const char *name, int entries, int bits);
-void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
 void xtensa_register_core(XtensaConfigList *node);
 void xtensa_sim_open_console(Chardev *chr);
 void check_interrupts(CPUXtensaState *s);
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index c193396928..ba8ed91e6d 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -339,7 +339,6 @@ static const TCGCPUOps xtensa_tcg_ops = {
 
     .initialize = xtensa_translate_init,
     .translate_code = xtensa_translate_code,
-    .debug_excp_handler = xtensa_breakpoint_handler,
     .get_tb_cpu_state = xtensa_get_tb_cpu_state,
     .restore_state_to_opc = xtensa_restore_state_to_opc,
     .mmu_index = xtensa_cpu_mmu_index,
@@ -353,6 +352,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .do_transaction_failed = xtensa_cpu_do_transaction_failed,
     .do_unaligned_access = xtensa_cpu_do_unaligned_access,
     .debug_check_breakpoint = xtensa_debug_check_breakpoint,
+    .debug_excp_handler = xtensa_breakpoint_handler,
 #endif /* !CONFIG_USER_ONLY */
 };
 
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 02627ada7c..aa012068de 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -206,6 +206,7 @@ void xtensa_register_core(XtensaConfigList *node)
     g_free((gpointer)type.name);
 }
 
+#ifndef CONFIG_USER_ONLY
 static uint32_t check_hw_breakpoints(CPUXtensaState *env)
 {
     unsigned i;
@@ -249,7 +250,6 @@ void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
     }
 }
 
-#ifndef CONFIG_USER_ONLY
 void xtensa_cpu_do_unaligned_access(CPUState *cs,
                                     vaddr addr, MMUAccessType access_type,
                                     int mmu_idx, uintptr_t retaddr)
-- 
2.53.0


