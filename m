Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35A4606A687
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=WeI5BG7e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig8f-0008Vy-4A; Tue, 29 Dec 2026 17:57:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig8T-0008F5-Kb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:57:43 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig8R-0000Pl-Qs
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:57:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798585058; bh=8iP0qowLSGN71Abs1QQWN7v0GdEYA1z1ItXx5B2gTRc=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=WeI5BG7e9blZPXVbkO1+MsHOJNTIBkVQrmtm0Fd3BqKTAxMox2HacGcjV/zs7bWH9
 IZs4WuHQJAeC2JV34QGAJJ8Yvwzrpn0TdTDbezAKyZ3Wl+QKI83eiU/qdFo7XAOPVh
 zHmfcdZthmsgBZGyCW3SExVtKNFiGrfAz2BI1ey8=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:57:38 +0100 (CET)
X-EA-Auth: DW3LBiE4Oez4yet9YTy/3581dZ5x8adP51/ovlfM2ZjljOeBW40MzPwlpiqt+pYMr1p6jDbLU09dhRSGSQ0r/37I+qhqkUtu
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 159/159] hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap()
 static
Date: Tue, 29 Dec 2026 23:55:53 +0100
Message-ID: <20261229225555.29645-10-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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

From: Shraavasti Bhat <shraavastib@gmail.com>

Functions pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are made static.
Their only caller is pcie_host_mmcfg_update(), in the same file.
The prototypes are removed from include/hw/pci/pcie_host.h.
pcie_host_mmcfg_init() is kept public, given it is used by gpex,
xilinx-pcie, aspeed_pcie.
pcie_host_mmcfg_update() is kept public as it is used by q35, ppc440.
No functional change.

Signed-off-by: Shraavasti Bhat <shraavastib@gmail.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261225204945.54407-1-shraavastib@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/pci/pcie_host.h | 2 --
 hw/pci/pcie_host.c         | 5 ++---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/include/hw/pci/pcie_host.h b/include/hw/pci/pcie_host.h
index f09de76bfe62..28b4cf706bad 100644
--- a/include/hw/pci/pcie_host.h
+++ b/include/hw/pci/pcie_host.h
@@ -49,9 +49,7 @@ struct PCIExpressHost {
     MemoryRegion mmio;
 };
 
-void pcie_host_mmcfg_unmap(PCIExpressHost *e);
 void pcie_host_mmcfg_init(PCIExpressHost *e, uint32_t size);
-void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr, uint32_t size);
 void pcie_host_mmcfg_update(PCIExpressHost *e,
                             int enable,
                             hwaddr addr,
diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
index 3717e1a08614..65343a077a73 100644
--- a/hw/pci/pcie_host.c
+++ b/hw/pci/pcie_host.c
@@ -82,7 +82,7 @@ static void pcie_host_init(Object *obj)
                           PCIE_MMCFG_SIZE_MAX);
 }
 
-void pcie_host_mmcfg_unmap(PCIExpressHost *e)
+static void pcie_host_mmcfg_unmap(PCIExpressHost *e)
 {
     if (e->base_addr != PCIE_BASE_ADDR_UNMAPPED) {
         memory_region_del_subregion(get_system_memory(), &e->mmio);
@@ -99,8 +99,7 @@ void pcie_host_mmcfg_init(PCIExpressHost *e, uint32_t size)
     memory_region_set_size(&e->mmio, e->size);
 }
 
-void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr,
-                         uint32_t size)
+static void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr, uint32_t size)
 {
     pcie_host_mmcfg_init(e, size);
     e->base_addr = addr;
-- 
2.55.0




