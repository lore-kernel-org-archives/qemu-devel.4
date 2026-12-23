Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C2F606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mL3VnBFX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHT3-0005QN-3q; Wed, 23 Dec 2026 03:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3TlArawkKCvsglqjholvkjrrjoh.frpthpx-ghyhoqrqjqx.ruj@flex--dingelish.bounces.google.com>)
 id 1xgE7g-0005P1-Rn
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:44 -0500
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3TlArawkKCvsglqjholvkjrrjoh.frpthpx-ghyhoqrqjqx.ruj@flex--dingelish.bounces.google.com>)
 id 1xgE7d-0005JX-N0
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:44 -0500
Received: by mail-dy1-x1346.google.com with SMTP id
 5a478bee46e88-33713e5e6daso2013649eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 20:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798000719; x=1798605519; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pLo55iB9pzmnvXP467zwit5X4/KKN7/E33QRsnt6/j8=;
 b=mL3VnBFXvUpoycXTDhxVqXJjleLyvJo//Jt6zF7V1o83hiFMtFU8+05rpRueHDgAJA
 d0IlDLxZsN/Wg+NRsId+ODkrRO2xZM6gcjflqVoUcmlf4BktAryZkHY//tmeDd2tw6Xq
 X+U5hAK6as5yX+ZJwvwPq2xli4s1yRAeeoyI1n9qRcDpV2kE+NmYJJQcagsobpTWH6oy
 xKqW03++j04oJ1TfdcEj4YpztpffNQKmNFELavoQ022BdrXUP1gatWPSyfmlv7lIk8aV
 fbeonWR/MvQRsGC2ZZtj9rUj+BguWSPQKBL+0Xb87Zo8lOGhz970QTgMVeHwrthiVLoi
 Be8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000719; x=1798605519;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pLo55iB9pzmnvXP467zwit5X4/KKN7/E33QRsnt6/j8=;
 b=kN5BIbEzf6NQnZyUWRrfePYNv+8hwnAohQoa/yV6lFMDaH+TkIXf6F0vmFStbWHLfT
 E2nu64zHY26/1O/dNPPCjstbZOtN1nP+busuBtALS4pRdp5pN9swsDztEM+g5AZZ6p+0
 zdyzcVASu2hTRMpMHNy7KovejXo/TzSzULsxXQmr1EMoKQl+ylM1sDPVXgQRXEiatkfZ
 65j//6NiGEmXZcORIqQV2sc6qpnV28aO4fCvECgJsaBsG1ksda/sBvqyBULUuiSkGh2c
 6gm1jxWW/zUKdKN2K+qecsUYNPLVc7xEgrD68p6FBW8ZXos9NkdyUT5icW+eQB9yDmw5
 klNg==
X-Gm-Message-State: AB4q+uHLrRnpPy52V/prU1dWhUppdBpetOr5rKkJib3PrVln56Ay+quY
 PjJLUz76Wqqj7gIUE+ZqL9xLMtXQb7m5x5Gpt/N6LFq5Vu4rrC5uyo/1+yo0uCrGR2GHsS6kgiP
 Hp/C1c4mCtuLTFGJePyvmc32wkIA7wQbjrKR/hkRe1FitHYersKDe7WTcbpsMclXZmUtVk5GtIl
 7mGbSg1QnkVAfJTXCBOP7D3e2SYa7t4jl7UhfR/H8NvqVSMv5GFoQ=
X-Received: from dycpw7.prod.google.com ([2002:a05:7300:de47:b0:38a:b636:f79f])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id
 5a478bee46e88-38b278d05d0mr5582827eec.14.1798000718677; 
 Tue, 22 Dec 2026 20:38:38 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:25 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-3-dingelish@google.com>
Subject: [PATCH 2/4] i386/cgs: Add usable_phys_bits() and use it in microvm
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
 Sergio Lopez <slp@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
 Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
 Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1346;
 envelope-from=3TlArawkKCvsglqjholvkjrrjoh.frpthpx-ghyhoqrqjqx.ruj@flex--dingelish.bounces.google.com;
 helo=mail-dy1-x1346.google.com
