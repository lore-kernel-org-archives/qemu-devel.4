Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE1D606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lezr0kLd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xihaD-0001bd-1g; Tue, 29 Dec 2026 19:30:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglG-0005Ox-UL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:46 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglE-00064S-5s
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:45 -0500
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-5608ce4f308so70007571cf.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 15:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798587463; x=1799192263; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LaAG9DWG6C/UwhWmqtqsfSOnHszLyCn5JECIwi9c+Fw=;
 b=lezr0kLdC6mbIFGGwwcLYQNgNjuoBqBhQcnWSqV2EnODFU4rJXEXa6lqUTXYgGDdSo
 rfICebjKG0eComtbsFQPvoDEph8RzcR0hgHvRG6ULplf5HS8O/g9tCilvqs4arg7qs/k
 TtneauOIrnCaCJ+HgWgpFpp0oqsQ3nizbnsktyTKhQ+mlofgNqA0K+ESwcRhuNgwLzCR
 i0sO/Ylqd+0gLS7GSnWT9l3I/sWaGTE4hl8gn1ppFkMB5bqh3KphSdo63x1AJtN6xs2q
 MI7roEu8FqYuixPj73zKj/3IC+u+SoQVq2pN68geKYGWw0v9TPNMYoQs1s9/DCYBqFzC
 ONpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798587463; x=1799192263;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LaAG9DWG6C/UwhWmqtqsfSOnHszLyCn5JECIwi9c+Fw=;
 b=SnrOGyol2DGv52z36pgwq5CvOC49O1ThS5yLdUtAaRAGQGNftiX08Ut8qrzBjIwnQ5
 eml5GC+Zx+RhvNyeKBCqg2J7B3gBeVmStW4IZq2l2HC5H+YDfWAYbXee3vXpU3VBUtnF
 IsUn1CeLsG4kWtFIb9Q+03JxOK5DmydG6hbZM8XpNCDgCVScSu3D0qTtSr1gtf3mIdev
 Ax5M4OZhYZq2A+/WzY5uLmKwBPcjtewCycft09F94g3N3pgFk5j8T2sVTioDx/QNOaIu
 Htq5UUytPMFfc5+f31lFniwc5KX/vL8YpedRTR1z+vcOeR4y4FDTzE6jWvwtv/xl+c5z
 QGtg==
X-Gm-Message-State: AB4q+uFvDYA1UzHW9TuwflXCUy7+VWwsJJDqLWWvHjBrtE6dti/2hq9W
 G+Vv6H7EJncn8WYxga2LPBEAZyzT/a+P5XdNtPpMeL5jDgBnbXt9qzZe7r8to42h7lk=
X-Gm-Gg: AZFdTZeiC2+RIwzRE0eS8tHzAzduQbIIlREDTI6w0JSvwRF6Li3AKdtYoAAGFJbLpFd
 VyFI1L1ism86twWvEoFjRjQx7sQRBiEuXdeEcbzUnGgDJyg9v6KVBXZKq58lRwHncsKdq9l5a2L
 Dym4uawPtPHH+QJezNVFFjYSlGDAMsWnrRzAoyYvGJ1yLqEXLoZ+7tn7clQPZHlEs7oVhWB7OyX
 QoX3fwyGQtDGVa6u5bVEf6sI9QhgNDxSDqsyzq6HLsbIiR6Rvzv9RFbeBQHvjeED+O+I6Uzqqp8
 L0knl0J0Tj/3rntz+rrzA4dGw5Z8JixDcPX4oNjTK+VQv7mYkyDIVTd5QTeJCsuhr0XMkb6k0dx
 dyHr7MambCFfSOS7mmOPkYGbjdXBcvV2IWXcJitykcJRt530MuK3NbIPJVm8eLq09KNLKc4e3cd
 tNhZYgYO7erQ8Uoq7/dMu9wN0Bp3DtM9KcJRaY0R5GstXegZWtbCuyrcAqxe309EGInC6l7sTHn
 +Ajo2bd8wExBz3iBWBVrGSXkYebD5r5W41MkaWZPMFf64Dd0q+2O1L2eeBiJfHCJoZQsmeLkEyk
 v8qPHjTfeq5OM1m/XMisU0ZjcNy7k8pHaKv0lvAwO5v4Xb2cmyi8RWFV0ihiWSvsgQuLZofOM1K
 xVpG8fZ3bIkCZ5EetIzDiSjX6G5wGM4oPVLHL+tyBofDYvB5RdAPYCW3OxfZVispNSBewDi87/l
 wxeA==
X-Received: by 2002:a05:622b:1d4:20b0:560:81bc:9e85 with SMTP id
 d75a77b69052e-5608f45d71fmr343348011cf.16.1798587462994; 
 Tue, 29 Dec 2026 15:37:42 -0800 (PST)
Received: from garret-gcp.us-east4-c.c.peppy-appliance-482116-q3.internal
 (99.74.48.34.bc.googleusercontent.com. [34.48.74.99])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a698462sm265122361cf.29.2026.12.29.15.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:37:42 -0800 (PST)
From: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH 2/2] tests/tcg/riscv32: Test VS timer interrupts when toggling
 STCE
Date: Tue, 29 Dec 2026 23:37:13 +0000
Message-ID: <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=zhengxiuyuan3@gmail.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.6,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 19:30:22 -0500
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an RV32 regression test for GitLab issue 5146.

Set vstimecmp to zero while henvcfgh.STCE is clear, then verify
that mip.VSTIP is initially clear, becomes set when STCE is
enabled, and clears again when STCE is disabled.

Avoid rewriting vstimecmp between checks, since doing so would
trigger a timer update and mask the original bug.

AI-used-for: tests
Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
---
 tests/tcg/riscv32/system/meson.build   |  5 +++
 tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S

diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 44388af..400a93b 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -23,6 +23,11 @@ tests += {
 }
 
 tests += {
+  'test-henvcfgh-stce.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
+
   'test-mstatush-mpelp.S': {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
diff --git a/tests/tcg/riscv32/test-henvcfgh-stce.S b/tests/tcg/riscv32/test-henvcfgh-stce.S
new file mode 100644
index 0000000..5eacfe8
--- /dev/null
+++ b/tests/tcg/riscv32/test-henvcfgh-stce.S
@@ -0,0 +1,45 @@
+/*
+ * Check that toggling henvcfgh.STCE updates mip.VSTIP without another
+ * write to vstimecmp (GitLab #5146).
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define ENVCFGH_STCE (1 << 31)
+#define MIP_VSTIP    (1 << 6)
+
+	.option	norvc
+	.text
+	.global	_start
+_start:
+	lla	t0, fail
+	csrw	mtvec, t0
+
+	/* Set an expired compare value while the VS timer is disabled. */
+	li	t0, ENVCFGH_STCE
+	csrs	menvcfgh, t0
+	csrc	henvcfgh, t0
+	csrw	vstimecmph, zero
+	csrw	vstimecmp, zero
+	csrr	t1, mip
+	andi	t1, t1, MIP_VSTIP
+	bnez	t1, fail
+
+	csrs	henvcfgh, t0
+	csrr	t1, mip
+	andi	t1, t1, MIP_VSTIP
+	beqz	t1, fail
+
+	csrc	henvcfgh, t0
+	csrr	t1, mip
+	andi	t1, t1, MIP_VSTIP
+	bnez	t1, fail
+
+	li	t1, 0x5555	/* FINISHER_PASS */
+	j	finish
+fail:
+	li	t1, 0x13333	/* FINISHER_FAIL, code 1 */
+finish:
+	li	t0, 0x100000
+	sw	t1, 0(t0)
+	j	.

