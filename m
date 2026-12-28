Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915E9606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIMA4tGi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi9uO-0005vP-Ea; Mon, 28 Dec 2026 07:33:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uM-0005uu-SA
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:32:58 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uK-0007Qj-HI
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:32:58 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so4398955e9.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 04:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461175; x=1799065975; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RU9H8uUXVgWYlxtj6qfa7LYo4PJIitA0QQmeiq1ySwA=;
 b=rIMA4tGiV4zeVuVkHhQoxuARlOeQMkswSk600P1NziMO3sQ/blGusAz6VnWcvw9bsn
 lH2oVZepfenqdIiYn1FVCy/bJ18ZzpJHTfiR26pO9pkXTX3KWSW3Lx172v5w+yhQH4gS
 ioQKLBOc06NUTLugjwycPTTPaf5gt4qoWoZn1u0nn5RVXPelQa5Z8rsWIqemAc4orNA1
 Kpx7mxDLngsmBQiDC9ClzuKKn9wt1guKdsjyuix89zU5VnRAcLvI9s3hErKGXSedBRiT
 CN3HzUEJd4zzEOPwY6v3Y1G/+A5CMNDbQxo/uXds64RhIfNs5ALnCwOSDhcvNtCg6NEu
 SlYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461175; x=1799065975;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RU9H8uUXVgWYlxtj6qfa7LYo4PJIitA0QQmeiq1ySwA=;
 b=fnhU9InR5NnrG5Um41LwdpbZFt05juhqQSFENJgmvjUlmNEf4t15oBY6ItfhgcwMjU
 NjOVaZBtA/xyfr6sCYcXjPYTboq42oyBW3G2TQ96h4NHwWgwRq3/kNFHbRiDUE3OlQsu
 dZJx8xrulEsnrgNth+nv7+RqxjK9vutzfZ7sBmwioQNRVsMCPt3Li1WxA9FJoodwBt3L
 tl7pglY8nJE36dlAk9RpKrSCeI0P0HQZzsRYZOBczfa4hY72VIHO907cE+gDmPXaJ1Hg
 ReA5ayltyEsOuiWy8hpAiMs3lVAPaBbTIUuxDxHkjUEhyPDXfyIcbwglR277CEzZX3bU
 BBGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3oLtZlclQ5754aaSV0n6dTjcnNiHyw+yfQAVcfqIxQeo8aBp6PwP/HWHBUG9gz0DNWoKCILpvYUMA@nongnu.org
X-Gm-Message-State: AB4q+uEyk/FN5ydZuFkt2FIzNkceHOqkmy/l17aaE+aR084GkF6GPjOE
 2+Zelj9+YBh5tNx4Gz5YC/59NbsRoMKVJRZilKcHqRKlLu2xqARsc2/U
X-Gm-Gg: AZFdTZdshstbB0CNjSSPvRPXqkBeoXDh4gNf66o/AoFdB+zad+AZMsA/iFfeuOsEvkk
 NgM4hrIC4qwEwH8Ue49ChnUy6EddW4JGwlykIgQYcgpGJc4lZZxvWdd/8ZGu1rTBjKUmcj8jLBO
 wsPrhrUPJGUg7nbV816EAyI8m2LzU3ce2kvVD7MjtFNn0QMAfFB026jLRlqmXuzT9x2Tajd9Mtd
 zvHRrEFInWRCNt3dMF00flpMmic3+q/eUJQBR7Yt6OBqeIH/76rnmM7pWG4ikJKEzCitA7WyEGS
 Npm96DPACQmHDVVHquu0b0tpjrEYgV8WpJdAmfJcjCPmRomhEtC2EtvAMlK8w9mUmm/HvVgGVca
 vKT39NGonK1P230ZhAm4NoJlKHec5Ti/838BHZS8f/ckPCeSNtnOxdjEiUOEMZQVZJ181eo+GTq
 ELNpKXTF32GKNRNSsJzg0JnC4NiKTQcstcFV+9H9M1+mkQ75FmRTZDWuIdt0ImS7ln6ou+ydAUB
 UMB4aZiYM5PiHCzVz2mpWFD9ZvC9h1LhXP/y4dbu6TJJBe9E3+KS7lCwgxTxO2v0+LULRvQ8MAJ
 LoXOf+r4mHao+74Q0PkRSudQKZD8tilILU+NiGhOSwJqyWtB73FlTZhww0p6/5aKOYfgb/uEHvp
 817cyzngF+7GUgEVZDo+weu2/07bW0b6zF3tq
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id
 5b1f17b1804b1-4bdcf8b637bmr293910125e9.25.1798461174440; 
 Mon, 28 Dec 2026 04:32:54 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 04:32:54 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 Eric Auger <eric.auger@redhat.com>, Marc Zyngier <maz@kernel.org>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Khushit Shah <khushit.shah@nutanix.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, qemu-devel@nongnu.org,
 kvm@vger.kernel.org