X-Spam_score_int: -100
X-Spam_score: -10.1
X-Spam_bar: ----------
X-Spam_report: (-10.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 03:12:53 -0500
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On x86 confidential guests some high guest physical address bits are
attributes rather than address bits: the shared bit on Intel TDX and the
C-bit on AMD SEV, SEV-ES and SEV-SNP. AMD SEV additionally reduces the
guest physical address width by reduced-phys-bits.

microvm places its GPEX 64-bit PCIe MMIO window in the topmost 25% of
[0, 1 << phys_bits), so on such guests every address in the window has
an attribute bit set or exceeds the usable address width, and the guest
cannot reach the 64-bit BARs assigned from it.

Add an optional usable_phys_bits() callback to X86ConfidentialGuestClass
and clamp the address width that microvm uses for the 64-bit PCIe MMIO
window to it. Non-confidential guests, and confidential guest types that
do not implement the callback, are unaffected. The TDX and SEV
implementations follow in separate patches.

Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 hw/i386/microvm.c                | 16 +++++++++++++++-
 target/i386/confidential-guest.h | 23 +++++++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 21a1e5e78a..ef7360f9d0 100644
--- a/hw/i386/microvm.c
+++ b/hw/i386/microvm.c
@@ -36,6 +36,7 @@
 #include "hw/i386/microvm.h"
 #include "hw/i386/x86.h"
 #include "target/i386/cpu.h"
+#include "target/i386/confidential-guest.h"
 #include "hw/intc/i8259.h"
 #include "hw/timer/i8254.h"
 #include "hw/rtc/mc146818rtc.h"
@@ -230,9 +231,22 @@ static void microvm_devices_init(MicrovmMachineState *mms)
     if (x86_machine_is_acpi_enabled(x86ms) && mms->pcie == ON_OFF_AUTO_ON) {
         /* use topmost 25% of the address space available */
         X86CPU *cpu = X86_CPU(first_cpu);
+        X86ConfidentialGuest *cg = (X86ConfidentialGuest *)
+            object_dynamic_cast(OBJECT(MACHINE(mms)->cgs),
+                                TYPE_X86_CONFIDENTIAL_GUEST);
         uint32_t phys_bits = cpu->guest_phys_bits ?
                              cpu->guest_phys_bits : cpu->phys_bits;
-        hwaddr phys_size = (hwaddr)1 << phys_bits;
+        hwaddr phys_size;
+
+        if (cg) {
+            uint32_t cg_bits =
+                x86_confidential_guest_usable_phys_bits(cg, first_cpu);
+
+            if (cg_bits) {
+                phys_bits = MIN(phys_bits, cg_bits);
+            }
+        }
+        phys_size = (hwaddr)1 << phys_bits;
         if (phys_size > 0x1000000ll) {
             mms->gpex.mmio64.size = phys_size / 4;
             mms->gpex.mmio64.base = phys_size - mms->gpex.mmio64.size;
diff --git a/target/i386/confidential-guest.h b/target/i386/confidential-guest.h
index 48b88dbd31..04d44b337c 100644
--- a/target/i386/confidential-guest.h
+++ b/target/i386/confidential-guest.h
@@ -43,6 +43,7 @@ struct X86ConfidentialGuestClass {
     uint32_t (*adjust_cpuid_features)(X86ConfidentialGuest *cg, uint32_t feature,
                                       uint32_t index, int reg, uint32_t value);
     int (*check_features)(X86ConfidentialGuest *cg, CPUState *cs);
+    uint32_t (*usable_phys_bits)(X86ConfidentialGuest *cg, CPUState *cs);
 };
 
 /**
@@ -104,4 +105,26 @@ static inline int x86_confidential_guest_check_features(X86ConfidentialGuest *cg
     return 0;
 }
 
+/**
+ * x86_confidential_guest_usable_phys_bits:
+ *
+ * Returns the number of low guest physical address bits that a confidential
+ * guest can use to address memory and MMIO, excluding bits that the
+ * architecture uses as page attributes (such as the Intel TDX shared bit or
+ * the AMD SEV C-bit) or that are otherwise unavailable to the guest (such as
+ * the AMD SEV reduced physical address bits).  Returns 0 if no restriction
+ * beyond the CPU physical address width applies.
+ */
+static inline uint32_t
+x86_confidential_guest_usable_phys_bits(X86ConfidentialGuest *cg, CPUState *cs)
+{
+    X86ConfidentialGuestClass *klass = X86_CONFIDENTIAL_GUEST_GET_CLASS(cg);
+
+    if (klass->usable_phys_bits) {
+        return klass->usable_phys_bits(cg, cs);
+    }
+
+    return 0;
+}
+
 #endif
-- 
2.98.0.rc2.307.g244b56dba8-goog


