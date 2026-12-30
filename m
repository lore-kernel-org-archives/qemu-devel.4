Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5797C606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=KYD8RtXs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xipfK-00059a-PD; Wed, 30 Dec 2026 04:08:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipfI-00058b-Re
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 04:08:12 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipfG-0008Un-Mx
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 04:08:12 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so3234482f8f.2
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 01:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798621689; x=1799226489; darn=nongnu.org;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NcAYL6fBt3lR2oJehwWICBLgz8Ioq5Upi+mNwQhi/RI=;
 b=KYD8RtXsVYhXvzQVOMhZbdcj57aLp+q9kCVgvJm+Bc6u6rBw1EpyafcjEgbyZ5AdPF
 YNxI7bSxlEpgW/x/X0jZtCEqsZsmoRTW6iz195QsNzRsYRBjq+rQYy9OJDaCXrkXfnAH
 8dM02sYueGKc+UbJvICx6yJIsNZW9OUAetKYNY8Cn5SeRamEaFyu4bJXNcX2+HBX0uYa
 iXwexJeYg4HX9hFWZ9jeDZVagI8fJ0lJEJc2mLWcoe17IiB7/XorJm9fLMxT0jcf5iP4
 dLSvy3245U6FDcVFUdOQuz4w33jnq5/4A3PMdZgPE+fkSWXbIa2bqOHfas/jDYRrAugD
 dIyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798621689; x=1799226489;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NcAYL6fBt3lR2oJehwWICBLgz8Ioq5Upi+mNwQhi/RI=;
 b=bBmDo/hRKTRLrs6tTI3MhFrxtSQNvgIlXxEvuMOBWhzVqCscAtlkQ15W8e4YuQAFha
 x5OAnpKCetMd6KpP4lPnO0UcyU624hBw2x/JkYo4wqInVKqo6Ke0BH3nmYUPfMPcTZIU
 teo7dCG2GNMBuFG45TwiZ+5/SJDRlZCqFZ7a7Kk8/QLqwETsyc9ouS1ETfLJPuQ1vVid
 b5zFhZsQ81mB+T0XitfuFRxPZGwO+gSInX7bFhxVtpz0O5CRHPaoySZEX+VgtxdTWqbO
 rOnXZ2CjbTWQEDQcofwASojK98HtvR3LBGqhK8Jyb479zHkg9XoeBWEsLO/qIt18aeV9
 2B6g==
X-Gm-Message-State: AB4q+uGMSvLli859iidEoIS+/o1lUvt1wgNjmdOacxB1Kb6R8JZVFM05
 w509wmJBIp8Mq7epREesErJ78RC1fvVZInB8899B6cQ4T/QOUZu90UNqcluLk19uSfAX9DP6eIP
 8m58FalU=
X-Gm-Gg: AZFdTZfUh27saXc5Z/OFkMtcQNf78yJFGRK2ww7WXYIU5c+ksddGK10MQdPA43U8t2x
 tECh9kBPSn1r25iWnDRret6yDz122qMrAqnbXO6BxFFRNqNj4i4mLxpXLpDUA3zYlUhufqW1JcZ
 DT8o21OEssppg0w4vRueb4j3nT+94S5QjvCu+yJ6fcYWrrg3arziham7rr55Wuy5Zu2nsacIEd/
 SgZM3/J9oqIP0i83/iQYvcfb2AK7vh2o7gl9tAK3W4vtwO56phmjAFYT5Cy4JC92Xb8dNWkXwSA
 ZxEAwVnmgRD5Scy+IHk25Dkn7jsNQoxpfv+td6m6IB5aHkcmROGx0C9JG02ccvoTY1nWA2Aiby7
 MiU4J8+ugjA2OLPdz2yt0p7kLpbR1u0UDiwRnSZGIljD47UDGJUAj3qcyBL/XfrSa6d9Yo0M1iG
 KVKqe8qAkn7t7VxBiRc4UvOtnNO+GU6UqEm7TFvEKY4r3+6sf2TId6WAJrMC3JNOcSrIK6r5x3W
 mdyDkTy3eMa72gcTef1UeEo+a5bDAbXHvBtjFmxsVsooxwRX74cjeqQZ7uQOvQlGs8/XHcgMpfH
 zjFPRi8v+GDl72rJhphwDMWZq37AJw15pwea7fhg4OpFOsGnxOaQgfXzt2fEgQ==
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id
 5b1f17b1804b1-4bdcf85c5cdmr406411115e9.4.1798621689018; 
 Wed, 30 Dec 2026 01:08:09 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm802093885e9.15.2026.12.30.01.08.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:08:08 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2 2/2] tests/tcg/riscv64: test misaligned Zalasr accesses
 with Zama16b
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 14:08:05 +0500
Message-ID: <179862168554.931936.12448235090564617405@10xengineers.ai>
In-Reply-To: <179862047803.893444.2732522687925845030@10xengineers.ai>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x42f.google.com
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

