Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A488606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WsalrKhi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2sA-0000iC-0E; Tue, 22 Dec 2026 11:37:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2s7-0000hh-DC; Tue, 22 Dec 2026 11:37:55 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2s5-0006EF-Bd; Tue, 22 Dec 2026 11:37:55 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEUAEx3296282; Tue, 22 Dec 2026 16:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=xGgtnxl92gQumsc9y
 InWTq8/PdqP8DUnMvfePvWYvR0=; b=WsalrKhiQhAdeImYE3mxhMMExpyBcGa+P
 10m9AV5YF3xwQFO0Ib6YJ0fx6r0FlhLprBMI8PkI4VCSI9QK5ntj8cI/FGn7HYAa
 RwDa43mGGWjESmQcwW3rZxLrlI9mWFkr9UMKuNpxqcxRSQQEQ/B3geOD3khIToDF
 VILy0QXqMckCMFpob6rjVQOCfeT+7lJ/fQd6Y8YuT3w5iU0IydFwaXfr5QBdYhHW
 FooV5zsJ4dZEwTiR206SJEdXTnYiw5H6dvMPll5NppUNneSSdUAC6PCh1qcSqiMX
 0m3hsPQ5W1+S5Jb9xQk1TiZnbxIw1dpYgZuP4wKoOnC+V+hMJlDzw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm6wvg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:37:51 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEMJe03955668; Tue, 22 Dec 2026 16:37:50 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg173r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:37:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMGbmwS34210518
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 16:37:48 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7AF3958066;
 Tue, 22 Dec 2026 16:37:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CBF4A58059;
 Tue, 22 Dec 2026 16:37:42 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.210.80])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 16:37:42 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, sbhat@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org, clg@redhat.com
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
Subject: [PATCH v6 2/2] ppc/spapr: Preserve VFIO MSI-X shadow and unmap/remap
 BARs across EEH reset
Date: Tue, 22 Dec 2026 22:07:09 +0530
Message-ID: <20261222163717.30344-3-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
References: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfXwZ/lNKRQ20SJ
 TMOrrF0IrMEKccYx4YyCiCW0jiWl3ZzSJ2KAlniHMFsi5WotxBySmPwr54Qs1BvCug4qIiI6c/K
 962CrCD2IKme9F0cwMD1+gaSUnOHKRTimK0cx61K1A1CdaMBkiPbh18T2OWaOEBBIW/RAThh6iH
 oQe/40J2JabReHKIzl3nkf6I1RoeqSPzUT1qhZejiwS0CjXs/4nvWowqIMKGTPIpjO96o/oNjgG
 CNA48IRMyIu9PGMtZgESQgYMIzlI7CqHvMe1B1Co2vtBAoMGtR1pSXBnRCGoma/BPW5UNKLcWxd
 0ayMnj4D8ySs7eBzWk65AGP+0YxcGZk6mDjfwsUg+23kobPN5vFpQKew3k6dyJVeBfiAb1AvCAi
 o7cvNEmkmuVXX3BcJVWwZqp4GkrJeqviiw8Q7NiD71cml9deRurHrjgC48kz9vfgxtyMERe5l6T
 gnRcVdE9/NzT14oQxbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfX00xcZjYxA7h2
 a3qAlyVD4IDI6iDnQDLMSkh0PViXIcbRHj/NfJgf3zSEZnI64koWCJeoAqqfwGNLeMpAk9Wekf3
 bGEdDD+nBHLMZGHqhVs//AtqVcpwReI=
X-Proofpoint-GUID: WFv8IlefrLbbpCOjJfJtaoRX5ZsvWC_p
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2aa75f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=dV5TOdPKWuWJBWG6Xt4A:9
X-Proofpoint-ORIG-GUID: qG-RkUwC-k0FLo6nKT-IbFC4gmct9_gD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220049
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare VFIO PCI devices before a pSeries EEH hot or fundamental PE
reset without destroying the MSI-X state that the guest needs to
recover interrupts.

On pSeries with vfio-no-msix-emulation=true, QEMU maintains the MSI-X
messages used by ibm,change-msi in its software shadow. The Linux EEH
recovery sequence does not necessarily issue ibm,change-msi again.
Preserve the shadow by avoiding msix_reset(). Clear only MSI-X Enable in
Message Control using QEMU's cached config word and write it through
pci_host_config_write_common() to release the host irqfds cleanly.

Before initiating the reset, release all direct mmap BAR subregions
using vfio_region_unmap() so that MMIO accesses during the reset window
fall back to the VFIO region read/write path.

After a successful ibm,configure-pe RTAS call (VFIO_EEH_PE_CONFIGURE),
recreate direct BAR mmaps with vfio_region_mmap() for any unmapped
regions.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/ppc/spapr_pci_vfio.c | 119 ++++++++++++++++++++++++++++++++--------
 1 file changed, 95 insertions(+), 24 deletions(-)

diff --git a/hw/ppc/spapr_pci_vfio.c b/hw/ppc/spapr_pci_vfio.c
index a748a0bf4c..cee5d9fdd1 100644
--- a/hw/ppc/spapr_pci_vfio.c
+++ b/hw/ppc/spapr_pci_vfio.c
@@ -32,6 +32,8 @@
  * Interfaces for IBM EEH (Enhanced Error Handling)
  */
 #ifdef CONFIG_VFIO_PCI
