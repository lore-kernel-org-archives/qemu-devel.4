Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606AD606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=kyX7oqWZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAEo-00073z-LB; Thu, 31 Dec 2026 02:06:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAET-0006yA-SR; Thu, 31 Dec 2026 02:05:54 -0500
Received: from mxhk.zte.com.cn ([160.30.148.35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAEP-0001eb-TQ; Thu, 31 Dec 2026 02:05:53 -0500
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4k0Hyt74BQz8Xrs1;
 Thu, 31 Dec 2026 15:05:42 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798700743;
 bh=VcvZmlx+gbpEpR9mE6za35dfEVToHEiblK7ZLMMNtmo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kyX7oqWZN8BWKCvHbYA3p1fy4RFb58csh9DExmCwpz/5BEb7PO0tjq4dCWOfsCIBb
 pcIorx635qhLqdk9LXPwww+7O/6RhJ8OqLcP8ChOpJDcy2DbyUCJ9BJ0xkeuZiK1SB
 tgJ8vbXcFaDibjlJfRFnUdvKdH09O/n9R4CTgcR9QGW6wNCcPcrcKHz3hQZK15eBqt
 TyvxVGCbusI5cnVFzNyaZx2+M6w5XhCzUlZBpnSGVJPk22sC5dy23kB2ZvGuFRTXVn
 CjagpAWelf8Ri/mBlNmWXy4w76fguimqh85eTiyD4PBqxp8qtRBUSlTJJiin6KTPGB
 5crS/txvuMbuQ==
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
 by mse-fl2.zte.com.cn with SMTP id 6BV75Ts7081472;
 Thu, 31 Dec 2026 15:05:29 +0800 (+08)
 (envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
 by smtp (Zmail) with SMTP; Thu, 31 Dec 2026 15:05:31 +0800
X-Zmail-TransId: 3e816b35feba03e-22e1c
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
Subject: [PATCH 3/4] target/riscv/kvm: Sync SBI FWFT state registers with KVM
Date: Thu, 31 Dec 2026 14:57:13 +0800
Message-ID: <20261231065727.374618-4-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
References: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL: mse-fl2.zte.com.cn 6BV75Ts7081472
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 31 Dec 2026 15:05:43 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B35FEC6.000/4k0Hyt74BQz8Xrs1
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that SBI FWFT support is detected, synchronize the per-feature
enable, flags and value registers between KVM and QEMU using the
KVM_REG_RISCV_SBI_FWFT one-reg interface.

The FWFT state is configured by the guest, so QEMU does not need to
perform put reg operations during reset. The state is read during vCPU
initialization so that the initial KVM_PUT_FULL_STATE writes back the
default state instead of disabling the features.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
---
 target/riscv/cpu.h         |   1 +
 target/riscv/kvm/kvm-cpu.c | 122 +++++++++++++++++++++++++++++++++++--
 2 files changed, 119 insertions(+), 4 deletions(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 5bd375a0c3..dd2aef5b97 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -556,6 +556,7 @@ struct CPUArchState {
 
     /* kvm sbi state */
     struct kvm_riscv_sbi_sta kvm_sbi_sta;
+    struct kvm_riscv_sbi_fwft kvm_sbi_fwft;
 #endif /* CONFIG_KVM */
 };
 
diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 6c6da819a2..c29285596a 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1100,15 +1100,73 @@ static int kvm_riscv_get_regs_sbi_sta(CPUState *cs)
     return ret;
 }
 
+static struct kvm_riscv_sbi_fwft_feature *
+kvm_riscv_sbi_fwft_state(CPURISCVState *env,
+                         const KVMCPUSbiFwftFeatureInfo *info)
+{
+    return (struct kvm_riscv_sbi_fwft_feature *)
+           ((char *)&env->kvm_sbi_fwft + info->offset);
+}
+
+static int kvm_riscv_get_regs_sbi_fwft(CPUState *cs)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+    int i, ret;
+
+    if (!kvm_sbi_fwft.supported) {
+        return 0;
+    }
+
+    for (i = 0; i < KVM_SBI_FWFT_MAX; i++) {
+        const KVMCPUSbiFwftFeatureInfo *info = &kvm_sbi_fwft_features[i];
+        struct kvm_riscv_sbi_fwft_feature *state;
+        target_ulong reg;
+
+        if (!kvm_sbi_fwft_features_supported[i]) {
+            continue;
+        }
+
+        state = kvm_riscv_sbi_fwft_state(env, info);
+
+        ret = kvm_get_one_reg(cs, info->enable_reg_id, &reg);
+        if (ret == -ENOENT) {
+            continue;
+        } else if (ret) {
+            return ret;
+        }
+        state->enable = reg;
+
+        ret = kvm_get_one_reg(cs, info->enable_reg_id + 1, &reg);
+        if (ret) {
+            return ret;
+        }
+        state->flags = reg;
+
+        ret = kvm_get_one_reg(cs, info->enable_reg_id + 2, &reg);
+        if (ret) {
+            return ret;
+        }
+        state->value = reg;
+    }
+
+    return 0;
+}
+
 static int kvm_riscv_get_regs_sbi_state(CPUState *cs)
 {
-    int ret = 0;
+    int ret;
 
     ret = kvm_riscv_get_regs_sbi_sta(cs);
     if (ret) {
         return ret;
     }
 
+    ret = kvm_riscv_get_regs_sbi_fwft(cs);
+    if (ret) {
+        return ret;
+    }
+
     return 0;
 }
 
@@ -1138,12 +1196,57 @@ static int kvm_riscv_put_regs_sbi_sta(CPUState *cs)
     return ret;
 }
 
+static int kvm_riscv_put_regs_sbi_fwft(CPUState *cs)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+    int i, ret;
+
+    if (!kvm_sbi_fwft.supported) {
+        return 0;
+    }
+
+    for (i = 0; i < KVM_SBI_FWFT_MAX; i++) {
+        const KVMCPUSbiFwftFeatureInfo *info = &kvm_sbi_fwft_features[i];
+        struct kvm_riscv_sbi_fwft_feature *state;
+        target_ulong reg;
+
+        if (!kvm_sbi_fwft_features_supported[i]) {
+            continue;
+        }
+
+        state = kvm_riscv_sbi_fwft_state(env, info);
+
+        reg = state->enable;
+        ret = kvm_set_one_reg(cs, info->enable_reg_id, &reg);
+        if (ret == -ENOENT) {
+            continue;
+        } else if (ret) {
+            return ret;
+        }
+
+        reg = state->flags;
+        ret = kvm_set_one_reg(cs, info->enable_reg_id + 1, &reg);
+        if (ret) {
+            return ret;
+        }
+
+        reg = state->value;
+        ret = kvm_set_one_reg(cs, info->enable_reg_id + 2, &reg);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    return 0;
+}
+
 static int kvm_riscv_put_regs_sbi_state(CPUState *cs, KvmPutState level)
 {
-    int ret = 0;
+    int ret;
 
     /*
-     * The shmem address of SBI STA is configured by the guest. During reset,
+     * The state of SBI STA and FWFT is configured by the guest. During reset,
      * QEMU does not need to perform put reg operations.
      */
     if (level != KVM_PUT_RESET_STATE) {
@@ -1151,9 +1254,14 @@ static int kvm_riscv_put_regs_sbi_state(CPUState *cs, KvmPutState level)
         if (ret) {
             return ret;
         }
+
+        ret = kvm_riscv_put_regs_sbi_fwft(cs);
+        if (ret) {
+            return ret;
+        }
     }
 
-    return ret;
+    return 0;
 }
 
 typedef struct KVMScratchCPU {
@@ -1878,6 +1986,12 @@ int kvm_arch_init_vcpu(CPUState *cs, Error **errp)
     kvm_riscv_update_cpu_misa_ext(cpu, cs);
     kvm_riscv_update_cpu_cfg_isa_ext(cpu, cs);
 
+    ret = kvm_riscv_get_regs_sbi_fwft(cs);
+    if (ret) {
+        error_setg_errno(errp, -ret, "failed to get SBI FWFT state");
+        return ret;
+    }
+
     ret = kvm_vcpu_enable_sbi_dbcn(cpu, cs);
     if (ret < 0) {
         error_setg_errno(errp, -ret, "failed kvm_vcpu_enable_sbi_dbcn");
-- 
2.27.0


