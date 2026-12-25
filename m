Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB285606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+1IaesQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh2jw-0001Ib-Au; Fri, 25 Dec 2026 05:41:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh2js-0001Ht-S5
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 05:41:33 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xh2jr-0001Us-11
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 05:41:32 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f71743cfafso21715285ad.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 02:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798195289; x=1798800089; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7PyyrGcxpTm+aCZBBTmhCzRdjj+2+yO+o0qmMf5pUd4=;
 b=z+1IaesQKzyDx7K8vj9CH5gCwSGLXDDvNxJvwWXt42EGUOOrr47J1V5/+FrRay75sy
 aHqZ81bfMODbb/Nla45YfVgDgLGfLILtJ18NBa9Z677IvZizwYX4pR0qNypoZSLgV+29
 dAZwKBaAcKDlxUlshFv74xXu1KLXcnaKw8QC8iM5igbG88GGqt/r2dfKeS7tXPIcyOpu
 f7DSchscyr2vx16wpiS+4om/ADtwnq/Kd2OztRWCDNHbgbfSeGYw7fHiSfcS02Cejj2l
 L4nNSy1xUO6BjIS7Vx3yRVjYTosuxtaUmgAyOXy6gPtC/GjbbXDnDGLIhXl4dS9Rh9kL
 JtVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798195289; x=1798800089;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7PyyrGcxpTm+aCZBBTmhCzRdjj+2+yO+o0qmMf5pUd4=;
 b=tYDLg25iHXCI3hAHScjTcqulMdBlAdwOuiro5qJdXdhhyNPYprWShPfCp5t1DOo3yy
 eK0dqJXCaDSumAG8z3MH9JRwww7rWZGcPHHMgi+c3qs2b2MSmZhjPWqhu/SscjU11+mL
 xHzD12Dvw9owO7TFmiy0p0cMPDYRj9mMTH3UK/txz0wlHo6gvWAOWFztsl0ggeTMv8NU
 J1LfWT1FAGB9r1sZ4/sN6c950Qc9sOfrDNBy+Ub34mfkzjTuCiO3UX3EwNbyJ8fQy0Vu
 CRbokAGQG9BYj0Ki+rQVFxbBvjSPGKYFAGoEmXtf7qDTcxUM6RYOuARdtFZxKNyov2bg
 jg1g==
X-Gm-Message-State: AB4q+uHCMp8EunHnvLrO3M0Qd3naShgHye1AxH9F/8mqbPKSahwcPLRI
 MmWQ9xGuuyCw5djZcLScd5votSZRMRpQ1Gles1P/U8L105Aaz5Do5QCJ
X-Gm-Gg: AZFdTZdNiAMwfCN6hVo3fhcPDvcSTaZIbf9AonJ5vWZwbSx4d7YwZLSQNY14bogUNgF
 XoM3IoZZ8HfBcIvHN8wGNCN2l35KRpZS+JaTXOhuH6585NHBwDRPWCDcuW/uoE6BpmVGTYqqZXc
 AdvuMIZyP4svv9tSDfYiHsswvUHBWJGxSar7AMiP1XWE9LBiPWKpyCWpfWnKAYqvbyYLLNu3wtj
 inleCsjdEJ7fj6H77llwV1isM8r5Eflz7y244eq0lOVUoNqD61TFLkUwy7yE3GXDf3pajdhz0xM
 PSmiv62tzgBOoI6QFXr5AgZYl6XSPqMgl8bwRu+bj42SOkLnbZw3ZTBs/5hs5QRyewI0PcykjID
 qpVxLZ+CX2eXg2rn8p6sAz0z4ZO9ZJC7BNI5Tw1FHr+IVX2SQum6mOQ6RF5ny6OYhs60nl2QTwp
 /SEYoCgY6dRQOm3vCazGQYGH8w1EpZhHPEd+S8vzjzBpZfwYQRSKeVhng1tAFDKx2Y6vOsMvlAn
 6LArCIKeSrmI+0vFWZEQAx8++nsuYUEKhqeoyHQpRGt+r56xUpUSY1EioFv/L3G0aMiDFAt7SgA
 DrDmG9NfAGBXeIyK6JO3O8AvQc3bOL6Xd1GY5b0tRf8qeN4dakX/tCvFdwWcojrssEdXNvx6Oh8
 5pviR+tOB70IL5gXSXVaxuVTUU9Y5gaZs0Iw4JrxPXP46/crPL8AB
X-Received: by 2002:a17:903:2302:b0:2e2:dfb8:818a with SMTP id
 d9443c01a7336-2f77233b21dmr113812565ad.62.1798195288977; 
 Fri, 25 Dec 2026 02:41:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f793fa385esm53548975ad.71.2026.12.25.02.41.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 02:41:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 25 Dec 2026 10:41:18 +0000
Subject: [PATCH] hw/pci-host/pnv_phb5: avoid re-initializing mr_regs in realize
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBA0auEWXfADFSoVxEXmXRiRm0aEi1C6
 d1N7fIt/l+hSlGpcDErFFm06pwabGfAR5fugjo2A53obIl6zGnBHLnHqeBL3BO9D8EONDpmhpb
 lIkG//+X1drh++CH+vX9g235l6wWOdAAAAA==
