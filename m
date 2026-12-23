Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B23606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=PlFm10S9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPYS-00019o-6t; Wed, 23 Dec 2026 11:51:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPY2-0000yP-Sz
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:46 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPY0-0006d8-H3
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:42 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so10994625e9.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1798044639; x=1798649439; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vHLNasxXYI9pnz0yvKtHnmDmnhldeOtIFEL1wEG/XXY=;
 b=PlFm10S9no3ocQU/u3e7y6J2Uz2yckdIWGOrPRVTRDJdHOqidILovAVijhs5fRt3Y/
 kcOrRii2/LGB66+FqHHzRl15mzo5JEiRb2Y7JpBvtRW/tmHeneh/HsQaIEWHwJyQLXHL
 qtszMpOeHJ2BdbQTPfEDE+6q5coopjDCvXUEswXU3B3mNDhbsxIvx7R/GGQcjmjWyRUu
 lrCfFscsJzU277q017jMfQ9lcn0w0UM6rGB9bTGvoW6barr9b2i9xdADWrA52TrjaQvk
 Dug0WoEIYRQHmbZAHjo7+oBIbuAe5OyqWUkjD2Pc8qwmP550O7aHkjacymMMCJb5Ocsr
 Qkjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044639; x=1798649439;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vHLNasxXYI9pnz0yvKtHnmDmnhldeOtIFEL1wEG/XXY=;
 b=nW44trvB4rG/IVJIUrqYzaVnTa/5hO60aO7k+6gdrf9j2hx/iRgvY5GToLvW+1nUnT
 3Z7TFzqDvBEY+jt5zSlbheV4aSyNmk76T1dUxUCKbtzsv/mWkKduGSezo9crgHUlXpGD
 +Qi0N3HM6/KrOBoFe9a/lm74yCHI90nwfN7MML4ygdV2HReWU5e183+eIB+mTVkE3UuX
 HBmpQW6pdQAS+eMzwGw555I/CiccoRZovs6Ghg5q4M7AQPfp+HsvRuRkgqZc+li7zGxG
 CUh2eFwamAVlhj+PePmzzPE2/C7zPxZp2WQBhTgIOXhq3Wk8QkEg4Cd7oJR/Jxg8J8/g
 ZfGQ==
X-Gm-Message-State: AB4q+uEdkx8koXoJ7Ltz/I7rlrEXyMQaoOA8Uat7U+x61qA4IX0PyrFK
 Vp4vvnAp1Epj4FFptUNI7FmvPLspBlHWLm8v/HNQZo0t843JZ3uXFt7QUwmkfh+9NUiwwcPgYw4
 pfOrQ
X-Gm-Gg: AZFdTZfb4U9bOXq/10IWO/sj5cSbYXfthhy2IxTFxxqltRW1FurLGBdXAtOoQ8YK1Nu
 uGraL2PdfI4xHfUI0OCLl8ZH3XV/1yAwdNvQhB5/WrWdZGvBV903oqiZ7qxZwqEX4JU09LLGDNr
 ACK/x4gPfWGNUDt1qHUwm/NsX056WvuFiUfbwfz5/+4ew6ZjbOL3+BAZui2G6ymEs5ywZk6Blpp
 WlRCQ+skpAiBg5uETOOdKnUmYKydWY2MITg7qIzAw9F5251BItHrCW4+BRjKaofdyVWnF40xm9a
 qdkWqlgKbRa0s4jySufJLCOv01jgygKuYgSpzDyfU7a0mT8Bchc8g69aEJSMYYexTh5hcebU7MC
 Z76qqdyenkzwrBw3YXWabCpDRrwz9jaFONRLWREg9UOULLn1pBXep1cStLo/5NkESUVAUNqlleZ
 DvYoTwmm9EMoJsxPALbjXqxGJaDr7mLYEtJg2XKbL0zy5erRRFQAxMj6Kvn/ave83PSQuiMYRcg
 dnj1Vn3Ld7U8BYpstXtgRuH/WU2ZtxRaOQlDWy/jwXXvwXyIMfa4sb+L+kIRdYrVkWyrILhw9Lw
 ix1JFAuCO+pro7UrFWZ7kNbTS00f3nO+gRJfYD+tFsEtJHjgB7LHsoFe5cb8ZaOzgWiuPg==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id
 5b1f17b1804b1-4bdcf8ba224mr106280025e9.30.1798044638978; 
 Wed, 23 Dec 2026 08:50:38 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:c68c:7997:cf31:4baa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc96c7b69sm78491875e9.3.2026.12.23.08.50.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:50:37 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, qemu-block@nongnu.org, andychiu <andychiu@synology.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, John Snow <jsnow@redhat.com>,
 Abhisek Panda <abhisek.panda1@nutanix.com>
Subject: [PULL 3/3] ahci: Check Bus Master before starting DMA/FIS engines
Date: Wed, 23 Dec 2026 17:50:32 +0100
Message-ID: <20261223165032.2946860-4-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223165032.2946860-1-den@openvz.org>
References: <20261223165032.2946860-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=den@openvz.org; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Abhisek Panda <abhisek.panda1@nutanix.com>

When a Windows guest puts an idle SATA drive into standby, it disables
PCI bus mastering on the AHCI controller but fails to clear the port
engine bits in the port command register. During post-migration
handling, QEMU's ahci_state_post_load function checks only these port
engine bits to determine whether to start the engines and map the FIS
receive buffer and Command List buffer.

