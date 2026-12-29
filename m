Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5986E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=oOtMN5Id
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiftN-0007lk-VQ; Tue, 29 Dec 2026 17:42:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifsw-0007Tc-LP
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:41:41 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifsr-00077k-8f
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:41:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584085; bh=brehGS0QPsTyipmhPcwxlH61zF7s+68Wgv0g0cevWeo=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=oOtMN5IdjZVBufO2uGaUvObmGMKcSRXywflBIFPsBOplPXnxloSH9A3hXyUo1r4R7
 ZNhSkTw4aIpq4qcRXtAVPlgnBwYq7aD2ueYt22YOMU91ERJERNJnjMEJzzvF4KbCdd
 WpmB86DO3Id28eZ2j2HH0xnhuO12T+Fcayp3qOg8=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:41:25 +0100 (CET)
X-EA-Auth: h8CUkNwiAJ2jmRdcoSSx9+wB6g90f28EUXo/Zqm3VwTxHiHtf3N9G/kMc8wG3FnUorlDf390jbpPZe3LFUkIfKwS01Cs0iIC
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 149/159] hw: add compat machines for 12.0
Date: Tue, 29 Dec 2026 23:39:42 +0100
Message-ID: <20261229223945.22596-10-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Cornelia Huck <cohuck@redhat.com>

Add 12.0 machine types for arm/i440fx/loongarch/m68k/q35/s390x/spapr.

Signed-off-by: Cornelia Huck <cohuck@redhat.com>
Acked-by: Eric Farman <farman@linux.ibm.com>
Message-ID: <20261210083512.766311-1-cohuck@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/core/boards.h   |  3 +++
 include/hw/i386/pc.h       |  3 +++
 hw/arm/virt.c              | 11 +++++++++--
 hw/core/machine.c          |  3 +++
 hw/i386/pc.c               |  3 +++
 hw/i386/pc_piix.c          | 13 +++++++++++--
 hw/i386/pc_q35.c           | 13 +++++++++++--
 hw/loongarch/virt.c        | 11 +++++++++--
 hw/m68k/virt.c             | 11 +++++++++--
 hw/ppc/spapr.c             | 17 ++++++++++++++---
 hw/s390x/s390-virtio-ccw.c | 14 +++++++++++++-
 11 files changed, 88 insertions(+), 14 deletions(-)

diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
index a45495db81f1..08784fbfdce6 100644
--- a/include/hw/core/boards.h
+++ b/include/hw/core/boards.h
@@ -830,6 +830,9 @@ compat_props_add(GPtrArray *arr,
     }
 }
 
+extern GlobalProperty hw_compat_11_2[];
+extern const size_t hw_compat_11_2_len;
+
 extern GlobalProperty hw_compat_11_1[];
 extern const size_t hw_compat_11_1_len;
 
diff --git a/include/hw/i386/pc.h b/include/hw/i386/pc.h
index 4aa5b02fe356..65ec5a46356e 100644
--- a/include/hw/i386/pc.h
+++ b/include/hw/i386/pc.h
@@ -214,6 +214,9 @@ void pc_system_parse_ovmf_flash(uint8_t *flash_ptr, size_t flash_size);
 /* sgx.c */
 void pc_machine_init_sgx_epc(PCMachineState *pcms);
 
+extern GlobalProperty pc_compat_11_2[];
+extern const size_t pc_compat_11_2_len;
+
 extern GlobalProperty pc_compat_11_1[];
 extern const size_t pc_compat_11_1_len;
 
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..fb667d744959 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4453,10 +4453,17 @@ static void machvirt_machine_init(void)
 }
 type_init(machvirt_machine_init);
 
