Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16EF606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=aG/clcWP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAEn-000714-2b; Thu, 31 Dec 2026 02:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAEU-0006yC-0l; Thu, 31 Dec 2026 02:05:54 -0500
Received: from mxhk.zte.com.cn ([160.30.148.34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAEP-0001eh-Ji; Thu, 31 Dec 2026 02:05:53 -0500
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4k0Hyw4zJFz4yjjT;
 Thu, 31 Dec 2026 15:05:44 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798700744;
 bh=Vzd3PaOaPVZMUL4F4SKvSrr3qloHe7xRvUYmtJC86FA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aG/clcWPKBxL/AvbHJKRyUxj0RljLMLkPbFOPHtBmWQIU0qrxArTnHHut7UxnHfYa
 x8v0SfgJvwLKvktvV7gBiROTczgyQ60MphgsZLw4SJRYLrRhX2Sbfm7xNBhNiqOg7t
 pyc+8vfygkYtToGc2j/YaU7hnL9j3Lq9Ox47XSyKvOGe7tBqWM+u4O596nFlqWksYw
 BZmggCWw1In8E+kL4TLHB3esSV5N/DRqEkm2+SNQr6j9/n/lxdcjl67PMIkL0CjVV5
 nv6l2h0DdXvwhq6SaGsKiXZXAkjvtMbdET5E3IY5mYcTpjD7KsJS4mrtae53Gghs6l
 mJ1CU5TURjrjg==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
 by mse-fl2.zte.com.cn with SMTP id 6BV75WnB081498;
 Thu, 31 Dec 2026 15:05:32 +0800 (+08)
 (envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
 by smtp (Zmail) with SMTP; Thu, 31 Dec 2026 15:05:34 +0800
X-Zmail-TransId: 3e816b35febd03e-22e2d
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Wang Yechao <wang.yechao255@zte.com.cn>
Subject: [PATCH 4/4] target/riscv: Add SBI FWFT state to vmstate
Date: Thu, 31 Dec 2026 14:57:14 +0800
Message-ID: <20261231065727.374618-5-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
References: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL: mse-fl2.zte.com.cn 6BV75WnB081498
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 31 Dec 2026 15:05:44 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B35FEC8.001/4k0Hyw4zJFz4yjjT
Received-SPF: pass client-ip=160.30.148.34;
 envelope-from=wang.yechao255@zte.com.cn; helo=mxhk.zte.com.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Append the KVM SBI FWFT state (enable, flags and value of each feature)
to the existing cpu/kvm-sbi-state vmstate subsection as version 2, so
that a guest using SBI FWFT keeps working after live migration. Keep
minimum_version_id at 1 and gate the new fields on version 2 so that a
version 1 stream containing only the STA shmem address can still be
loaded.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
---
 target/riscv/kvm/kvm-cpu.c   |  5 +++++
 target/riscv/kvm/kvm_riscv.h |  1 +
 target/riscv/machine.c       | 29 +++++++++++++++++++++++++++--
 3 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index c29285596a..9aaeeaa0d6 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1074,6 +1074,11 @@ bool kvm_riscv_has_sbi_sta_state(void)
      return kvm_sbi_sta.supported;
 }
 
+bool kvm_riscv_has_sbi_fwft_state(void)
+{
+    return kvm_sbi_fwft.supported;
+}
+
 static int kvm_riscv_get_regs_sbi_sta(CPUState *cs)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
diff --git a/target/riscv/kvm/kvm_riscv.h b/target/riscv/kvm/kvm_riscv.h
index 08981ca2a4..a2bec51e70 100644
--- a/target/riscv/kvm/kvm_riscv.h
+++ b/target/riscv/kvm/kvm_riscv.h
@@ -40,6 +40,7 @@ void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
 void riscv_kvm_aplic_request(void *opaque, int irq, int level);
 bool kvm_riscv_has_mp_state(void);
 bool kvm_riscv_has_sbi_sta_state(void);
+bool kvm_riscv_has_sbi_fwft_state(void);
 int kvm_riscv_check_timer_frequency(RISCVCPU *cpu);
 void riscv_kvm_cpu_finalize_features(RISCVCPU *cpu, Error **errp);
 uint64_t kvm_riscv_get_timebase_frequency(RISCVCPU *cpu);
diff --git a/target/riscv/machine.c b/target/riscv/machine.c
index d2136a06ac..78a6aadb39 100644
--- a/target/riscv/machine.c
+++ b/target/riscv/machine.c
@@ -321,17 +321,42 @@ static const VMStateDescription vmstate_kvm_mp_state = {
 
 static bool kvm_sbi_state_needed(void *opaque)
 {
-    return kvm_enabled() && kvm_riscv_has_sbi_sta_state();
+    return kvm_enabled() &&
+           (kvm_riscv_has_sbi_sta_state() || kvm_riscv_has_sbi_fwft_state());
 }
 
 static const VMStateDescription vmstate_kvm_sbi_state = {
     .name = "cpu/kvm-sbi-state",
-    .version_id = 1,
+    .version_id = 2,
     .minimum_version_id = 1,
     .needed = kvm_sbi_state_needed,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT64(env.kvm_sbi_sta.shmem_lo, RISCVCPU),
         VMSTATE_UINT64(env.kvm_sbi_sta.shmem_hi, RISCVCPU),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.misaligned_deleg.enable,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.misaligned_deleg.flags,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.misaligned_deleg.value,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pointer_masking.enable,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pointer_masking.flags,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pointer_masking.value,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pte_ad_hw_updating.enable,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pte_ad_hw_updating.flags,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.pte_ad_hw_updating.value,
+                         RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.landing_pad.enable, RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.landing_pad.flags, RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.landing_pad.value, RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.shadow_stack.enable, RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.shadow_stack.flags, RISCVCPU, 2),
+        VMSTATE_UINT64_V(env.kvm_sbi_fwft.shadow_stack.value, RISCVCPU, 2),
         VMSTATE_END_OF_LIST()
     }
 };
-- 
2.27.0