Because PCI bus mastering is disabled, DMA access to guest memory is
blocked. The consequences of this allocation depend on the bounce
buffer budget introduced in commit 637b0aa139 ("softmmu: Support
concurrent bounce buffers"), where each PCI device receives a 4 KiB
bounce buffer limit:

1. Silent Guest Memory Corruption (Budget Not Exceeded):
   To start the engine, QEMU allocates 1024 bytes for the command list
   and 256 bytes for the FIS receive buffer (1280 bytes total). With
   one or two active drives, mapping requests succeed by allocating
   private, zero-filled bounce buffers, allowing migration to
   complete cleanly. However, when the guest later resumes the drive
   and stops the port engines, unmapping writes those buffers
   back to the guest memory regions referenced by PxCLB and PxFB
   with zeroes. This leads to silent guest memory corruption.

2. Migration Failure (Budget Exceeded):
   When enough ports are active the 4 KiB bounce buffer budget is
   exceeded. The mapping call fails (e.g., "bad FIS receive
   buffer address") and the destination QEMU aborts migration.

To resolve this issue, skip port engine startup in
ahci_state_post_load() if PCI bus mastering is disabled. When Windows
10 re-enables bus mastering to access the idle drive, traces
show that it explicitly restores the state: it sets the Bus Master bit,
rewrites PxCLB and PxFB, toggles PxCMD to restart the engine, and issues
a COMRESET. Windows 7 does not hit this path because it does not disable
bus mastering during standby.

Reported-by: andychiu <andychiu@synology.com>
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Suggested-by: John Snow <jsnow@redhat.com>
Link: https://lists.gnu.org/archive/html/qemu-devel/2019-09/msg01544.html
Signed-off-by: Abhisek Panda <abhisek.panda1@nutanix.com>
Tested-by: Denis V. Lunev <den@openvz.org>
Reviewed-by: Denis V. Lunev <den@openvz.org>
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 hw/ide/ahci.c         | 17 ++++++++++++++---
 hw/ide/ich.c          |  8 ++++++++
 include/hw/ide/ahci.h |  1 +
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/hw/ide/ahci.c b/hw/ide/ahci.c
index 86f6297dc9..5f842eff13 100644
--- a/hw/ide/ahci.c
+++ b/hw/ide/ahci.c
@@ -172,6 +172,11 @@ static uint32_t ahci_port_read(AHCIState *s, int port, int offset)
     return val;
 }
 
+static inline int ahci_bus_master_enabled(AHCIState *s)
+{
+    return !s->bus_master_enabled || s->bus_master_enabled(s);
+}
+
 static void ahci_check_irq(AHCIState *s)
 {
     int i;
@@ -1625,6 +1630,8 @@ static const IDEDMAOps ahci_dma_ops = {
 
 void ahci_init(AHCIState *s, DeviceState *qdev)
 {
+    s->bus_master_enabled = NULL;
+
     /* XXX BAR size should be 1k, but that breaks, so bump it to 4k for now */
     memory_region_init_io(&s->mem, OBJECT(qdev), &ahci_mem_ops, s,
                           "ahci", AHCI_MEM_BAR_SIZE);
@@ -1792,10 +1799,14 @@ static int ahci_state_post_load(void *opaque, int version_id)
             return -1;
         }
 
-        /* After a migrate, the DMA/FIS engines are "off" and
-         * need to be conditionally restarted */
+        /*
+         * After a migrate, the DMA/FIS engines are "off" and need to be
+         * conditionally restarted. If PCI bus mastering is disabled, leave
+         * the engines stopped because DMA is inactive.
+         */
         pr->cmd &= ~(PORT_CMD_LIST_ON | PORT_CMD_FIS_ON);
-        if (ahci_cond_start_engines(ad) != 0) {
+        if (ahci_bus_master_enabled(s) &&
+            ahci_cond_start_engines(ad) != 0) {
             return -1;
         }
 
diff --git a/hw/ide/ich.c b/hw/ide/ich.c
index c7d50a15c1..638dddea6b 100644
--- a/hw/ide/ich.c
+++ b/hw/ide/ich.c
@@ -110,6 +110,13 @@ static void pci_ich9_reset(DeviceState *dev)
     ahci_reset(&d->ahci);
 }
 
+static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
+{
+    AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
+
+    return PCI_DEVICE(d)->is_master;
+}
+
 static void pci_ich9_ahci_init(Object *obj)
 {
     AHCIPCIState *d = ICH9_AHCI(obj);
@@ -117,6 +124,7 @@ static void pci_ich9_ahci_init(Object *obj)
     qemu_init_irq_child(obj, "update-irq", &d->irq,
                         pci_ich9_ahci_update_irq, d, 0);
     ahci_init(&d->ahci, DEVICE(obj));
+    d->ahci.bus_master_enabled = pci_ich9_ahci_bus_master_enabled;
     d->ahci.irq = &d->irq;
 }
 
diff --git a/include/hw/ide/ahci.h b/include/hw/ide/ahci.h
index cd07b87811..434a6457b5 100644
--- a/include/hw/ide/ahci.h
+++ b/include/hw/ide/ahci.h
@@ -46,6 +46,7 @@ typedef struct AHCIState {
     uint32_t ports;
     qemu_irq irq;
     AddressSpace *as;
+    bool (*bus_master_enabled)(struct AHCIState *s);
 } AHCIState;
 
 
-- 
2.55.0


