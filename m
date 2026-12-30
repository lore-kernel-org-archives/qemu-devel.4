Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AFF606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=a1KtLaAQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xixYx-00014z-0O; Wed, 30 Dec 2026 12:34:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xixYg-00014K-5S
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:33:54 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xixYd-00014S-Ot
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:33:53 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so51599305e9.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798652029; x=1799256829; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xsplgt5NkTrShT5ppM4i5xnN70iiNKq8O11TOx8CvHc=;
 b=a1KtLaAQIGcrjDvSvj+8LSPzxgqc5nidU4BBgxGcYGas5BjgiChHpkMreV4uynYlf9
 yB9k8MP4oHzkmBQjYRMGemrZWSWglKQBNsAurGI7t4D5ILc0dJ9vrqUnQ8yPhi8U7mjT
 ko2KcPPbktpD4b97eip0O2d37o44wlU/rEGykESZE45ZFB5aYFUtMqUnEsgZ72nn/N0/
 qCpGslqvlkEHI5TgfxZ0ksOCHD3rKjbj8d1vb71ItPrVb/4FImmsNGbftHhDViTNJXKv
 MaUR9YTw8tpZgV/RXpRRpqoXYJumImJOR3yiRY+WVPEpBH5NB+4ZfDhiOxGkYPxp7Pz4
 060w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652029; x=1799256829;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xsplgt5NkTrShT5ppM4i5xnN70iiNKq8O11TOx8CvHc=;
 b=a0KPYWVU7qOM5GFLjuTvX5eY0nffBeGfFJsZ2+XMoK7ziz+lBLaFxoalivDXNEUSNB
 8gxVK8fILC9Ug+vmqlbYk3aAImKw3O7tOiqPM1yYRcN/X4yJW8/o90zyh6ax765e4Xj+
 wxI+j9Z9tVusPyXc2vJzruzspPATA8amOOMji85bVbNfNi8A94u8DvYaK0tFE3VtJElE
 GmWbki9GVeH9jmWlc60SnW1whZXbD1+zQUrOzTUA5d1hKFF8j0lJDwaPPEVJnLUVNCHf
 uq0sfjLrqxmyQcmsZ3wEm1l3ZZGoUkQt+bKIK49OBlnoXwy4i2yh66FP+HkyjSRvvSSM
 IDGA==
X-Gm-Message-State: AB4q+uEu3SC/aHzyhPlfDQkGQH58lqvCClFt0GZBAPnMstK9V+2iUbsY
 rzAvouAiOOjmi5nufbusd+tIaiUScOYXRjVEBmgewaZT41arM2ZfB1bUWwv9U5GLQWprvJP7LVB
 B67nj
X-Gm-Gg: AZFdTZfX0X5vGXT+Aan2BDC4WsLIV3nOHFAepVioEQkovy+Jbh/DAfQwMSC1G3s4IC9
 b0EGDEDLpHEjAPPoMWS+JJGj8N3etuXsbRQMj/mAGit4nqABZNFHCQJihEGJccCPu5XAlanNxrj
 RyjfYxeZu7TwFie1jw2h+cAJqIZXM6xTC9PwGk9nCg13fgd2rlHOg+Q/2+C4USmPP43C+8lM754
 R8F+5R6lqm70W9ZEvXt75AIQlrIoA67R+bGS8W67vhQnpQgHTAPL9zVnfRhwcPA5UObasAzZ4ze
 se1NkJzRNlmbRPsJiTMsHVT72oa+1AEvmMfpkptPYnKRGLYsP12jjde27PAacOXn0IqtptCn7Ej
 +h5Xb7F49U8sSeW8vhCeLOLV4gfoj2Kyv61UAvKHG6ELw2xYfBWSoAhviD5/pKfOmw/DvP2HdFV
 M09209Wv8AgUCmMtvuCzNouzhBGo7vaHjx/L6SFJxg+uOvWNTwxRfYS1YnIC39hyRHAphEFRnEU
 j8NRgrI/vSsDL6XZbAiL1RjBUk6IKtetE6qe+MR/92utYK4OHYhUgir1xIO42YNKOa7IuGHcLuO
 FcpPpkaFlEzwKTTgjWKD7VrSJyKkf7g+EWuVeUhCTBRRPsy5B+L3lIWiNcDR
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bdcf8b79d0mr458814185e9.6.1798652029211; 
 Wed, 30 Dec 2026 09:33:49 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm734939725e9.1.2026.12.30.09.33.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:33:48 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: set GVA for address traps taken from V=1
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 22:33:45 +0500
Message-ID: <179865202597.3179887.1639362341806787850@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The hypervisor spec says that for any trap (breakpoint, address
misaligned, access fault, page fault, or guest-page fault) that writes
a guest virtual address to mtval or stval, GVA is set to 1.

