Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6953A606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=SsIOaZpQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj6h9-0004DW-Lb; Wed, 30 Dec 2026 22:19:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj6h8-0004D6-1W
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 22:19:14 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj6h3-0003YY-SV
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 22:19:12 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso50647275e9.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 19:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798687148; x=1799291948; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ifl9C5qWNkoymJruxwa2sSFSkyXRUP5yv8WtCdgv4VQ=;
 b=SsIOaZpQPKe83IxfMHIkS5vfRKRNoV3kqg28ImUPlqqO+sgNoQOUrwGcD0EIzQ7pMy
 lX4EnNcVZEPax8K+puF4zf5vy7wnI2dTaVNy/b5qy9WIAPcpHmpowYxOMdBiz3jyW9KR
 kdHXtfbfsrFY/pRZOA2gi7PQ+YT9AOJN4jZQRzribjVnxcC9ErN2T1lEzbIGvZZ19oYm
 pUg06YLCU4ataGJLGVOmLhgSdRi9kqgkME4/0P6dwjuJwV2nPaSYsdKwtInWVjgcuMBt
 L5/1Br3o+4GW4XasIXo6itpRMnogjqUCcMz0L/abt5AAdz4IhkBoAO6xFvZVc7PeTi0b
 UqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798687148; x=1799291948;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ifl9C5qWNkoymJruxwa2sSFSkyXRUP5yv8WtCdgv4VQ=;
 b=NxGqcC2KIJlY5I4euqO+Do1m8uGSjyBAncNGpGdwz1Lxv+ZWjOTDk7YCaqWPNogodo
 Rk0+IjtI8iG0Zfof73oW0U8HfvOK3Tf67FtfgT+pfpcKEceD5sZN/vtxhKDeN5NuFjgK
 MsnwxaJSfe0VZmk0VNmRO6neDTZN6iCgMD4dmVZC/HDDnCpnbTm7j0qNWU1/0QidEzOa
 plSsxh1sgTauM9jcbg2R3HNhZ6T0K5KK34AbEOvDm/EQBHftK2oZUMw68dViqiW6qBUg
 gQavXqKeQe/iT9cXELfZeVP3KjVGejGNC9s1pVvtin/Mea7W38STV+LNwT1V76Ut8E+N
 c3lg==
X-Gm-Message-State: AB4q+uErMEDGGCj/VZjEOAZ8oL14H0/9tuXAS/41jTbU0vGUD06O8oUQ
 qTgwCg470K04cdg9xyb7YE2mykp68Ulc+C4ZdQqBuANd7UoN3Ovy5T7lEsxCg7SiAP0sRIxMvBo
 Abo/6
X-Gm-Gg: AZFdTZd6w2hpTIHkVS66im4Qxfzmv2VH4rEEObX3uIsOP0VCyxXJo84yLGyMP1wJ5N2
 ZI1mIvEkarzVyxto+3KtLpARfVd/kTcE0+lW9PkJosIQcsXxNZRbzYFilkq81FgdpXV10mOS1wU
 +KkDSgIVcEvD0DXvzBhXxFTmjVDDDe8Jvme12oXZ9A4ablg47CZksX9tL+1jEn9Mwc16XRtS1Qg
 fcyYA5ZJq8n+BTSI9MYB2hNfEP06Lbhu4Rs8xon/dLOtiSW/k+FOZ8USPTnwQSYjHIDjYuaKu2p
 qnOGKR8ci3LYM7FM+JqeqC0pWGN/SIc3nKLoK6iUiR15suXH2p1gtXX7KgFRSKJlm/siXDgyJy2
 5mmQjDku/K3nDUkwYfsVEXJonLidJsGUOvxXp1tFkUL/efcBynp6UlnURTtYz5QitAGiVnlJgrE
 Ya/IANLNMq/9599/3PbLWIhAp6RSXyDgDnLHK4HZGBdvS6fgjdXc41qD8ZWcl0uiO4nqeWncj9r
 ynQdFXMbV9LiXjFjHBTQTsVp7Xm8KeHH6W2OM5M/IQAnVnFoyMDJebeXqO9B2BhUra/YO3io9Dc
 ufWPM4+RLXCtQkfJ3uXGVSh4loq62A8nxsLcGpc6lbVEfMxSJ0Msme5IT7NPsVc=
