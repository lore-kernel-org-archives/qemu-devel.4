Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B30606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlCc8YR4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZG4-0004rG-1X; Wed, 23 Dec 2026 22:12:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFg-0004Oh-Mo
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:12:28 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFe-00049C-Dh
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:12:23 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so1507328f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081941; x=1798686741; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=irjaKN9bNLrZp7KMw8i74miYlJrYzPDkTca8AtQQHgA=;
 b=QlCc8YR4QTDUyfIL3w6ZjRkL6UkudHNTBkBPHgVOw8bXA3QobrYqvuvHmlX2RBCBQv
 4qzP/AJ2v6/WkFTCPmI5Rg/glPj/AlZ6BhXwi2aa+ISJqBnrSZUFmyE/aba1icPqUibT
 AT+z6008l5p4eciD1WQ6c/P3xrmsb3zXDKuw2qG3HFEVy1BF/ZsEQu536yxuMZ3liC75
 4A8yCe3oa3HcRAXxfICpapZwcLDuOIjQZ5t+aTd1UC3RT37yM+chav70H6856sEicemB
 zbPD8gUIoePB6bXo8mMtiWJ1JW/HSb+4gBC2UB4OOUyJQW1bi2RhCi6oJeJBVm6dyWT1
 2Qug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081941; x=1798686741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=irjaKN9bNLrZp7KMw8i74miYlJrYzPDkTca8AtQQHgA=;
 b=IiXZZFVhFUosoWH7MfRzxWzgjBtTynIKViV0FRcpaLZTZsibfydkDt1NhpPEOp9B+E
 PWE+mCI7akx5t1RGaOhY/CajRPxrkndOMGazxjHCpIMlilf7On95eur29SbA7amzuwqp
 4p928AdaU4HxGgcJxfe3v7L4SYYfbgP8CyiPvJpCMolrpdk8NiS06R0+tNL/dcgDbACD
 sKhRI3XXT/tvRkizeJAeNXR/FBKunJG4erNRNlygbtNOhKC4LUgfN/Yb7Doy2j3P/n5t
 w0iDTKtDDNnGY8KzLuG/zpI8JPIIL5I7O1YPp0KOBXoD8BJeAaTo+7NJhiYFJ5/X87Aa
 UsTA==
X-Gm-Message-State: AB4q+uG/UUD8VLAVZzm+Al3xup2yETDa8GN41WH8TjbsNeJM4/RGVQjq
 IfJuv7S8dgr7hP0t/4BLJVBiBCsQApcIlnbBp6csZVE3psQ9cFCWQG7FQmptPFpLBmccow==
X-Gm-Gg: AZFdTZevVJCTM64P8AeJ7JRBMKbQhBKBbIdN8AHWxsA0Ekp+OnJT4tb6mg+/m4Yvgxt
 zK32ckqAEMjZtRL6RF335IbHNm/2wpWdvjK0i+ybkxg9CEK7eWm3pK7v59ax1tYqkcKGRs8RZGq
 Kg4zYj5EsM7uQ9ccPv6/g+T/bvmsJx5WM5fspEl2qF+ZzLA5+OaPtvt5Ji0xGbNn9YmNc6OAVJQ
 UIMJR56qFYcXe25BW1x0uoO9lyVcPViI661iYJdROXo6tSfEcIy5BdW6hDKVqUgNHTKlB0k9b/D
 AOeqeGn+4vPaWD7+lCKuWYwbdf2tqoUOp4b0yc2Zutb8PL2SqdfSjYcO1afr63FzID2wgVHu9d8
 wJTcjowkVDSvcrsanEjGPrs7lsd4HXY9afzHn83qcPtGa09pgwqEzpH+LURSdMeYJW1xcBcm/wv
 CsAkPUsNhVR0Mhv9p6jlbPcLoS4VR0gfEmNPcVzGG0Y6upUe+6xUy4jXfXVMmP6M3TLLokYZc5+
 92OZk+ApSbRpjwVGj2voRJjp6VguLIYx/sV59CAStzImsvEmgVKh9vXjdInHQc5nV+eOkd2eevd
 Nt5q9IfOj4GjJsiZExc7Zz2SwHDhz1Ik8vckMZgf4R1Li/C3R4PVLjuGRqA1r2iSSh839llwVuf
 U/eJw+2no9f0hRTAnV4Xh
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id
 ffacd0b85a97d-4effbcbfc25mr9485424f8f.13.1798081940883; 
 Wed, 23 Dec 2026 19:12:20 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.12.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:12:19 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com
