Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF37606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=MH+58fg0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoc3-0005bK-9h; Mon, 21 Dec 2026 20:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobf-0005L7-9X
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:59 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobd-0000hO-6I
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:59 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce426453364so4884a12.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902636; x=1798507436; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K1SzfK0evpYeOPSMJnfuAEApEZYVYhKsdV3ieqgsE3A=;
 b=MH+58fg0zyz32TyWI5WqQD2FOwtGEu07Pn5MLbKxpatg8M3Hb/1V/qAikJIrVG1c+g
 TMV4HRnzzxB58tb7IjNeOijrVnZR5CIg/btDiNxojZidXzDMb3WPn2rker7lY9pzbguv
 HvQAK7oX1ycPETeHpHj2FioNmwv7LJs3vjADj8Tcbj3tECk2CxP/nMzMYDv4Xpgg0NM0
 ygokpvjUFh1f4kD/VEY7d3auAYVutxRedIz+SYBHJJ0VMjqg4PttMNQalccihgxV8egJ
 2Cik2+Sfl/QZzbq0yN12pcmwsrEby+tP2QCbrjKJYk2wB+GEHeTX+4ir6c4+GPAuojHF
 1cbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902636; x=1798507436;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K1SzfK0evpYeOPSMJnfuAEApEZYVYhKsdV3ieqgsE3A=;
 b=OTNgKEwB4GNCVoo6NFpSqA8kxftO7o56A17Gn/mz7u8PZl+YLJiyPGaNVEKN0KEuF6
 sR44Y9i0qMmQ4mm1d+DvaX1LZuXIjM8sUworr55TQ9dElyv7WXUNZs/xcs+R7A1Yqqye
 7AT6x64rQ+UDX2Wj0r9wGTNI3dUs8uM/FKHAFHWpzMT/Z4rkpWtSHFMSv9BnMc+KNFAB
 50dIqfs4axjeIyXrW86YI0Gsd/zxMFfEA5dBszIsdhc8lTwYNGwZ5KapfjCWzFRCPA/X
 oW5bmm1jGffic2LcVgUw5ubiskYSC+dlFykWXx8ReuOAefsbTPMwMWCkXBbo5GE3C7OL
 24eQ==
X-Gm-Message-State: AB4q+uFDS2g+oBu2IEjbm2eVtaB5ltKcIqxQYyrdntFq3MRDTQbfWsqb
 ZdL2zoR3lUmCfaY8ynuE5wUGpzMu3DgrB1ThQ/cQY/gKAcQ3oPoqX71Z12KfJ2t2G4ifbocdrz5
 FSYf0E6g=
X-Gm-Gg: AZFdTZfkBsvy0WmHzuALky8BB3FgzpWPJZM9uDRJmcbd+dTJnW6JvG9dlNbaEkb7mtj
 qv0ugiDZ1lICaA1MoMzw6xrmsFRdiHN91WQu0YmUDlvMouRv5j1Mm1Hjp5lSSo6+nK1DOfK2ak7
 NLy8f5oQjWxeTSmefSBgsz/4NacffAxe1lvhVZAtBW13YJiJ0mkTlCs1jRqTPIR7j31nwkjZve1
 ugjLQaYD9yepD2wQwjeBwZCKpdVeQrz8Yb2/g/cnfvO/9X4qQhdVawfgFOjftJ8RufGd2wdsVxb
 /EbQ2bHbF9PPQ8wrfaD8k7SZAm3X+WZEQLrUazikeNOYm+zLP1qe2fdp/F7nDdYw1V5U05M9ap+
 p/3Ioitn7IfvthoF7x/HVTCQPJmY6C2jmuSGMAWX5oRKRZwtkLXFwYgadEeCZM6OQyYkHpOlCUO
 HBvjXH7gpndQ4RCGtFVzwF8eKPeBHScx7OhX6P58+4lDyKNSehlJigiKxvLK4j1/6E79xSFnf9Z
 R3J2ZCtqKFY4d5PKtH+sqgIKVM3ATLvVS56uOBoZ6R09mxu0tKrrMk1Knxe1I7A4RQXUmYqqYnr
 2oLTlM/ePx5/KO/1ku5Nml2DOrsCEvpmcui8ddiKcRUVpY+kOKhMNsDENGxOac6NKSlEybjINbX
 Iq9/dtyLAYRI+gUVHnmRjbSAk71W3/aFh
X-Received: by 2002:a17:90b:3c0c:b0:3bb:97b9:981f with SMTP id
 98e67ed59e1d1-3bbbbbd6535mr801285a91.6.1797902635846; 
 Mon, 21 Dec 2026 17:23:55 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:55 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 6/9] hw/misc/atlantis_prcm: Add boot mode property
Date: Tue, 22 Dec 2026 11:22:58 +1000
Message-ID: <20261222012301.201324-7-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=portias@tenstorrent.com; helo=mail-pg1-x532.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atlantis has 3 boot select GPIOs which are sensed into an MMR,
RCPU_BOOT_MODE_CFG[6:4], in the PRCM on external reset. Each pin state
corresponds to a bit in the boot mode field. RCPU_BOOT_MODE_CFG[5:4] is
used by the bootrom to select the boot media that firmware is loaded
from.

This adds a boot mode device property to the Atlantis PRCM to specify
the reset value of RCPU_BOOT_MODE_CFG[6:4]. The register value mapping
to boot media is removed since it is machine specific. The Atlantis PRCM
just checks that the value fits within the field width and writes it.