+#include "hw/vfio/pci.h"
+
 static bool vfio_eeh_container_ok(VFIOLegacyContainer *container)
 {
     /*
@@ -233,47 +235,74 @@ int spapr_phb_vfio_eeh_get_state(SpaprPhbState *sphb, int *state)
     return RTAS_OUT_SUCCESS;
 }
 
-static void spapr_phb_vfio_eeh_clear_dev_msix(PCIBus *bus,
-                                              PCIDevice *pdev,
-                                              void *opaque)
+static void spapr_phb_vfio_eeh_prepare_dev(PCIBus *bus,
+                                           PCIDevice *pdev,
+                                           void *opaque)
 {
-    /* Check if the device is VFIO PCI device */
+    VFIOPCIDevice *vdev;
+    uint16_t flags;
+    int i;
+
     if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
         return;
     }
 
+    vdev = VFIO_PCI_DEVICE(pdev);
+
     /*
-     * The MSIx table will be cleaned out by reset. We need
-     * disable it so that it can be reenabled properly. Also,
-     * the cached MSIx table should be cleared as it's not
-     * reflecting the contents in hardware.
+     * Direct BAR mmap access is not reliable while the PE is in an error
+     * state or undergoing reset. Release the mmap-backed subregions before
+     * changing MSI-X state so that BAR accesses fall back to the VFIO
+     * region read/write path during the reset window.
      */
-    if (msix_enabled(pdev)) {
-        uint16_t flags;
-
-        flags = pci_host_config_read_common(pdev,
-                                            pdev->msix_cap + PCI_MSIX_FLAGS,
-                                            pci_config_size(pdev), 2);
-        flags &= ~PCI_MSIX_FLAGS_ENABLE;
-        pci_host_config_write_common(pdev,
-                                     pdev->msix_cap + PCI_MSIX_FLAGS,
-                                     pci_config_size(pdev), flags, 2);
+    for (i = 0; i < PCI_ROM_SLOT; i++) {
+        vfio_region_unmap(&vdev->bars[i].region);
     }
 
-    msix_reset(pdev);
+    if (!msix_enabled(pdev)) {
+        return;
+    }
+
+    /*
+     * Disable MSI-X by clearing the Enable bit in the MSI-X Message
+     * Control register.  We use the cached config value to avoid a
+     * config-space read while the PE may still be frozen.
+     *
+     * Writing through pci_host_config_write_common() causes VFIO to:
+     *   - release the active MSI-X vector eventfds,
+     *   - remove the KVM irqchip routes,
+     *   - disable the VFIO MSIX_IRQ_INDEX,
+     * so that the subsequent MSI-X Enable write from the guest driver
+     * is seen as a clean disabled-to-enabled transition and all
+     * vectors are re-armed through vfio_msix_vector_do_use().
+     *
+     * Do NOT call msix_reset() here.  On pSeries, QEMU's MSI-X table
+     * is a software shadow populated by the ibm,change-msi RTAS call.
+     * The EEH recovery sequence does not necessarily re-issue
+     * ibm,change-msi, so the shadow contains the only copy of the
+     * message addresses and data that Linux EEH will restore.
+     * msix_reset() would zero those shadow entries, leaving
+     * vfio_msix_enable() with no vectors to pass to
+     * vfio_msix_vector_do_use() and the device would never recover
+     * interrupts.
+     */
+    flags = pci_get_word(pdev->config + pdev->msix_cap + PCI_MSIX_FLAGS);
+    flags &= ~PCI_MSIX_FLAGS_ENABLE;
+    pci_host_config_write_common(pdev,
+                                 pdev->msix_cap + PCI_MSIX_FLAGS,
+                                 pci_config_size(pdev), flags, 2);
 }
 
-static void spapr_phb_vfio_eeh_clear_bus_msix(PCIBus *bus, void *opaque)
+static void spapr_phb_vfio_eeh_prepare_bus(PCIBus *bus, void *opaque)
 {
-       pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_clear_dev_msix,
-                                     NULL);
+    pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_prepare_dev, NULL);
 }
 
 static void spapr_phb_vfio_eeh_pre_reset(SpaprPhbState *sphb)
 {
-       PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
+    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
 
-       pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_clear_bus_msix, NULL);
+    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_prepare_bus, NULL);
 }
 
 int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
@@ -305,6 +334,46 @@ int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
     return RTAS_OUT_SUCCESS;
 }
 
+static void spapr_phb_vfio_eeh_post_configure_dev(PCIBus *bus,
+                                                  PCIDevice *pdev,
+                                                  void *opaque)
+{
+    VFIOPCIDevice *vdev;
+    int i;
+
+    if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
+        return;
+    }
+
+    vdev = VFIO_PCI_DEVICE(pdev);
+
+    for (i = 0; i < PCI_ROM_SLOT; i++) {
+        VFIORegion *region = &vdev->bars[i].region;
+
+        if (region->nr_mmaps && !region->mmaps[0].mmap) {
+            if (vfio_region_mmap(region)) {
+                error_report("Failed to mmap %s BAR %d. "
+                             "Performance may be slow",
+                 vdev->vbasedev.name, i);
+            }
+        }
+    }
+}
+
+static void spapr_phb_vfio_eeh_post_configure_bus(PCIBus *bus, void *opaque)
+{
+    pci_for_each_device_under_bus(bus,
+                                  spapr_phb_vfio_eeh_post_configure_dev,
+                                  NULL);
+}
+
+static void spapr_phb_vfio_eeh_post_configure(SpaprPhbState *sphb)
+{
+    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
+
+    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_post_configure_bus, NULL);
+}
+
 int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
 {
     int ret;
@@ -314,6 +383,8 @@ int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
         return RTAS_OUT_PARAM_ERROR;
     }
 
+    spapr_phb_vfio_eeh_post_configure(sphb);
+
     return RTAS_OUT_SUCCESS;
 }
 
-- 
2.54.0