Subject: [PATCH v4 1/3] target/arm: Let boards select a VHE or nVHE-only EL2
Date: Mon, 28 Dec 2026 17:32:41 +0500
Message-ID: <20261228123243.560011-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=haseebashraf091@gmail.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM runs a nested guest with a VHE-only EL2 (HCR_EL2.E2H RES1) unless
KVM_ARM_VCPU_HAS_EL2_E2H0 is requested at vCPU init.  Guest
hypervisors which only support nVHE, such as Xen, need the latter.

Add an internal tristate "x-vhe" CPU property, set by boards: "off"
hides FEAT_VHE (TCG clears ID_AA64MMFR1_EL1.VH, KVM requests E2H0),
"on" requires FEAT_VHE, and "auto" keeps today's behaviour.  An
accelerator which cannot provide the requested mode fails at realize,
and with KVM the guest-visible VH is checked after vCPU init.

Add kvm_arm_el2_e2h0_supported() to report whether KVM can limit a
nested guest to an nVHE-only EL2, advertised with
KVM_CAP_ARM_EL2_E2H0.

Suggested-by: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - New patch.  Replaces SYSREG_ID_AA64MMFR1_EL1_VH (v2/v3) and the
   has_vhe CPU property (v1) with an internal tristate x-vhe.
 - on now requires FEAT_VHE; accelerators which take the host value
   (HVF) are checked instead of being rejected outright.
 - With KVM, the guest-visible VH is checked after vCPU init instead
   of refreshing ID registers (v3).
 - Includes the KVM capability helper, a separate patch in v2/v3.

 target/arm/cpu.c      | 41 +++++++++++++++++++++++++++++++++++++++++
 target/arm/cpu.h      |  5 +++++
 target/arm/kvm-stub.c |  5 +++++
 target/arm/kvm.c      | 32 ++++++++++++++++++++++++++++++++
 target/arm/kvm_arm.h  | 13 +++++++++++++
 5 files changed, 96 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index 228a1bb9e523..6b2e1cb38852 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -1326,6 +1326,10 @@ static const Property arm_cpu_reset_hivecs_property =
 static const Property arm_cpu_has_el2_property =
             DEFINE_PROP_BOOL("has_el2", ARMCPU, has_el2, true);
 
+/* Set by boards from their own option, e.g. the virt "vhe" option */
+static const Property arm_cpu_vhe_property =
+            DEFINE_PROP_ON_OFF_AUTO("x-vhe", ARMCPU, vhe, ON_OFF_AUTO_AUTO);
+
 static const Property arm_cpu_has_el3_property =
             DEFINE_PROP_BOOL("has_el3", ARMCPU, has_el3, true);
 
@@ -1622,6 +1626,7 @@ static void arm_cpu_post_init(Object *obj)
 
     if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
         qdev_property_add_static(DEVICE(obj), &arm_cpu_has_el2_property);
+        qdev_property_add_static(DEVICE(obj), &arm_cpu_vhe_property);
     }
 #endif
 
@@ -2246,6 +2251,42 @@ static void arm_cpu_realizefn(DeviceState *dev, Error **errp)
         unset_feature(env, ARM_FEATURE_EL2);
     }
 
+    if (cpu->vhe != ON_OFF_AUTO_AUTO) {
+        bool want_vhe = cpu->vhe == ON_OFF_AUTO_ON;
+
+        if (!arm_feature(env, ARM_FEATURE_EL2) ||
+            !arm_feature(env, ARM_FEATURE_AARCH64)) {
+            error_setg(errp, "selecting the VHE mode requires an AArch64 "
+                       "CPU with EL2");
+            return;
+        }
+        if (!want_vhe) {
+            if (kvm_enabled() && !kvm_arm_el2_e2h0_supported()) {
+                error_setg(errp, "KVM cannot hide FEAT_VHE from the guest: "
+                           "the host kernel lacks KVM_CAP_ARM_EL2_E2H0");
+                return;
+            }
+            /*
+             * TCG then treats HCR_EL2.E2H as RES0, KVM applies it with
+             * KVM_ARM_VCPU_HAS_EL2_E2H0 at vCPU init.  Other accelerators
+             * use the host value, which is only checked below.
+             */
+            if (tcg_enabled() || qtest_enabled() || kvm_enabled()) {
+                FIELD_DP64_IDREG(isar, ID_AA64MMFR1, VH, 0);
+            }
+        }
+        if (want_vhe && !cpu_isar_feature(aa64_vh, cpu)) {
+            error_setg(errp, "the CPU model or accelerator does not "
+                       "provide FEAT_VHE");
+            return;
+        }
+        if (!want_vhe && cpu_isar_feature(aa64_vh, cpu)) {
+            error_setg(errp, "the accelerator cannot hide FEAT_VHE from "
+                       "the guest");
+            return;
+        }
+    }
+
     if (!cpu->has_pmu) {
         unset_feature(env, ARM_FEATURE_PMU);
     }
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 106196118803..be3ee9d01d80 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1020,6 +1020,11 @@ struct ArchCPU {
 
     /* CPU has virtualization extension */
     bool has_el2;
+    /*
+     * FEAT_VHE at EL2: ON requires it, OFF limits EL2 to nVHE, AUTO
+     * keeps the default of the CPU model and accelerator.
+     */
+    OnOffAuto vhe;
     /* CPU has security extension */
     bool has_el3;
     /* CPU has PMU (Performance Monitor Unit) */
diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
index 88cbe8d85c41..6eb9e1366a7a 100644
--- a/target/arm/kvm-stub.c
+++ b/target/arm/kvm-stub.c
@@ -42,6 +42,11 @@ bool kvm_arm_el2_supported(void)
     return false;
 }
 