The default value for RCPU_BOOT_MODE_CFG[6:4] has changed from 2 to 0.
The PRCM device should not dictate a default boot-mode value and should
just use 0. This should not impact any users since the Atlantis machine
does not support firmware boot which would use the boot-mode value.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/misc/tt_atlantis_prcm.c         | 23 ++++++++++++++++++-----
 include/hw/misc/tt_atlantis_prcm.h |  3 +++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/hw/misc/tt_atlantis_prcm.c b/hw/misc/tt_atlantis_prcm.c
index 31caca08fc..1199109d84 100644
--- a/hw/misc/tt_atlantis_prcm.c
+++ b/hw/misc/tt_atlantis_prcm.c
@@ -9,7 +9,10 @@
 #include "qemu/osdep.h"
 #include "qemu/bitops.h"
 #include "qapi/error.h"
+#include "qemu/error-report.h"
 #include "qemu/log.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/registerfields.h"
 #include "hw/misc/tt_atlantis_prcm.h"
 #include "trace.h"
 
@@ -46,6 +49,7 @@
 #define RCPU_PLL_HSIO_CFG   TO_REG(0x1a0)
 #define RCPU_PLL_PCIE_CFG   TO_REG(0x1ac)
 #define RCPU_BOOT_MODE_CFG  TO_REG(0x1b0)
+FIELD(RCPU_BOOT_MODE_CFG, BOOT_MODE, 4, 3)
 #define RCPU_PLL_I2S_CFG    TO_REG(0x1f4)
 #define RCPU_I2S_DIV_CFG    TO_REG(0x1f8)
 #define RCPU_BUS_CFG        TO_REG(0x1fc)
@@ -77,10 +81,6 @@
 #define PCIE_PLL_BUS_CG_EN  BIT(1)
 #define NOCC_PLL_BUS_CG_EN  BIT(0)
 
-#define RCPU_BOOT_MODE_UART      (0x0 << 4)
-#define RCPU_BOOT_MODE_NOR       (0x1 << 4)
-#define RCPU_BOOT_MODE_SD        (0x2 << 4)
-
 #define RCPU_DOMAIN_SIZE   0x10000
 #define HSIO_DOMAIN_SIZE   0x510
 #define PCIE_DOMAIN_SIZE   0x100
@@ -195,6 +195,13 @@ static void tt_atlantis_prcm_realize(DeviceState *dev, Error **errp)
     memory_region_init_io(&s->mmio, OBJECT(s), c->ops, s,
                           TYPE_TT_ATLANTIS_PRCM, c->regs_size);
     sysbus_init_mmio(sbd, &s->mmio);
+
+    if (s->boot_mode >= BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH)) {
+        warn_report("boot-mode must be less than %lu, "
+                    "boot-mode will be masked and set to %lu.",
+                    BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH),
+                    s->boot_mode & (BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH) - 1));
+    }
 }
 
 static void tt_atlantis_prcm_reset_hold(Object *obj, ResetType type)
@@ -228,7 +235,8 @@ static void tt_atlantis_prcm_rcpu_reset_hold(Object *obj, ResetType type)
     s->regs[RCPU_PLL_PCIE_EN] = 0;
     s->regs[RCPU_PLL_HSIO_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 0);
     s->regs[RCPU_PLL_PCIE_CFG] = PLL_RESET_VAL(0, 2, 3, 1, 250, 0);
-    s->regs[RCPU_BOOT_MODE_CFG] = RCPU_BOOT_MODE_SD;
+    s->regs[RCPU_BOOT_MODE_CFG] =
+        FIELD_DP32(0, RCPU_BOOT_MODE_CFG, BOOT_MODE, s->boot_mode);
     s->regs[RCPU_PLL_MM_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 1);
     s->regs[RCPU_PLL1_MM_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 1);
     s->regs[RCPU_PLL_I2S_CFG] = PLL_RESET_VAL(0, 1, 6, 6, 33, 0);
@@ -305,6 +313,10 @@ static void tt_atlantis_prcm_class_init(ObjectClass *klass,
     c->ops = &tt_atlantis_prcm_ops;
 }
 
+static const Property tt_atlantis_prcm_rcpu_properties[] = {
+    DEFINE_PROP_UINT8("boot-mode", TTAtlantisPRCMState, boot_mode, 0),
+};
+
 static void tt_atlantis_prcm_rcpu_class_init(ObjectClass *klass,
                                              const void *data)
 {
@@ -313,6 +325,7 @@ static void tt_atlantis_prcm_rcpu_class_init(ObjectClass *klass,
     TTAtlantisPRCMClass *c = TT_ATLANTIS_PRCM_CLASS(klass);
 
     dc->desc = "Tenstorrent Atlantis RCPU PRCM Controller";
+    device_class_set_props(dc, tt_atlantis_prcm_rcpu_properties);
     rc->phases.hold = tt_atlantis_prcm_rcpu_reset_hold;
     c->domain = TT_ATLANTIS_PRCM_DOMAIN_RCPU;
     c->regs_size = RCPU_DOMAIN_SIZE;
diff --git a/include/hw/misc/tt_atlantis_prcm.h b/include/hw/misc/tt_atlantis_prcm.h
index 4b72618346..98391b4063 100644
--- a/include/hw/misc/tt_atlantis_prcm.h
+++ b/include/hw/misc/tt_atlantis_prcm.h
@@ -38,6 +38,9 @@ struct TTAtlantisPRCMState {
     MemoryRegion mmio;
 
     uint32_t *regs;
+
+    /* Value of the RCPU_BOOT_MODE boot mode field */
+    uint8_t boot_mode;
 };
 
 struct TTAtlantisPRCMClass {
-- 
2.43.0