Add a system test for load-acquire and store-release accesses that are
misaligned. With Zama16b, an access that stays within a 16-byte granule
must complete, and one that crosses a granule boundary must trap. Without
Zama16b, every misaligned access must trap.

The test is built twice, once for each case. A trap may be either an
address-misaligned or an access-fault exception, so both are accepted.

Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 tests/tcg/riscv64/system/meson.build    |  14 ++
 tests/tcg/riscv64/test-zalasr-zama16b.S | 259 ++++++++++++++++++++++++
 2 files changed, 273 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S

diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e..46f5a330 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -75,6 +75,20 @@ tests += {
   }
 }
 
+tests += {
+  'test-zalasr-zama16b.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=true', qemu_args],
+  }
+}
+tests += {
+  'test-zalasr-zama16b.S': {
+    'exe_name': 'test-zalasr-zama16b-off',
+    'cflags': cflags + ['-DZAMA16B_DISABLED'],
+    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=false', qemu_args],
+  }
+}
+
 tests += {
   'test-sdext-sigill.S': {
     'cflags': cflags + ['-march=rv64gcv'],
diff --git a/tests/tcg/riscv64/test-zalasr-zama16b.S b/tests/tcg/riscv64/test-zalasr-zama16b.S
new file mode 100644
index 00000000..a4a0f64c
--- /dev/null
+++ b/tests/tcg/riscv64/test-zalasr-zama16b.S
@@ -0,0 +1,259 @@
+/*
+ * Test misaligned Zalasr load-acquire / store-release with Zama16b.
+ *
+ * The misaligned atomicity granule PMA applies to the Zalasr
+ * instructions: if all accessed bytes lie within the same granule, the
+ * access does not raise an exception for reasons of address alignment.
+ * Zama16b makes the granule 16 bytes.
+ *
+ * This source is assembled twice:
+ *   - test-zalasr-zama16b     : run with zama16b=true. A misaligned
+ *                               access within a 16-byte granule must
+ *                               complete; one that crosses a granule
+ *                               boundary must trap.
+ *   - test-zalasr-zama16b-off : built with -DZAMA16B_DISABLED and run
+ *                               with zama16b=false. Every misaligned
+ *                               access must trap.
+ *
+ * A trapping access may raise either an address-misaligned or an
+ * access-fault exception, so the trap handler accepts both.
+ *
+ * The instructions are emitted with .word so that the test does not
+ * depend on assembler support for Zalasr.
+ *
+ * Register conventions (the trap handler only clobbers t0-t4):
+ *   s1 = expected misaligned mcause for the next access
+ *   s2 = expected mtval
+ *   s3 = trap counter
+ *   s4 = base of the load buffer
+ *   s5 = trap counter before the access
+ *   s6 = base of the store buffer
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norelax
+	.option	norvc
+
+#define CAUSE_LOAD_MISALIGNED	0x4
+#define CAUSE_STORE_MISALIGNED	0x6
+
+#define A2	12
+#define S4	20
+#define S6	22
+#define T6	31
+
+/* l{b,h,w,d}.aq rd, (rs1) */
+#define LAQ(w, rd, rs1)	.word (0x6 << 27) | (1 << 26) | ((rs1) << 15) | \
+				((w) << 12) | ((rd) << 7) | 0x2f
+/* s{b,h,w,d}.rl rs2, (rs1) */
+#define SRL(w, rs2, rs1) .word (0x7 << 27) | (1 << 25) | ((rs2) << 20) | \
+				((rs1) << 15) | ((w) << 12) | 0x2f
+
+#define LH_AQ(rs1)	LAQ(1, A2, rs1)
+#define LW_AQ(rs1)	LAQ(2, A2, rs1)
+#define LD_AQ(rs1)	LAQ(3, A2, rs1)
+#define SH_RL(rs1)	SRL(1, T6, rs1)
+#define SW_RL(rs1)	SRL(2, T6, rs1)
+#define SD_RL(rs1)	SRL(3, T6, rs1)
+
+	/* Point s4 (or s6) at buf + off and set up the expectation. */
+	.macro	EXPECT cause, base, off
+	li	s1, \cause
+	addi	\base, \base, \off
+	mv	s2, \base
+	mv	s5, s3
+	.endm
+
+	.macro	RESTORE base, off
+	addi	\base, \base, -\off
+	.endm
+
+	/* The access must trap exactly once. */
+	.macro	CHECK_TRAP
+	addi	s5, s5, 1
+	bne	s3, s5, fail
+	.endm
+
+	/* The access stays within a 16-byte granule. */
+	.macro	CHECK_WITHIN
+#ifdef ZAMA16B_DISABLED
+	CHECK_TRAP
+#else
+	bne	s3, s5, fail
+#endif
+	.endm
+
+	.macro	CHECK_VALUE value
+#ifndef ZAMA16B_DISABLED
+	li	t0, \value
+	bne	a2, t0, fail
+#endif
+	.endm
+
+	.macro	CHECK_STORED off, value
+#ifndef ZAMA16B_DISABLED
+	ld	t0, \off(s6)
+	li	t1, \value
+	bne	t0, t1, fail
+#endif
+	sd	zero, 0(s6)
+	sd	zero, 8(s6)
+	sd	zero, 16(s6)
+	.endm
+
+	.text
+	.global	_start
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	li	s3, 0
+	lla	s4, buf
+	lla	s6, sbuf
+
+	/* ---- Loads within a granule ---- */
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
+	LH_AQ(S4)
+	CHECK_WITHIN
+	CHECK_VALUE 0x0201
+	RESTORE	s4, 1
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
+	LW_AQ(S4)
+	CHECK_WITHIN
+	CHECK_VALUE 0x04030201
+	RESTORE	s4, 1
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 10
+	LW_AQ(S4)
+	CHECK_WITHIN
+	CHECK_VALUE 0x0d0c0b0a
+	RESTORE	s4, 10
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 4
+	LD_AQ(S4)
+	CHECK_WITHIN
+	CHECK_VALUE 0x0b0a090807060504
+	RESTORE	s4, 4
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 17
+	LD_AQ(S4)
+	CHECK_WITHIN
+	CHECK_VALUE 0x1817161514131211
+	RESTORE	s4, 17
+
+	/* ---- Loads crossing a granule boundary ---- */
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 15
+	LH_AQ(S4)
+	CHECK_TRAP
+	RESTORE	s4, 15
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 13
+	LW_AQ(S4)
+	CHECK_TRAP
+	RESTORE	s4, 13
+
+	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 9
+	LD_AQ(S4)
+	CHECK_TRAP
+	RESTORE	s4, 9
+
+	/* ---- Stores within a granule ---- */
+	li	t6, 0x1122334455667788
+
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 3
+	SH_RL(S6)
+	CHECK_WITHIN
+	RESTORE	s6, 3
+	CHECK_STORED 0, 0x0000007788000000
+
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 5
+	SW_RL(S6)
+	CHECK_WITHIN
+	RESTORE	s6, 5
+	CHECK_STORED 8, 0x0000000000000055
+
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 4
+	SD_RL(S6)
+	CHECK_WITHIN
+	RESTORE	s6, 4
+	CHECK_STORED 8, 0x0000000011223344
+
+	/* ---- Stores crossing a granule boundary ---- */
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 15
+	SH_RL(S6)
+	CHECK_TRAP
+	RESTORE	s6, 15
+	CHECK_STORED 8, 0
+
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 14
+	SW_RL(S6)
+	CHECK_TRAP
+	RESTORE	s6, 14
+	CHECK_STORED 8, 0
+
+	EXPECT	CAUSE_STORE_MISALIGNED, s6, 12
+	SD_RL(S6)
+	CHECK_TRAP
+	RESTORE	s6, 12
+	CHECK_STORED 8, 0
+
+	/* An aligned access never traps. */
+	mv	s5, s3
+	addi	s4, s4, 8
+	LD_AQ(S4)
+	addi	s4, s4, -8
+	bne	s3, s5, fail
+	li	t0, 0x0f0e0d0c0b0a0908
+	bne	a2, t0, fail
+
+	li	a0, 0
+	j	_exit
+
+	/*
+	 * Check mcause (misaligned, or the matching access fault) and
+	 * mtval, count the trap and skip the 4-byte instruction.
+	 */
+	.balign	4
+trap:
+	csrr	t0, mcause
+	beq	t0, s1, 1f
+	addi	t1, s1, 1
+	bne	t0, t1, fail
+1:
+	csrr	t1, mtval
+	bne	t1, s2, fail
+	addi	s3, s3, 1
+	csrr	t0, mepc
+	addi	t0, t0, 4
+	csrw	mepc, t0
+	mret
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
+	.balign	64
+buf:
+	.byte	0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07
+	.byte	0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f
+	.byte	0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17
+	.byte	0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f
+	.balign	64
+sbuf:
+	.space	32
-- 
2.43.7


