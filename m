Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C518606A320
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCielCM9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgzz9-0003sD-TK; Fri, 25 Dec 2026 02:45:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xgzz6-0003qY-Df
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 02:45:04 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xgzz4-0005SH-Ph
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 02:45:04 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f74b3a1c2bso24095955ad.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 23:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798184701; x=1798789501; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6RxMrvqDFzEXxFgclCsIPL1jCfAjfngDTkQpUinh/Rs=;
 b=vCielCM9ZnwZPv+ZdXu0ekkeiP3sSiBh8VMcad/DZvnfZ0u06FkyO7cHOZ5zx++K85
 ioiC08tqdbryjQ7c4UiONL3bMEuQFiDgALHr2/JngKU+lNJe3GQBzdPQ3P1TGWgRVNM2
 hIwXQicAo+TLm9AN+JA97uF6FSFbc0lc5GGhGDJZEzNc7D2GQdbdxuMRm/W0SCo1boT4
 m7sm3kzO8n2PElTEh0RisjEpVBlSoSDnuDXLDCDtJBfje9tYHBBQP/iTAuX0b2PTDEEU
 es7qFQrrd8+Bl/BRV/24JoNBGGS81gChGTpbifPwo3W1twQUkpHdh6y9PfFX+L6yD0Tc
 vhwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798184701; x=1798789501;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6RxMrvqDFzEXxFgclCsIPL1jCfAjfngDTkQpUinh/Rs=;
 b=NKTZMPkKzi1VNLxlvutivW7XYWfEv7bK3VeTzyja7IfTtgVcfpPGZgXQgYxnnJ223m
 LWDXukT0xSTWBdYyel0RBfRAKh8lu1mHALxaDJE/qi+CSrfSiJ2mE5tuKwK5qOhBgBDj
 reRixWhlSD2ozXsH5jPHoO+qwapa90eiWZRT16pAP9JwoXUdA001ZNpB8PlIHm0MEp8p
 VUtjsB/wLZ099NdZH+dZsaZSIgM4gUVPsD69sKIVJPa7Y5Mur10IiSFIuC92Me+iBati
 WP+bBGEAKSREfy1FWoiFKx7rBslEpdjLYK6h/2irWADD30iHN+prxguo7fki5/vb/4t8
 ATbQ==
X-Gm-Message-State: AB4q+uEFXfKBXJfaInI5c/LFx+hVvfKDEzk1q1EfHE99T6RYesej3QhF
 pdV0Mx1hY6+xAOpRMOs96gC49e02Vrddq+FiZ0oEIF4oTVgwFlSfKWXlRwrmbk8mw8s=
X-Gm-Gg: AZFdTZckifMLddjaOl3Z9P9QZhjtFyC9gCsy9rioahVLCW06mDPNTdmwBiYaMMEHwHh
 fxYZTmZ1Q1P3CSlz6Y1BFS4I4PrU8GQgq4uyo6U/KOM3ZxbAPABF5Bdj9L/wZoozpGBTGGCwqXj
 PbhuQACx3g38tkAvCOdaeFYo13Qq/aHWrPekYJNBy6EAdrBQpGOwb9gaP2XTQFJwGK20Kv2OVzk
 rvZbfCuNpZudz9TKMswqQASmuALhjT3ydopwxCpQUwvgjGoUwVuNyQb3VaxeHSwUELm0/FxVupD
 ZQ9Jd7mY7n0X3oPAZeA/ilsAZ6VaqmbNTEIHofslM2NMHI9XN/uvKfEk2u6M46Hn8KieEO5TllS
 45xeLmpzN6TcFoqS8oT883vH0AdBW7KnVYXRGp2i9j2W00AxicXnJoHso5QKkHkF10Okob9vkUL
 4qUMO+a25n8ZIJsTOaxWf0+kQaJikyVG1ce7zLrq+TwEUCw8ypXLs2v6JpupxQLHxqAbNflbyDN
 UhtOl+Sl3bxFotMHsRynqYBeXDrLd4BVoZwH1eVHZOXv83/A9R0/0nn4MOlGsbnMASyxbINyZ3K
 fJvBCI7maxG93TCmTWSW6yyKL4MhbvZzBhzBaWgAx2Fkv1vDZsA97dHRGnbb2IYxPwjZRFQ66aS
 83z0VEoQISRKvW8EIQC5hSNoKMZd8odhidwH3D6VCSSysSWfbFWqqyiaS6u6wRTY8zJhyGF+Zmo
 Xwg1LZ1M6q512j2QzB6v3vr0FWa+U8g3k=
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f7720fd602mr99087725ad.8.1798184700765; 
 Thu, 24 Dec 2026 23:45:00 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca.
 [142.58.10.48]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f789e4669dsm57161745ad.32.2026.12.24.23.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 23:45:00 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Mahmoud Abumandour <ma.mandourr@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH] target/riscv/tcg: check PMP only for the bytes in the current
 page
Date: Thu, 24 Dec 2026 23:44:34 -0800
Message-ID: <20261225074434.2399369-1-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=ma.mandourr@gmail.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Restrict PMP checks to the current page. Accesses that cross the page
can require two translations to non-contiguous frames. A check for a
single contiguous access can cause a spurious access fault

Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
---
 target/riscv/tcg/cpu_helper.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 27e9f2e179..8a3212b02f 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1789,6 +1789,11 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     /* default TLB page size */
     hwaddr tlb_size = TARGET_PAGE_SIZE;
 
+    int page_offset = address & ~TARGET_PAGE_MASK;
+    int pmp_left = TARGET_PAGE_SIZE - page_offset;
+    /* check only within the current page if it crosses page boundary */
+    int pmp_size = size > pmp_left ? pmp_left : size;
+
     env->guest_phys_fault_addr = 0;
 
     qemu_log_mask(CPU_LOG_MMU, "%s ad %" VADDR_PRIx " rw %d mmu_idx %d\n",
@@ -1833,7 +1838,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
             if (ret == TRANSLATE_SUCCESS) {
                 ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                               size, access_type, mode);
+                                               pmp_size, access_type, mode);
                 tlb_size = pmp_get_tlb_size(env, pa);
 
                 qemu_log_mask(CPU_LOG_MMU,
@@ -1868,7 +1873,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                           size, access_type, mode);
+                                           pmp_size, access_type, mode);
             tlb_size = pmp_get_tlb_size(env, pa);
 
             qemu_log_mask(CPU_LOG_MMU,
-- 
2.50.1