X-Received: by 2002:a05:600c:4f47:b0:4bd:bed9:22b5 with SMTP id
 5b1f17b1804b1-4bdcf8d0815mr485738865e9.23.1798687147773; 
 Wed, 30 Dec 2026 19:19:07 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf47c57cbdsm29382915e9.4.2026.12.30.19.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 19:19:07 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: reset mstatus.MPP to M when U-mode is not
 implemented
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Thu, 31 Dec 2026 08:19:04 +0500
Message-ID: <179868714440.938399.14074233631887664381@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The priv spec says xPP "can hold only privilege mode x and any
implemented privilege mode lower than x". On a hart with only M-mode,
MPP must always be M.

Reset leaves MPP at 0, and legalize_mpp() keeps the old value when a
write is not valid, so MPP stays 0. An MRET then switches to PRV_U.
Since 6ff57ae57e8e made UXL read-only zero without U-mode, the next GPR
write in that mode hits g_assert_not_reached() in gen_set_gpri():

  ERROR:../target/riscv/tcg/translate.c:444:gen_set_gpri: code should not be reached

Set MPP to M at reset when U-mode is not implemented. helper_mret()
already writes MPP back as M in that case.

Add a test that checks MPP after reset, after a write of 00b, and
after an MRET on an M-mode-only CPU.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5322
Fixes: 6ff57ae57e8e ("target/riscv: change mstatus bits for read-only if S or U unsupported")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/cpu.c                         |  4 ++
 tests/tcg/riscv64/system/meson.build       |  5 ++
 tests/tcg/riscv64/test-mstatus-mpp-monly.S | 71 ++++++++++++++++++++++
 3 files changed, 80 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-mstatus-mpp-monly.S

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 39d836ca..ce0dc752 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -1006,6 +1006,10 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
     env->misa_mxl = mcc->def->misa_mxl_max;
     env->priv = PRV_M;
     env->mstatus &= ~(MSTATUS_MIE | MSTATUS_MPRV);
+    /* MPP can only hold M when U-mode is not implemented */
+    if (!riscv_has_ext(env, RVU)) {
+        env->mstatus = set_field(env->mstatus, MSTATUS_MPP, PRV_M);
+    }
     if (env->misa_mxl > MXL_RV32) {
         /*
          * The reset status of SXL/UXL is undefined, but mstatus is WARL
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e..bc7d45c1 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -162,6 +162,11 @@ tests += {
     'qemu_args': ['-cpu', 'max,smpmpmt=false,smdbltrp=true,ssdbltrp=true,smrnmi=true', qemu_args],
   },
 
+  'test-mstatus-mpp-monly.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv64i,zicsr=true,pmp=true', qemu_args],
+  },
+
   'test-misa-G.S': {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
diff --git a/tests/tcg/riscv64/test-mstatus-mpp-monly.S b/tests/tcg/riscv64/test-mstatus-mpp-monly.S
new file mode 100644
index 00000000..93c7461f
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-mpp-monly.S
@@ -0,0 +1,71 @@
+/*
+ * On a hart with only M-mode, mstatus.MPP can only hold M (11b),
+ * and MRET must stay in M-mode. See Gitlab 5322.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+	li	t2, 3
+
+	/* mstatus.MPP must be 11b after reset */
+	csrr	s0, mstatus
+	srli	s0, s0, 11
+	and	s0, s0, t2
+	bne	s0, t2, _fail
+
+	/* Writing 00b (U-mode, not implemented) must leave MPP at 11b */
+	li	t0, 3
+	slli	t0, t0, 11
+	csrc	mstatus, t0
+	csrr	s0, mstatus
+	srli	s0, s0, 11
+	and	s0, s0, t2
+	bne	s0, t2, _fail
+
+	/* MRET must return to M-mode: the csrr below would trap otherwise */
+	lla	t0, 1f
+	csrw	mepc, t0
+	mret
+1:
+	csrr	s0, mstatus
+	srli	s0, s0, 11
+	and	s0, s0, t2
+	bne	s0, t2, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
+	li	a0, 1
+
+# Exit code in a0
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.43.7


