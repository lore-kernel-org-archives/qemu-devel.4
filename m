Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1583606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 06:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gk0Vinb4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiR1J-0003SN-DG; Tue, 29 Dec 2026 01:49:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xiR1I-0003S6-Ax
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 01:49:16 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xiR1G-0006Ze-Nd
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 01:49:16 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce1b586179dso3280035a12.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 22:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798526953; x=1799131753; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jU6PsWPmbtTL++5m/LKVnZpcGT7iVO3XGwBjgLEf4Ls=;
 b=gk0Vinb4vvboX4gOdJ69NsbmL5zFA4uOQc24bBZuLWhevUyLapbLP8meJbyHZuib/0
 3zMSE91W3f3LwUoaHSeFrSCQDev0RL917N9y6CXSp68UigEdHAGyUR7gCTboqMc3v11J
 AjNARGIzTT4nlTJ7kwwGEl8tq7AE6ki/CxMxOjqUvJW2rZJrJgdO/J0MfapEXgm53V9e
 OwKlPgNIXfy6DqRc0KKszbdd+fO36zJYHSZ4uriDhZ8w8haVyOGSZTeaDiPxIhEE3Yxb
 DvaAzlJ6tkMuZ5Q5/oCVjVA+VxF+KxzHBpv4wLp+Y2HiRA2OhKOJY1pWs0FDh8x+JsxB
 tGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798526953; x=1799131753;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jU6PsWPmbtTL++5m/LKVnZpcGT7iVO3XGwBjgLEf4Ls=;
 b=1Wx5HaNyfyfroKBCId65zK8EfElvNrHujkhorqza9s8I/Whhe52TLZMo47oMbrCzec
 nasroj2IMLB3koOb7L5lEg9OgPCkrWxXKxMaZRs64CTEHfZQaEePmiEsjQ/BYC5RXf4j
 6RtMYufhxex7Ebwe2fKbpmy5XyPZ7ZrdG8qTKRRgkKQtnxrtugZOISaYISgI0HJzLQGM
 NI4vYZrh2glNvofiRoMTY8Bpbr2VRv2MiQzmC2cStCGB6da5jNfTk2zcVimQObxy11tL
 8mz2ORinN8Hgsw1sIuqsLdIWdVGU+MC6ZFdpfjMZy8o4Y1VT+m9jq7qY5ghhY9zoLwL6
 nYuQ==
X-Gm-Message-State: AB4q+uF3j9YtZfvlkSmmO6MHQxx2TXzOmfdTmd6SAQc8aLbcPNLsFKS8
 tzkUS3xBi/syZxVM7dkfIBoQe7oFtr/DXUWw+bK7yORv4qBbvuQL4QcVij8UVZ1b
X-Gm-Gg: AZFdTZcsQNxxya/uYYntC1/DCEWGkUvme+ZaZFNBhXhQTljLXP0OY9Xhd9IGcDC1XWw
 hMs+m2uQeLwDS6WMJZOtoHbZBRLXDs4MN/XTiDybQnvSJEP1XSfKQn6dXaOfgM9QO0ycTKIH81p
 Ug/5r2b1R4MuGSwwVbaXbbD1bjHZFF7sgiufUDHHicRmYLWWCwdNbJQlbBu0FL30GrSVfM3vhed
 7C6sv0kRtmJH1qX+jTOBmPvwhfx5rE4e9dFsxqNQE3d2ZfYmMYDAYVaXEPbJzC5jPw2psxqHdEQ
 Umcpc7W9THmBhxR5t7qhgq2D9esZfWrJq6oJs3iWyfHfgwbMT3mSOKHIz8vJP0riCd96oT9BhWW
 H9ACh7TEXFZA6gpyG4PdPDhCPyvdRJ0B83K57h1aRYd/ZWNDSFH3ylTVEyCluKPAtK63ejgbeWU
 /t6NbwWtM1n/+te45i4+yY+8B+qOEg0hFrZBx9kbdvXknPMY2KD3QfRvSjXSPWjEYAVBgf89nRV
 9anzfnXuAnqLDi5KB09yMeDlGWBboeom0nClZy2gUniFf5JvvuuwyALmiuxgfUpiFdt4emkKs5D
 myqOvmoH//KobOAUDKYl91DeMl9iT+FS5KkMHYxuAyW2sGQbf2Rr6E3dnoRJ8oHivxpF/1rKwRS
 5AGf5ghg9Qo8BADhEoacszqC9/WOyZ/u5maLenO0P78rO9LbhHxnClf855y4iRKZwjBkWmlqv22
 5wY6+ZsLPo5g+SuS8xoYnmShlsAodb9p9YpFYhbgQKwIkAscF0syKSXg==
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id
 98e67ed59e1d1-3bc0a2cc9ecmr7352194a91.33.1798526952547; 
 Mon, 28 Dec 2026 22:49:12 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca.
 [142.58.10.48]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbd5be0efcsm35542689a91.11.2026.12.28.22.49.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:49:12 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Mahmoud Abumandour <ma.mandourr@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH v2] target/riscv/tcg: check PMP only for the bytes in the
 current page
Date: Mon, 28 Dec 2026 22:48:34 -0800
Message-ID: <20261229064907.686400-1-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=ma.mandourr@gmail.com; helo=mail-pg1-x530.google.com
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

Restrict PMP checks to the current page. Accesses that cross the page
can require two translations to non-contiguous frames. A check for a
single contiguous access can cause a spurious access fault

Fixes: db21e6f72721 ("RISC-V: Fix a PMP check with the correct access size")
Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 27e9f2e179..c966e4a9e2 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1788,6 +1788,10 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     privilege_mode_t mode = mmuidx_priv(mmu_idx);
     /* default TLB page size */
     hwaddr tlb_size = TARGET_PAGE_SIZE;
+    int page_offset = address & ~TARGET_PAGE_MASK;
+    int pmp_left = TARGET_PAGE_SIZE - page_offset;
+    /* check only within the current page if it crosses page boundary */
+    int pmp_size = size > pmp_left ? pmp_left : size;
 
     env->guest_phys_fault_addr = 0;
 
@@ -1833,7 +1837,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
             if (ret == TRANSLATE_SUCCESS) {
                 ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                               size, access_type, mode);
+                                               pmp_size, access_type, mode);
                 tlb_size = pmp_get_tlb_size(env, pa);
 
                 qemu_log_mask(CPU_LOG_MMU,
@@ -1868,7 +1872,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                           size, access_type, mode);
+                                           pmp_size, access_type, mode);
             tlb_size = pmp_get_tlb_size(env, pa);
 
             qemu_log_mask(CPU_LOG_MMU,
-- 
2.50.1