Subject: [PATCH v3 15/15] hw/arm/virt: add support of dynamic remote port
 devices
Date: Thu, 24 Dec 2026 04:11:20 +0100
Message-ID: <20261224031120.1124583-16-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Add support to dynamically instantiate Remote Port's
memory master and gpio devices.

The RP's memory master allows guests to communicate with
models implemented by remote peers on external simulators
such as SystemC.
The RP gpio allows such external models to generate IRQs
to guests.

The example invocation is:

    ./qemu -M virt -cpu cortex-a53 -dtb <file>
...
    -chardev socket,id=pl-rp,path=<socket> \
    -device remote-port,id=rp0,chrdev-id=pl-rp,sync=on \
    -device remote-port-memory-master,rp-adaptor0=rp0,rp-chan0=0,map-num=1,map-offset=0x3c000000,map-size=0x1000 \
    -device remote-port-gpio,rp-adaptor0=rp0,rp-chan0=2,num-gpios=1

The guest device tree would need an entry covering address
range and IRQs.

As of now, the guest's visible address range and IRQ depends
on '-device' order.

Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/arm/Kconfig       | 1 +
 hw/arm/virt.c        | 4 ++++
 hw/core/sysbus-fdt.c | 4 ++++
 3 files changed, 9 insertions(+)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 852e33fbcc..0d4727c5a8 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -9,6 +9,7 @@ config ARM_VIRT
     imply TPM_TIS_I2C
     imply NVDIMM
     imply IOMMUFD
+    imply REMOTE_PORT
     select ARM_GIC
     select ARM_GICV5 if TCG
     select ACPI
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..f67697be18 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -94,6 +94,8 @@
 #include "hw/cxl/cxl_host.h"
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
+#include "hw/core/remote-port-gpio.h"
+#include "hw/core/remote-port-memory-master.h"
 
 static GlobalProperty arm_virt_compat_defaults[] = {
     { TYPE_VIRTIO_IOMMU_PCI, "aw-bits", "48" },
@@ -4180,6 +4182,8 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_UEFI_VARS_SYSBUS);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_ARM_SMMUV3);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_WDT_SBSA);
+    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_REMOTE_PORT_MEMORY_MASTER);
+    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_REMOTE_PORT_GPIO);
 #ifdef CONFIG_TPM
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
 #endif
diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
index 12238570b5..bafd72a0ab 100644
--- a/hw/core/sysbus-fdt.c
+++ b/hw/core/sysbus-fdt.c
@@ -37,6 +37,8 @@
 #include "hw/uefi/var-service-api.h"
 #include "hw/arm/fdt.h"
 #include "hw/watchdog/sbsa_gwdt.h"
+#include "hw/core/remote-port-memory-master.h"
+#include "hw/core/remote-port-gpio.h"
 
 /*
  * internal struct that contains the information to create dynamic
@@ -142,6 +144,8 @@ static const BindingEntry bindings[] = {
     TYPE_BINDING(TYPE_RAMFB_DEVICE, no_fdt_node),
     TYPE_BINDING(TYPE_UEFI_VARS_SYSBUS, add_uefi_vars_node),
     TYPE_BINDING(TYPE_WDT_SBSA, no_fdt_node),
+    TYPE_BINDING(TYPE_REMOTE_PORT_MEMORY_MASTER, no_fdt_node),
+    TYPE_BINDING(TYPE_REMOTE_PORT_GPIO, no_fdt_node),
     TYPE_BINDING("", NULL), /* last element */
 };
 
-- 
2.43.0