For these causes, riscv_cpu_do_interrupt() sets GVA from
env->two_stage_lookup only. That flag is set by riscv_cpu_tlb_fill(),
riscv_cpu_do_transaction_failed() and riscv_cpu_do_unaligned_access(),
but some faults are raised directly with badaddr set:

- instruction address misaligned on a jump (gen_exception_inst_addr_mis)
- misaligned SC, and SC to an MMIO address (sc_probe_write)
- cbo.clean/flush/inval to an MMIO address (check_zicbom_access)

Taken from VS-mode or VU-mode, these write a guest virtual address to
mtval or stval, but leave mstatus.GVA or hstatus.GVA at 0.

Any address written to tval for a trap taken from V=1 is a guest
virtual address, so also set GVA when V was 1. two_stage_lookup is
still needed for HLV/HSV from V=0.

Add a test that takes each of these traps from VS-mode to M-mode and
checks mcause, mtval and mstatus.GVA, plus a misaligned sc.w from
M-mode that must leave GVA clear.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5270
Fixes: ec352d0cab58 ("target/riscv: Add proper two-stage lookup exception detection")
Fixes: a703a1fd9529 ("target/riscv/tcg: use 'write_gva' to write mstatus.GVA")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/cpu_helper.c                 |   4 +-
 tests/tcg/riscv64/system/meson.build          |   6 +
 tests/tcg/riscv64/test-mstatus-gva-vs-traps.S | 157 ++++++++++++++++++
 3 files changed, 165 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-vs-traps.S

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index fa891a9b..9e1ff18b 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2247,7 +2247,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             if (always_storeamo) {
                 cause = promote_load_fault(cause);
             }
