Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5671D606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k2+IWHWj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfd-00084j-O6; Tue, 22 Dec 2026 06:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfJ-0005hh-0o
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:21 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfF-00023k-PN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:19 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38aa42d64daso1180051eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937456; x=1798542256; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yH7gJ0ZxUpRRY+9a1H7Mt0dIhOKoK2NyfV348aXHojY=;
 b=k2+IWHWjThoLRwOxQ2Zcv2+k7OARu/UEaSyKcJXCNSnvedSefppGtMMmopADzd22NT
 2T43lF2vlGiUWhLU2x75gbPjpHjV8NGA+0XOnQlK+6QKZZzaWK9ipA0IyqwcPYlookJ2
 rQb/OC8uIOUqpgV7GfKSZ7SJROC6QZtGm5m2vT5r5dbVnwnOmKB80mN3o5X4i8EgZ4hX
 lxW7AyrptRJKSBmEtzBfsg1CwByEYBLYmpSPqEcws8PxoFu3Lp6dNfN/z6xBf4yw8CmW
 sbwcHTh2VEBDwgULD+WaluxLuHlUwRUWL4e6uuZmUWIZ2f13GNsuqJuaMqZwPBYqJkin
 YIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937456; x=1798542256;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yH7gJ0ZxUpRRY+9a1H7Mt0dIhOKoK2NyfV348aXHojY=;
 b=DhcodXHp+XAVQC4ml71p4/lKSJI2VW2yJusi0VyNMNr3/wdMiojJJZYYrfxs9VJGPH
 Htm/EOjKkptdLSDONGPFwBzwy7d+Dt5lxnSinStbiFAs716EyLGdSHR1w+70fNRKlorw
 MlWtkbNz9Tp6D3HlXJ7a2uFDRAll+7z674do1UP15ca4YTca9kcniVdSAg2EJf4nwcEk
 w6tzgLYAzOCN4CJXZ6Az9wODD7CkMRjDoVMTpvjnU/2ycupsSGbFBcmnr66/sIorxKfp
 dxY79MsAKXT2znPOb3qwyUQx2sFYpKFShhT3r2LNc+DnI6yr+zk2jpEXHEV0OPE5VDfU
 BPGw==
X-Gm-Message-State: AB4q+uE2Ok1YCy70rlfuxPxgYDPk38QtoIks3d/5AHq9v96TAuyiHoyL
 JDEPLP+zD2Dn8vmmSpZep1BW2fGh+/WOsWmkVHsIxF47iGg86nQ/umAEKubHyAq8C2oCRlncvCg
 U5MdCum4=
X-Gm-Gg: AZFdTZcui1G/LFI0Ie1ggv08kg+q8Rau82Fc5/+r8uEfUNLX1A4ZVpuN2HBBJVc5Sh4
 2O3VpaSvKGAHW0C3Yi38cBTuhr4r6TCpeKoWBZjbNhZ/75fbYbGMtKScMq63Rz97T0oCX4bUWlt
 tmEgXTmzZsPtgugF5aRrwZ41AHnBz8E4488oG5UcTUKCu11bjQ9agiRrsCTaJmHlCNjQaGh3+Az
 bfORvGt0Drgx4IvghtpWb3wy+BVtadQSpZa+tFFhC/i0976Ep454fhtzWXIW3vosc0K7nw99YNg
 z6QiA0DnBKsmMgV9wE0Nw8RT/gGd7ISis3p55SHQHjWSA7m4JGHGDwb4oeFpQWwDUJRMGUKzMdC
 A9ddw29BRMqXaDxvYp08VGkoFJmdwJL6ps35X2je2uCmO309iU2solKXIsabUVCD1jfbNxde4U9
 TYy3cd1QpQB/U8ubTbF+LDtwm8K3zlp1QAFdvIc16nNTNJc5vQ48yd9REaIqYXt7tf/hw1YXxw0
 R4ibCWD7ca3LhkNanr3G9J7a32sAHGt76VBvhMp5uWXWkw4OfyXpctwhMkbwdS9Tjdf2iB+ptke
 KWWcPwe7242Pcqy01QE4rnSl/YD+ihs/8uGRJReO4aksWzAdbDPRZzo=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr2579268eec.27.1797937455872; 
 Tue, 22 Dec 2026 03:04:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 39/52] target/riscv: Merge riscv_cpu_debug_check_{break,
 watch}point
Date: Tue, 22 Dec 2026 22:01:22 +1100
Message-ID: <20261222110135.3769238-40-richard.henderson@linaro.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These functions are identical.  Rename to
riscv_cpu_debug_check_bp_wp and install in both target hooks.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.h   |  3 +--
 target/riscv/tcg/debug.c   | 12 +-----------
 target/riscv/tcg/tcg-cpu.c |  4 ++--
 3 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/target/riscv/tcg/debug.h b/target/riscv/tcg/debug.h
index 03cc6740a4..063e508dab 100644
--- a/target/riscv/tcg/debug.h
+++ b/target/riscv/tcg/debug.h
@@ -148,8 +148,7 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val);
 target_ulong tinfo_csr_read(CPURISCVState *env);
 
 void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit);
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
-bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp);
+bool riscv_cpu_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *bp);
 
 void riscv_trigger_realize(CPURISCVState *env);
 void riscv_trigger_unrealize(CPURISCVState *env);
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 282478554d..1886fa2d97 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1023,7 +1023,7 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     do_trigger_action(env, DBG_ACTION_BP);
 }
 
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
+bool riscv_cpu_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *bp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
@@ -1033,16 +1033,6 @@ bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return trigger_common_match(env, trigger_type, i);
 }
 
-bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
-{
-    RISCVCPU *cpu = RISCV_CPU(cs);
-    CPURISCVState *env = &cpu->env;
-    int i = wp->id;
-    trigger_type_t trigger_type = get_trigger_type(env, i);
-
-    return trigger_common_match(env, trigger_type, i);
-}
-
 void riscv_trigger_realize(CPURISCVState *env)
 {
     int i;
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524..86a22da0bd 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -312,8 +312,8 @@ const TCGCPUOps riscv_tcg_ops = {
     .do_transaction_failed = riscv_cpu_do_transaction_failed,
     .do_unaligned_access = riscv_cpu_do_unaligned_access,
     .debug_excp_handler = riscv_cpu_debug_excp_handler,
-    .debug_check_breakpoint = riscv_cpu_debug_check_breakpoint,
-    .debug_check_watchpoint = riscv_cpu_debug_check_watchpoint,
+    .debug_check_breakpoint = riscv_cpu_debug_check_bp_wp,
+    .debug_check_watchpoint = riscv_cpu_debug_check_bp_wp,
 #endif /* !CONFIG_USER_ONLY */
 };
 
-- 
2.53.0