-static void virt_machine_11_2_options(MachineClass *mc)
+static void virt_machine_12_0_options(MachineClass *mc)
 {
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
+static void virt_machine_11_2_options(MachineClass *mc)
+{
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+}
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/core/machine.c b/hw/core/machine.c
index 8342a3bb94c4..e2b9fa223a84 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -41,6 +41,9 @@
 #include "qemu/audio.h"
 #include "hw/arm/smmuv3.h"
 
+GlobalProperty hw_compat_11_2[] = {};
+const size_t hw_compat_11_2_len = G_N_ELEMENTS(hw_compat_11_2);
+
 GlobalProperty hw_compat_11_1[] = {
     { "sysbus-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
     { "pci-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index d14a82106410..955a57a842a3 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -75,6 +75,9 @@
 #include "hw/xen/xen-bus.h"
 #endif
 
+GlobalProperty pc_compat_11_2[] = {};
+const size_t pc_compat_11_2_len = G_N_ELEMENTS(pc_compat_11_2);
+
 GlobalProperty pc_compat_11_1[] = {};
 const size_t pc_compat_11_1_len = G_N_ELEMENTS(pc_compat_11_1);
 
diff --git a/hw/i386/pc_piix.c b/hw/i386/pc_piix.c
index 6d04d1c75be7..1ca26ff0dee1 100644
--- a/hw/i386/pc_piix.c
+++ b/hw/i386/pc_piix.c
@@ -397,12 +397,21 @@ static void pc_i440fx_machine_options(MachineClass *m)
                      pc_piix_compat_defaults, pc_piix_compat_defaults_len);
 }
 
-static void pc_i440fx_machine_11_2_options(MachineClass *m)
+static void pc_i440fx_machine_12_0_options(MachineClass *m)
 {
     pc_i440fx_machine_options(m);
 }
 
-DEFINE_I440FX_MACHINE_AS_LATEST(11, 2);
+DEFINE_I440FX_MACHINE_AS_LATEST(12, 0);
+
+static void pc_i440fx_machine_11_2_options(MachineClass *m)
+{
+    pc_i440fx_machine_12_0_options(m);
+    compat_props_add(m->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+    compat_props_add(m->compat_props, pc_compat_11_2, pc_compat_11_2_len);
+}
+
+DEFINE_I440FX_MACHINE(11, 2);
 
 static void pc_i440fx_machine_11_1_options(MachineClass *m)
 {
diff --git a/hw/i386/pc_q35.c b/hw/i386/pc_q35.c
index e6a6c711f473..16e9b788e7f3 100644
--- a/hw/i386/pc_q35.c
+++ b/hw/i386/pc_q35.c
@@ -378,12 +378,21 @@ static void pc_q35_machine_options(MachineClass *m)
                      pc_q35_compat_defaults, pc_q35_compat_defaults_len);
 }
 
-static void pc_q35_machine_11_2_options(MachineClass *m)
+static void pc_q35_machine_12_0_options(MachineClass *m)
 {
     pc_q35_machine_options(m);
 }
 
-DEFINE_Q35_MACHINE_AS_LATEST(11, 2);
+DEFINE_Q35_MACHINE_AS_LATEST(12, 0);
+
+static void pc_q35_machine_11_2_options(MachineClass *m)
+{
+    pc_q35_machine_12_0_options(m);
+    compat_props_add(m->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+    compat_props_add(m->compat_props, pc_compat_11_2, pc_compat_11_2_len);
+}
+
+DEFINE_Q35_MACHINE(11, 2);
 
 static void pc_q35_machine_11_1_options(MachineClass *m)
 {
diff --git a/hw/loongarch/virt.c b/hw/loongarch/virt.c
index ec32a284f035..e0365cafe417 100644
--- a/hw/loongarch/virt.c
+++ b/hw/loongarch/virt.c
@@ -1597,10 +1597,17 @@ static void machvirt_machine_init(void)
 
 type_init(machvirt_machine_init);
 
-static void virt_machine_11_2_options(MachineClass *mc)
+static void virt_machine_12_0_options(MachineClass *mc)
 {
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
+static void virt_machine_11_2_options(MachineClass *mc)
+{
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+}
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/m68k/virt.c b/hw/m68k/virt.c
index e52546e4fab2..70f5e63a9936 100644
--- a/hw/m68k/virt.c
+++ b/hw/m68k/virt.c
@@ -369,10 +369,17 @@ type_init(virt_machine_register_types)
 #define DEFINE_VIRT_MACHINE(major, minor) \
     DEFINE_VIRT_MACHINE_IMPL(false, major, minor)
 
-static void virt_machine_11_2_options(MachineClass *mc)
+static void virt_machine_12_0_options(MachineClass *mc)
 {
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
+static void virt_machine_11_2_options(MachineClass *mc)
+{
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+}
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 54e3cc3cbe42..22327c373e2b 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4766,14 +4766,25 @@ static void spapr_machine_latest_class_options(MachineClass *mc)
     DEFINE_SPAPR_MACHINE_IMPL(false, major, minor)
 
 /*
- * pseries-11.2
+ * pseries-12.0
  */
-static void spapr_machine_11_2_class_options(MachineClass *mc)
+static void spapr_machine_12_0_class_options(MachineClass *mc)
 {
     /* Defaults for the latest behaviour inherited from the base class */
 }
 
-DEFINE_SPAPR_MACHINE_AS_LATEST(11, 2);
+DEFINE_SPAPR_MACHINE_AS_LATEST(12, 0);
+
+/*
+ * pseries-11.2
+ */
+static void spapr_machine_11_2_class_options(MachineClass *mc)
+{
+    spapr_machine_12_0_class_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+}
+
+DEFINE_SPAPR_MACHINE(11, 2);
 
 /*
  * pseries-11.1
diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
index 12ce7f3ceeb2..27df9777a774 100644
--- a/hw/s390x/s390-virtio-ccw.c
+++ b/hw/s390x/s390-virtio-ccw.c
@@ -1005,14 +1005,26 @@ static const TypeInfo ccw_machine_info = {
     DEFINE_CCW_MACHINE_IMPL(false, major, minor)
 
 
+static void ccw_machine_12_0_instance_options(MachineState *machine)
+{
+}
+
+static void ccw_machine_12_0_class_options(MachineClass *mc)
+{
+}
+DEFINE_CCW_MACHINE_AS_LATEST(12, 0);
+
 static void ccw_machine_11_2_instance_options(MachineState *machine)
 {
+    ccw_machine_12_0_instance_options(machine);
 }
 
 static void ccw_machine_11_2_class_options(MachineClass *mc)
 {
+    ccw_machine_12_0_class_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
-DEFINE_CCW_MACHINE_AS_LATEST(11, 2);
+DEFINE_CCW_MACHINE(11, 2);
 
 static void ccw_machine_11_1_instance_options(MachineState *machine)
 {
-- 
2.55.0




