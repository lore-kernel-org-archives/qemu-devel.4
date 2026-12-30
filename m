Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F9A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=l4re.org header.i=@l4re.org header.a=rsa-sha256 header.s=mx header.b=cFh6UP3i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xitSB-0005pf-Mu; Wed, 30 Dec 2026 08:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adam@l4re.org>) id 1xitS2-0005oG-3z
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 08:10:46 -0500
Received: from os.inf.tu-dresden.de ([141.76.48.99])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adam@l4re.org>) id 1xitRz-0002rK-VU
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 08:10:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=l4re.org;
 s=mx; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
 Content-Transfer-Encoding:References:In-Reply-To:Reply-To:Content-ID:
 Content-Description; bh=e98jzXKNmvB3CQjNfiqfGxs+k0nT3tu/qfPZGPHdzHc=; b=cFh6U
 P3iOo0au3MbKTiip2RTLZ8Sz0rN6bw7/JVjGv74IQC9rJm5noitJ+qrp8L9XeLDl/W8UMkiMuhoHQ
 slW8zzQRfEdy0U810jIXc8/tA0r0Sk/TN0kHieuBaMWedDAIVYQMf+h0zFsrm39YI6R8BPbOEurUC
 rK/UoYqXJckeUNiY9WPqhfuCmSN3MmRBTYujm0kzASCAzgz185ItbhRUb849v6sVFGOMtlUYE8XRU
 CYoL/66a5hr19NhYvbq6EZAqtpgJDs3pNZOTA+5qezLJcjPMICCjBsm7f+mv7OoeYbwUnk8Q9SpXl
 HepInEzHMn9cCoSY5Xcq8xinP63Pg==;
Received: from erwin.inf.tu-dresden.de ([141.76.48.80]
 helo=os.inf.tu-dresden.de) by os.inf.tu-dresden.de with esmtps
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:secp256r1) (Exim 4.100.4)
 id 1xitRv-00000009kOB-1Lfl; Wed, 30 Dec 2026 14:10:39 +0100
Date: Wed, 30 Dec 2026 14:10:36 +0100
From: Adam Lackorzynski <adam@l4re.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH] hw/intc/arm_gicv3_cpuif: Fix MISR.VGrp0D
Message-ID: <azUCzJ-WftKnezTH@os.inf.tu-dresden.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
User-Agent: Mutt/2.4.1 (2026-07-04)
Received-SPF: pass client-ip=141.76.48.99; envelope-from=adam@l4re.org;
 helo=os.inf.tu-dresden.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


When setting up maintenance interrupts for group 0, check for group 0 in
VMCR instead of group 1.

Fixes: 83f036fe3d56 ("hw/intc/arm_gicv3: Add accessors for ICH_ system registers")
AI-used-for: code
Signed-off-by: Adam Lackorzynski <adam@l4re.org>
---
 hw/intc/arm_gicv3_cpuif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 5145386620..8a9b4bfde1 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -453,7 +453,7 @@ static uint32_t maintenance_interrupt_state(GICv3CPUState *cs)
     }
 
     if ((cs->ich_hcr_el2 & ICH_HCR_EL2_VGRP0DIE) &&
-        !(cs->ich_vmcr_el2 & ICH_VMCR_EL2_VENG1)) {
+        !(cs->ich_vmcr_el2 & ICH_VMCR_EL2_VENG0)) {
         value |= ICH_MISR_EL2_VGRP0D;
     }
     if ((cs->ich_hcr_el2 & ICH_HCR_EL2_VGRP1EIE) &&
-- 
2.47.3

