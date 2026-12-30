Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969F0606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=gEAriaVK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiuLa-0004at-F1; Wed, 30 Dec 2026 09:08:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiuLQ-0004WA-NX
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 09:08:01 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiuLO-0001od-Nr
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 09:08:00 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so42722805e9.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 06:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798639676; x=1799244476; darn=nongnu.org;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=c47UfCCWSONXTYkzp3Iw6RMtxU+X9JW6aDwr1c+x89E=;
 b=gEAriaVKTGDbWJ9U+1xlhjI4Nd19FMTriF2hxnGW1e2zOsNkaV5DGHCrzhXWNSvNMp
 +tlK1S/t2Ng+x2P6pxE7c76SkPNoUzXoC8SV3f73B6tCD3BnTOg9Ya308DzSMUWDINHX
 jp/dmdCvLayXyH24xAchBbIu+UuLBMM/oI7vWaOIRSFr4kjqO9Qz4PUvfK1pVrqHIT7P
 C9XPOZRqgvqTFibhwysoPlHeu4VtSUArag/R3mf0zNLQ+4DUSd+Z7K0PfEv/BAo5yz6U
 YUp6jv680VMpUUTAX4PhZdG/GX2l65x7PT2V0Z7GmF0bR3wyeoY8zLNJoYRLR99Dy4Ru
 BvAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798639676; x=1799244476;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c47UfCCWSONXTYkzp3Iw6RMtxU+X9JW6aDwr1c+x89E=;
 b=M+FSlTLbn3x4QML3OdMTDDCdeqNc4C3BtmujRg7UMJnqhgjNZP1Q+JRET61/B+biux
 Jn6PF/8IBeztlgY9m68cZ80dz/n87uHlG9qoFjMPg4lWVChI5aGoC/JWR4WVcv80NJ/i
 qtsO9sFfPqOUMMqxbPfWDTb2IH92++II4/2K5xsKybIXIdQbbYpS1JLaYoAna5u/NVvK
 Douh/fv3QREnq+H52sN80Pxp1ji0KGtC0i4HBU9JGeGb5ZwMHxadGl9cLHTr5vg6Cl8b
 c3JyS1tf5IPQggxCxg7vDFVPExDnOvuqMVP4REiDqza1iVQOpeBz/KFoBer8XJy3uMGa
 l/TQ==
X-Gm-Message-State: AB4q+uFLyl7btqCu2EN1gpQbjpaaX4HZOCN7ZtpmZ17O+elz3qFCZE9r
 prn5Gu1TnPRmpcGUVcqoggDP4L4es49iMEnXf7OHrgoW6rqd8YM1/pdMBYTxRyfOBvvxovSsoUm
 TOKNB
X-Gm-Gg: AZFdTZdZHufSQtN+kjC4pMmei5iGtEVQeaXrz7Nf5GC5ujjKSKJwUXHo/bIMxA0D2MS
 8EIrAcSqt4vbsDCV390lIXHWVZE/X0KB9EDaojowFHVJ/ltbLwLsFxjCam7HRh6X0E66YQtpLG+
 wOOnE1+wDLn2i6Z0WBAMyo9N1gdqMnUcWK9QaYVB1y8+rpl6dfoQzkcBHVuplOGYBwrM9BXV7EH
 JscdaHpi87GbPieeUHuldDQ9gVbfA5KnvczG8aT6BkrpiO1X8pJ9agzwhUOLUqdyFKaYhd0KMla
 MiruDrCdwov4gOrBeiPI/COFRu9FUWfZ1XFrfiAoLnWrA4ah+VM10Tn5sumd7dXZldP4/AYOJ5U
 lWphwiGL1HPdHdfUhIK+BmcfQkm3jWj9qTZCP1WwIyrC2H0JlF/8Per/xNnhnkGhprvKwJhvIdu
 jXugpFQpA9SwXbHvJPKEeHpkX5veJTy4tpPHIgWHstNxgx14G75c5AVzIPBvFeFlmanFxf8146h
 pCqQGEdaKtedfa0ndXvOW5yaebfDPCAv22wujBCDJFmGL/43qdvVoSnD2nfqxnNMn6inAij7X0U
 58gEj3TwDqb7fyMrst1dxJIbfGYKczhF5Pu95fAeeaPcr8frEVbzeE7MqpqjvA==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id
 5b1f17b1804b1-4bdcf8ed148mr416597505e9.34.1798639676326; 
 Wed, 30 Dec 2026 06:07:56 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm65099878f8f.38.2026.12.30.06.07.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 06:07:55 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH 2/2] tests/tcg/riscv64: test Zcmp push and pop in U-mode with
 UXL = 32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 19:07:52 +0500
Message-ID: <179863967229.2362783.17889445230236230659@10xengineers.ai>
In-Reply-To: <179863545110.2173482.14206466289824852366@10xengineers.ai>
References: <179863545110.2173482.14206466289824852366@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x32b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Run cm.push, cm.pop and cm.popretz in U-mode with UXL = 32, so that the
effective XLEN is smaller than the target's. Check the new sp, the
stored and the restored registers, and that cm.popretz returns with
a0 = 0.

