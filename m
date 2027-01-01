Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CDF606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZrbXElIT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjg4-0000r3-SX; Fri, 01 Jan 2027 15:56:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfU-0008Ag-Va
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfT-0007l1-21
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836966;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tTxXkVIcqtac2V1B28EkUzWGjJd6RB3+ltBFQlHe1WE=;
 b=ZrbXElIT2VYuSQMDkUW/tmDWn3iOVv4LBHujkXii1WBLMM0f2+lE6WXmZJQnIwkLksTJ2h
 Uk5zxQVs0nLoR/hwWBRJQNKkdhfhmX4hxLn8tPJQBCdPr4ODuMPLLR+6riKMH2PjX98nNe
 9Oi8AZeYB4Awydq+WiLMYaxt73WUHF8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-zsgSjwCkPguazYJ4c6TUJg-1; Fri,
 1 Jan 2027 20:56:04 +0000
X-MC-Unique: zsgSjwCkPguazYJ4c6TUJg-1
X-Mimecast-MFC-AGG-ID: zsgSjwCkPguazYJ4c6TUJg_1798836963
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 718E61956089; Fri,  1 Jan 2027 20:56:03 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 420011956088; Fri,  1 Jan 2027 20:56:02 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yu Ding <dingelish@google.com>,
	qemu-stable@nongnu.org
Subject: [PULL 27/29] i386/cgs: Add usable_phys_bits() and use it in microvm
Date: Fri,  1 Jan 2027 21:55:11 +0100
Message-ID: <20270101205514.2322866-28-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yu Ding <dingelish@google.com>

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
Link: https://lore.kernel.org/r/20261223043827.2150645-3-dingelish@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/i386/confidential-guest.h | 23 +++++++++++++++++++++++
 hw/i386/microvm.c                | 16 +++++++++++++++-
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/target/i386/confidential-guest.h b/target/i386/confidential-guest.h
index 48b88dbd313..04d44b337cb 100644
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
diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 21a1e5e78ad..ef7360f9d0f 100644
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
-- 
2.98.0