-            write_gva = env->two_stage_lookup;
+            write_gva = env->two_stage_lookup || env->virt_enabled;
             tval = env->badaddr;
             if (env->two_stage_indirect_lookup) {
                 /*
@@ -2271,7 +2271,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
         case RISCV_EXCP_INST_ADDR_MIS:
         case RISCV_EXCP_INST_ACCESS_FAULT:
         case RISCV_EXCP_INST_PAGE_FAULT:
-            write_gva = env->two_stage_lookup;
+            write_gva = env->two_stage_lookup || env->virt_enabled;
             tval = env->badaddr;
             if (env->two_stage_indirect_lookup) {
                 /*
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e..7865838c 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -212,6 +212,12 @@ tests += {
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
 
+  'test-mstatus-gva-vs-traps.S': {
+    'cflags': cflags + ['-march=rv64gcvh'],
+    'qemu_args': ['-cpu', 'rv64,h=true,c=false,zca=false,zcd=false,zicbom=true',
+                  qemu_args],
+  },
+
   'test-hs-csrs-vs-trap.S': {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
diff --git a/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S b/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S
new file mode 100644
index 00000000..6dfe4e03
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S
@@ -0,0 +1,157 @@
+/*
+ * Test that traps from VS-mode which write a guest virtual address to
+ * mtval also set mstatus.GVA, and that the same traps from M-mode leave
+ * it clear.
+ *
+ * Covered: misaligned jump target, misaligned sc.w, sc.w and cbo.clean
+ * to an MMIO address. These faults are not raised through the TLB fill
+ * or unaligned access hooks.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUS_MPP		(3 << 11)
+#define MSTATUS_MPV		(1 << 39)
+#define MSTATUS_GVA		(1 << 38)
+#define ENVCFG_CBCFE		(1 << 6)
+
+#define CAUSE_INST_ADDR_MIS	0
+#define CAUSE_STORE_ADDR_MIS	6
+#define CAUSE_STORE_ACCESS	7
+
+#define MMIO_ADDR		0x10000000	/* virt UART */
+
+/* cbo.clean (a0) */
+#define CBO_CLEAN_A0		.word 0x0015200f
+
+	.option	norvc
+	.text
+	.global	_start
+_start:
+	lla	t0, mtrap
+	csrw	mtvec, t0
+	csrw	medeleg, zero
+
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f		/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	li	t0, ENVCFG_CBCFE
+	csrs	menvcfg, t0
+	csrs	henvcfg, t0
+	csrw	hgatp, zero
+	csrw	vsatp, zero
+
+	/*
+	 * Each case sets:
+	 *   s1 = expected mcause, s2 = expected mtval,
+	 *   s3 = expected mstatus.GVA, s4 = where mtrap continues.
+	 */
+
+	/* Misaligned jump target from VS-mode. */
+	lla	s2, target
+	addi	s2, s2, 2
+	li	s1, CAUSE_INST_ADDR_MIS
+	li	s3, MSTATUS_GVA
+	lla	s4, 1f
+	lla	a0, vs_jump
+	j	enter_vs
+1:
+	/* Misaligned sc.w from VS-mode. */
+	lla	s2, buf
+	addi	s2, s2, 2
+	li	s1, CAUSE_STORE_ADDR_MIS
+	li	s3, MSTATUS_GVA
+	lla	s4, 1f
+	lla	a0, vs_sc
+	j	enter_vs
+1:
+	/* The same from M-mode: GVA must be clear again. */
+	lla	s2, buf
+	addi	s2, s2, 2
+	li	s1, CAUSE_STORE_ADDR_MIS
+	li	s3, 0
+	lla	s4, 1f
+	mv	a0, s2
+	sc.w	t0, zero, (a0)
+	j	fail
+1:
+	/* sc.w to MMIO from VS-mode. */
+	li	s2, MMIO_ADDR
+	li	s1, CAUSE_STORE_ACCESS
+	li	s3, MSTATUS_GVA
+	lla	s4, 1f
+	lla	a0, vs_sc
+	j	enter_vs
+1:
+	/* cbo.clean to MMIO from VS-mode. */
+	li	s2, MMIO_ADDR
+	li	s1, CAUSE_STORE_ACCESS
+	li	s3, MSTATUS_GVA
+	lla	s4, 1f
+	lla	a0, vs_cbo
+	j	enter_vs
+1:
+	li	a0, 0
+	j	_exit
+
+	/* mret to the VS-mode code at a0, passing s2 in a1. */
+enter_vs:
+	li	t0, MSTATUS_MPP
+	csrc	mstatus, t0
+	li	t0, (1 << 11) | MSTATUS_MPV	/* MPP = S, MPV = 1 */
+	csrs	mstatus, t0
+	csrw	mepc, a0
+	mv	a1, s2
+	mret
+
+vs_jump:
+	jr	a1
+vs_sc:
+	sc.w	t0, zero, (a1)
+	ecall
+vs_cbo:
+	mv	a0, a1
+	CBO_CLEAN_A0
+	ecall
+
+	.balign	8
+target:
+	nop
+	nop
+	ecall
+
+	.balign	4
+mtrap:
+	csrr	t0, mcause
+	bne	t0, s1, fail
+	csrr	t0, mtval
+	bne	t0, s2, fail
+	csrr	t0, mstatus
+	li	t1, MSTATUS_GVA
+	and	t0, t0, t1
+	bne	t0, s3, fail
+	jr	s4
+
+fail:
+	li	a0, 1
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026		/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20		/* TARGET_SYS_EXIT_EXTENDED */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
+	.balign	16
+buf:
+	.space	16
-- 
2.43.7


