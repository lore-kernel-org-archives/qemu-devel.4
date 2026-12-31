Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C62606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=3E9QTXA/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAEo-00073V-1G; Thu, 31 Dec 2026 02:06:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAET-0006yB-V3; Thu, 31 Dec 2026 02:05:54 -0500
Received: from mxhk.zte.com.cn ([160.30.148.35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAEP-0001NA-Nt; Thu, 31 Dec 2026 02:05:53 -0500
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4k0Hyl6Yk8z8Xrs5;
 Thu, 31 Dec 2026 15:05:35 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798700735;
 bh=/8blWiQ2Q1n/JKeXlyfW3i2ZTp0v3HVyKq8ycD3uzVs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=3E9QTXA/wwaT8vdR5ohA20blFnwm2fvFSK+AEH+3G0a51dMjwr9TuAoRfvbMwENxZ
 cEt1zHyPyu92rXWWKQXmZ6c+kOWOac/RxO7uLZ7uqHT16moiF/AHc8jsJw8wVt0ejB
 p1cbfCrJmUvNENstB4aQgLqcUFrLRIPwtPVk7MiUGPNSdHxozWP66yOXEC0SsNB5LO
 Zo5hjAI/g9UiHLP9vmtUbl2BRd/oroLeXnpxf9lGJngB0YxkRPV3IvTBm1PEAW0suK
 qP5Tar2FTl4vo1zzw8WCVWqLacRVE+ra+x6Ap8hWMUUEx/oUp4qAbh2JhA5VhyKXPV
 OtdSXIWfabzow==
Received: from szxl2zmapp05.zte.com.cn ([10.1.32.37])
 by mse-fl1.zte.com.cn with SMTP id 6BV75RrR001228;
 Thu, 31 Dec 2026 15:05:27 +0800 (+08)
 (envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
 by smtp (Zmail) with SMTP; Thu, 31 Dec 2026 15:05:29 +0800
X-Zmail-TransId: 3e816b35feb903e-22e09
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
Subject: [PATCH 2/4] target/riscv/kvm: Detect SBI FWFT extension support
Date: Thu, 31 Dec 2026 14:57:12 +0800
Message-ID: <20261231065727.374618-3-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
References: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL: mse-fl1.zte.com.cn 6BV75RrR001228
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 31 Dec 2026 15:05:36 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B35FEBF.001/4k0Hyl6Yk8z8Xrs5
Received-SPF: pass client-ip=160.30.148.35;
 envelope-from=wang.yechao255@zte.com.cn; helo=mxhk.zte.com.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

Probe for the SBI FWFT extension and its per-feature state registers in
the register list returned by KVM, following the existing SBI DBCN/STA
pattern. The extension is detected via the one-reg id built from
KVM_REG_RISCV_SBI_EXT and KVM_RISCV_SBI_EXT_FWFT, and each feature via
the enable register id built from KVM_REG_RISCV_SBI_FWFT.

This patch only adds capability detection; nothing consumes
kvm_sbi_fwft.supported or the per-feature support flags yet. The
register synchronization that uses them is added by a subsequent patch.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
---
 target/riscv/kvm/kvm-cpu.c | 77 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 86c411facc..6c6da819a2 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -131,6 +131,11 @@ static uint64_t kvm_riscv_vector_reg_id(RISCVCPU *cpu,
                            KVM_REG_RISCV_SBI_STA | \
                            KVM_REG_RISCV_SBI_STA_REG(name))
 
+#define RISCV_SBI_FWFT_REG(name) \
+    KVM_RISCV_REG_ID_ULONG(KVM_REG_RISCV_SBI_STATE, \
+                           KVM_REG_RISCV_SBI_FWFT | \
+                           KVM_REG_RISCV_SBI_FWFT_REG(name))
+
 #define KVM_RISCV_GET_TIMER(cs, name, reg) \
     do { \
         int ret = kvm_get_one_reg(cs, RISCV_TIMER_REG(name), &reg); \
@@ -487,6 +492,52 @@ static KVMCPUConfig kvm_sbi_sta = {
                   KVM_REG_RISCV_SBI_EXT | KVM_RISCV_SBI_EXT_STA
 };
 
+static KVMCPUConfig kvm_sbi_fwft = {
+    .name = "sbi_fwft",
+    .kvm_reg_id = KVM_REG_RISCV | KVM_REG_SIZE_U64 |
+                  KVM_REG_RISCV_SBI_EXT | KVM_RISCV_SBI_EXT_FWFT
+};
+
+typedef enum KVMCPUSbiFwftFeature {
+    KVM_SBI_FWFT_MISALIGNED_DELEG,
+    KVM_SBI_FWFT_POINTER_MASKING,
+    KVM_SBI_FWFT_PTE_AD_HW_UPDATING,
+    KVM_SBI_FWFT_LANDING_PAD,
+    KVM_SBI_FWFT_SHADOW_STACK,
+    KVM_SBI_FWFT_MAX
+} KVMCPUSbiFwftFeature;
+
+typedef struct KVMCPUSbiFwftFeatureInfo {
+    uint64_t enable_reg_id;
+    size_t offset;
+} KVMCPUSbiFwftFeatureInfo;
+
+static const KVMCPUSbiFwftFeatureInfo
+kvm_sbi_fwft_features[KVM_SBI_FWFT_MAX] = {
+    [KVM_SBI_FWFT_MISALIGNED_DELEG] = {
+        .enable_reg_id = RISCV_SBI_FWFT_REG(misaligned_deleg.enable),
+        .offset = offsetof(struct kvm_riscv_sbi_fwft, misaligned_deleg),
+    },
+    [KVM_SBI_FWFT_POINTER_MASKING] = {
+        .enable_reg_id = RISCV_SBI_FWFT_REG(pointer_masking.enable),
+        .offset = offsetof(struct kvm_riscv_sbi_fwft, pointer_masking),
+    },
+    [KVM_SBI_FWFT_PTE_AD_HW_UPDATING] = {
+        .enable_reg_id = RISCV_SBI_FWFT_REG(pte_ad_hw_updating.enable),
+        .offset = offsetof(struct kvm_riscv_sbi_fwft, pte_ad_hw_updating),
+    },
+    [KVM_SBI_FWFT_LANDING_PAD] = {
+        .enable_reg_id = RISCV_SBI_FWFT_REG(landing_pad.enable),
+        .offset = offsetof(struct kvm_riscv_sbi_fwft, landing_pad),
+    },
+    [KVM_SBI_FWFT_SHADOW_STACK] = {
+        .enable_reg_id = RISCV_SBI_FWFT_REG(shadow_stack.enable),
+        .offset = offsetof(struct kvm_riscv_sbi_fwft, shadow_stack),
+    },
+};
+
+static bool kvm_sbi_fwft_features_supported[KVM_SBI_FWFT_MAX];
+
 static void kvm_riscv_update_cpu_cfg_isa_ext(RISCVCPU *cpu, CPUState *cs)
 {
     uint64_t id, reg;
@@ -1347,6 +1398,31 @@ static void kvm_riscv_check_sbi_sta_support(RISCVCPU *cpu,
     }
 }
 
+static void kvm_riscv_check_sbi_fwft_support(RISCVCPU *cpu,
+                                             struct kvm_reg_list *reglist)
+{
+    struct kvm_reg_list *reg_search;
+    int i;
+
+    reg_search = bsearch(&kvm_sbi_fwft.kvm_reg_id, reglist->reg, reglist->n,
+                         sizeof(uint64_t), uint64_cmp);
+    if (!reg_search) {
+        return;
+    }
+
+    kvm_sbi_fwft.supported = true;
+
+    for (i = 0; i < KVM_SBI_FWFT_MAX; i++) {
+        uint64_t reg_id = kvm_sbi_fwft_features[i].enable_reg_id;
+
+        reg_search = bsearch(&reg_id, reglist->reg, reglist->n,
+                             sizeof(uint64_t), uint64_cmp);
+        if (reg_search) {
+            kvm_sbi_fwft_features_supported[i] = true;
+        }
+    }
+}
+
 static void kvm_riscv_read_vlenb(RISCVCPU *cpu, KVMScratchCPU *kvmcpu,
                                  struct kvm_reg_list *reglist)
 {
@@ -1480,6 +1556,7 @@ static void kvm_riscv_init_cfg(RISCVCPU *cpu, KVMScratchCPU *kvmcpu)
 
     kvm_riscv_check_sbi_dbcn_support(cpu, reglist);
     kvm_riscv_check_sbi_sta_support(cpu, reglist);
+    kvm_riscv_check_sbi_fwft_support(cpu, reglist);
     kvm_riscv_read_csr_cfg(reglist);
 }
 
-- 
2.27.0