X-Change-ID: 20261225-pnv-phb5-mr-leak-ccff192dabbb
To: qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pnv_phb5_realize() calls pnv_phb4_realize(), which already initializes
phb->mr_regs via memory_region_init_io() with pnv_phb4_reg_ops and
registers it as a QOM child of the PHB. Re-initializing &phb->mr_regs
immediately afterward with pnv_phb5_reg_ops overwrites the MemoryRegion
struct without finalizing the first instance, leaking its QOM property
hash table and name string (852 bytes across 6 PHB instances on
powernv10) and leaving a dangling QOM child property.

Store the register MemoryRegionOps and PHB version in PnvPHB4Class so
pnv_phb4_realize() initializes phb->mr_regs once with the proper ops
and name for both PHB4 and PHB5, and drop the redundant
pnv_phb5_realize().

Fixes: ea87cc5e3cec ("hw/pci-host: Split PowerNV PHB5 code from PHB4 files")
AI-used-for: code
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/pnv_phb4.c         |  9 ++++++---
 hw/pci-host/pnv_phb5.c         | 18 +++---------------
 include/hw/pci-host/pnv_phb4.h |  3 +++
 3 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/hw/pci-host/pnv_phb4.c b/hw/pci-host/pnv_phb4.c
index a8d64c0e5a..ecf4d78e68 100644
--- a/hw/pci-host/pnv_phb4.c
+++ b/hw/pci-host/pnv_phb4.c
@@ -2026,6 +2026,7 @@ void pnv_phb4_realize(DeviceState *dev, Error **errp)
 {
     PnvPHB4 *phb = PNV_PHB4(dev);
     XiveSource *xsrc = &phb->xsrc;
+    PnvPHB4Class *phb4c = PNV_PHB4_GET_CLASS(phb);
     int nr_irqs;
     char name[32];
 
@@ -2033,9 +2034,9 @@ void pnv_phb4_realize(DeviceState *dev, Error **errp)
     phb->big_phb = phb->phb_id == 0 || phb->phb_id == 3;
 
     /* Controller Registers */
-    snprintf(name, sizeof(name), "phb4-%d.%d-regs", phb->chip_id,
-             phb->phb_id);
-    memory_region_init_io(&phb->mr_regs, OBJECT(phb), &pnv_phb4_reg_ops, phb,
+    snprintf(name, sizeof(name), "phb%d-%d.%d-regs", phb4c->version,
+             phb->chip_id, phb->phb_id);
+    memory_region_init_io(&phb->mr_regs, OBJECT(phb), phb4c->reg_ops, phb,
                           name, 0x2000);
 
     /* Setup XIVE Source */
@@ -2160,6 +2161,8 @@ static void pnv_phb4_class_init(ObjectClass *klass, const void *data)
     rc->phases.enter = pnv_phb4_reset;
 
     /* Initialize RO-mask of registers */
+    phb4c->version = 4;
+    phb4c->reg_ops = &pnv_phb4_reg_ops;
     pnv_phb4_ro_mask_init(phb4c);
 }
 
diff --git a/hw/pci-host/pnv_phb5.c b/hw/pci-host/pnv_phb5.c
index ec6dfbe2b2..12eda31c43 100644
--- a/hw/pci-host/pnv_phb5.c
+++ b/hw/pci-host/pnv_phb5.c
@@ -175,26 +175,14 @@ static const MemoryRegionOps pnv_phb5_reg_ops = {
     .endianness = DEVICE_BIG_ENDIAN,
 };
 
-static void pnv_phb5_realize(DeviceState *dev, Error **errp)
-{
-    PnvPHB4 *phb = PNV_PHB4(dev);
-    char name[32];
-
-    pnv_phb4_realize(dev, errp);
-
-    /* Controller Registers */
-    snprintf(name, sizeof(name), "phb5-%d.%d-regs", phb->chip_id,
-             phb->phb_id);
-    memory_region_init_io(&phb->mr_regs, OBJECT(phb), &pnv_phb5_reg_ops, phb,
-                          name, 0x2000);
-}
-
 static void pnv_phb5_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
+    PnvPHB4Class *phb4c = PNV_PHB4_CLASS(klass);
 
-    dc->realize         = pnv_phb5_realize;
+    phb4c->version      = 5;
+    phb4c->reg_ops      = &pnv_phb5_reg_ops;
     dc->user_creatable  = false;
 
     rc->phases.enter = pnv_phb5_reset;
diff --git a/include/hw/pci-host/pnv_phb4.h b/include/hw/pci-host/pnv_phb4.h
index 8d5822f339..26f6ec6a9c 100644
--- a/include/hw/pci-host/pnv_phb4.h
+++ b/include/hw/pci-host/pnv_phb4.h
@@ -167,6 +167,9 @@ typedef struct PnvPHB4Class {
      *            0 => RW bit
      */
     uint64_t ro_mask[PNV_PHB4_NUM_REGS];
+
+    uint32_t version;
+    const MemoryRegionOps *reg_ops;
 } PnvPHB4Class;
 
 void pnv_phb4_pic_print_info(PnvPHB4 *phb, GString *buf);

---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261225-pnv-phb5-mr-leak-ccff192dabbb

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