+bool kvm_arm_el2_e2h0_supported(void)
+{
+    return false;
+}
+
 /*
  * These functions should never actually be called without KVM support.
  */
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c56..b50f9fe97e22 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2003,6 +2003,11 @@ bool kvm_arm_el2_supported(void)
     return kvm_check_extension(kvm_state, KVM_CAP_ARM_EL2);
 }
 
+bool kvm_arm_el2_e2h0_supported(void)
+{
+    return kvm_check_extension(kvm_state, KVM_CAP_ARM_EL2_E2H0);
+}
+
 bool kvm_arm_mte_supported(void)
 {
     return kvm_check_extension(kvm_state, KVM_CAP_ARM_MTE);
@@ -2060,6 +2065,10 @@ static void kvm_arm_vcpu_prepare_init_features(ARMCPU *cpu)
     }
     if (cpu->has_el2 && kvm_arm_el2_supported()) {
         cpu->kvm_init_features[0] |= 1 << KVM_ARM_VCPU_HAS_EL2;
+        /* KVM provides a VHE-only EL2 unless E2H0 is requested */
+        if (cpu->vhe == ON_OFF_AUTO_OFF) {
+            cpu->kvm_init_features[0] |= 1 << KVM_ARM_VCPU_HAS_EL2_E2H0;
+        }
     }
 }
 
@@ -2143,6 +2152,29 @@ int kvm_arch_init_vcpu(CPUState *cs, Error **errp)
     SET_IDREG(&cpu->isar, MPIDR, mpidr);
     cpu->mp_affinity = mpidr & ARM64_AFFINITY_MASK;
 
+    /*
+     * KVM sets ID_AA64MMFR1_EL1.VH from the EL2 mode chosen at vCPU init.
+     * Check that the guest sees the requested mode.
+     */
+    if (cpu->has_el2 && cpu->vhe != ON_OFF_AUTO_AUTO) {
+        uint64_t mmfr1;
+
+        ret = kvm_get_one_reg(cs, idregs_sysreg_to_kvm_reg(
+                                  id_register_sysreg[ID_AA64MMFR1_EL1_IDX]),
+                              &mmfr1);
+        if (ret) {
+            error_setg_errno(errp, -ret, "failed retrieving ID_AA64MMFR1_EL1");
+            return ret;
+        }
+        if (FIELD_EX64(mmfr1, ID_AA64MMFR1, VH) !=
+            FIELD_EX64_IDREG(&cpu->isar, ID_AA64MMFR1, VH)) {
+            error_setg(errp, "KVM did not apply the requested VHE mode "
+                       "(ID_AA64MMFR1_EL1.VH is %d)",
+                       (int)FIELD_EX64(mmfr1, ID_AA64MMFR1, VH));
+            return -EINVAL;
+        }
+    }
+
     return kvm_arm_init_cpreg_list(cpu, errp);
 }
 
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index 9c7e7f654a0b..cc22f9c52de6 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -182,6 +182,14 @@ bool kvm_arm_mte_supported(void);
  * Returns true if KVM can enable EL2 and false otherwise.
  */
 bool kvm_arm_el2_supported(void);
+
+/**
+ * kvm_arm_el2_e2h0_supported:
+ *
+ * Returns true if KVM can limit EL2 to nVHE (HCR_EL2.E2H RES0) through
+ * KVM_ARM_VCPU_HAS_EL2_E2H0, and false otherwise.
+ */
+bool kvm_arm_el2_e2h0_supported(void);
 #else
 
 static inline bool kvm_arm_aarch32_supported(void)
@@ -198,6 +206,11 @@ static inline bool kvm_arm_el2_supported(void)
 {
     return false;
 }
+
+static inline bool kvm_arm_el2_e2h0_supported(void)
+{
+    return false;
+}
 #endif
 
 /**
-- 
2.47.3