The Zcmp instructions are emitted with .half, so the test does not
depend on assembler support for Zcmp.

Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 tests/tcg/riscv64/system/meson.build |   7 ++
 tests/tcg/riscv64/test-zcmp-uxl32.S  | 132 +++++++++++++++++++++++++++
 2 files changed, 139 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-zcmp-uxl32.S

diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e..848effbe 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -75,6 +75,13 @@ tests += {
   }
 }
 
+tests += {
+  'test-zcmp-uxl32.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv64,zcmp=true,d=false,zcd=false', qemu_args],
+  }
+}
+
 tests += {
   'test-sdext-sigill.S': {
     'cflags': cflags + ['-march=rv64gcv'],
diff --git a/tests/tcg/riscv64/test-zcmp-uxl32.S b/tests/tcg/riscv64/test-zcmp-uxl32.S
new file mode 100644
index 00000000..6c57c3c0
--- /dev/null
+++ b/tests/tcg/riscv64/test-zcmp-uxl32.S
@@ -0,0 +1,132 @@
+/*
+ * Test Zcmp cm.push / cm.pop / cm.popretz in U-mode with UXL = 32.
+ *
+ * With an effective XLEN of 32 on a 64-bit target, the stack pointer
+ * used by cm.push and cm.pop must still be read from sp. Before the fix,
+ * translating these instructions hit "temp_load: code should not be
+ * reached" (gitlab issue 3979).
+ *
+ * The code below is assembled for RV64, but runs with XLEN = 32, so the
+ * stack adjustment of each instruction follows the RV32 rules: 16 bytes
+ * for {ra, s0-s1} with an spimm of 0. The constants need only lui, so
+ * that no RV64-only instruction such as addiw is emitted for U-mode.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norelax
+	.option	norvc
+
+/*
+ * Emitted with .half so that the test does not depend on assembler
+ * support for Zcmp. Encoded for RV64, as the assembler sees it.
+ */
+#define CM_PUSH_RA_S0_S1_M32	.half 0xb862	/* cm.push {ra, s0-s1}, -32 */
+#define CM_POP_RA_S0_S1_32	.half 0xba62	/* cm.pop {ra, s0-s1}, 32 */
+#define CM_POPRETZ_RA_S0_S1_32	.half 0xbc62	/* cm.popretz {ra, s0-s1}, 32 */
+
+#define MSTATUS_MPP	(3 << 11)
+#define MSTATUS_UXL	(3 << 32)
+#define UXL_32		(1 << 32)
+
+	.text
+	.global	_start
+_start:
+	lla	t0, mtrap
+	csrw	mtvec, t0
+
+	/* Let U-mode access all of memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0x1f		/* NAPOT, RWX */
+	csrw	pmpcfg0, t0
+
+	/* MPP = U, UXL = 32, in a single write. */
+	csrr	t1, mstatus
+	li	t0, MSTATUS_MPP | MSTATUS_UXL
+	not	t0, t0
+	and	t1, t1, t0
+	li	t0, UXL_32
+	or	t1, t1, t0
+	csrw	mstatus, t1
+	csrr	t1, mstatus
+	li	t0, MSTATUS_UXL
+	and	t1, t1, t0
+	li	t0, UXL_32
+	bne	t1, t0, fail		/* UXL = 32 not supported */
+
+	lla	t0, user
+	csrw	mepc, t0
+	lla	sp, stack_top
+	mret
+
+	/* U-mode, XLEN = 32. a0 = 0 on success. */
+user:
+	li	a0, 1
+	mv	s2, sp
+	li	ra, 0x0a0a0000
+	li	s0, 0x10101000
+	li	s1, 0x11111000
+	CM_PUSH_RA_S0_S1_M32
+	addi	t0, s2, -16
+	bne	sp, t0, 1f
+	lw	t0, 12(sp)
+	li	t1, 0x11111000
+	bne	t0, t1, 1f
+	lw	t0, 8(sp)
+	li	t1, 0x10101000
+	bne	t0, t1, 1f
+	lw	t0, 4(sp)
+	li	t1, 0x0a0a0000
+	bne	t0, t1, 1f
+
+	li	ra, 0
+	li	s0, 0
+	li	s1, 0
+	CM_POP_RA_S0_S1_32
+	bne	sp, s2, 1f
+	li	t0, 0x0a0a0000
+	bne	ra, t0, 1f
+	li	t0, 0x10101000
+	bne	s0, t0, 1f
+	li	t0, 0x11111000
+	bne	s1, t0, 1f
+
+	/* cm.popretz returns to the popped ra with a0 = 0. */
+	lla	ra, 2f
+	CM_PUSH_RA_S0_S1_M32
+	lla	ra, 1f
+	CM_POPRETZ_RA_S0_S1_32
+1:
+	ecall				/* a0 != 0: fail */
+2:
+	bne	sp, s2, 1b
+	ecall				/* a0 = 0: pass */
+
+	/* Any trap other than the ecall from U-mode is a fail. */
+	.balign	4
+mtrap:
+	csrr	t0, mcause
+	li	t1, 8			/* ecall from U-mode */
+	beq	t0, t1, _exit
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
+	.space	256
+stack_top:
-- 
2.43.7


