Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F62606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IrfY+lnj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVL-0004jD-S9; Sat, 02 Jan 2027 04:34:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVI-0004RY-If
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:24 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVG-00018J-R1
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:24 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b589050416so6949911c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882461; x=1799487261;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fodYYAflqPgy79+2m5s+0+wNLg8M3EVaBgyVcJxqTXE=;
 b=IrfY+lnjarzuIao7dXiLKOvOeCwyoP9VJJeXpvS/+Db1EjeAMDj3nHlKs6CxZyNTz8
 9WUByVrP1f/5MeB06fpmKBINX8QsKo/Qv8oZ7uTLRmgh+yZw7D4i+iGTkwcgmk8a1tHV
 UoRl0ftiyYSlwg7DkJOuHMtTVbZDhYO0mNzI694IrGWiY3q7xN//gb4bmLLC2cXucP+i
 8HOA9EGLTCVMLRzbxVpXpvP2at+nsFtGmZTmyHED6gWM/9IbXFtzVVDwhw6DKRg3+Be1
 6N0rygaE5msw1dJfDPInNXr8EkdZP3iL8hMTbXvFf+/7+NRDGrJyXWVV2Go4p+acYP+7
 j2AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882461; x=1799487261;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fodYYAflqPgy79+2m5s+0+wNLg8M3EVaBgyVcJxqTXE=;
 b=mAbcHTqHJzw5WsVQh0ZW0LNjwbuzlWuest0ZnEaJcN+KTF8IBMzB6Kg03d1CbIsccO
 5Opoob1DfD+poC3oi4aGcnhAZDAFnaTM/0asQH7jEjy+0iM98AvnfkiPzJ6tRNVO6+cr
 5o2gaI/Wg2g8P5rPYALvluuFq4/+PwPwLEMTY7j+yk4Hej5/r8NanhF7xBsF3WlreLeA
 tv0MlUs9wQ2AU6GNKL+NYbLXyg6tkk4kdzPk37pa7USIAN6By/VrDFnpVH/xxJ7xgUgL
 0K4Z5z+JXgoSGm4rk3pbevuxGBaUurWNHQMbDVePvifXjRktOkDeGjowLYaCaFie0nUH
 nAeg==
X-Gm-Message-State: AB4q+uH3gd0Ajgmc37zbu2u/7ukdVYfP8GuyW1F570mSaQr9I98eXQxn
 JZUDDHwqd3YT9Pu8pPBaHa/dw1853hw4REWaN1yUoLLnZQSH3XZLRlm3WjCtqIAseu0GjHOLZ0s
 qm+UetHI=
X-Gm-Gg: AZFdTZd2OEewxfxaMoj4ZR5MOhVvqjcjMBdh5lwK083fa8mZIbE6WV8pFj6RcBXcKU3
 Bn0s9yYM6f0qoP2uxMN23/2dOWffnQCrLL7nugnFHXwyypZ9K8BuL4EeK5VBHmVYF8SdNio9Onm
 CAxMga2Jp7oTiTu0NBie4M2XI5l7BJqyTKsIZf7oGOSWNo2LQQ0CfH2KLoB8JYv8J1MwLZHHBm0
 cplOjpQp3R7rD8CS+jPF69HdSvQrikjoeJAGqn+apXrdLRvP+Snny97tptlPGFappXSFvD4P8N5
 w+Yp5mvhMPN4KAzu5yU5gx059OtXz2lykrMDKLN/SqpKeus8Yw72pnTdK2clSJsG6yE5PLuLlcs
 Ve0H/bAG1VKziVUlTIzQ9lW4ZgMQ4cbOfu3sxz0IKagRc0cqF3kxwb7nRP/hDK8fG52+yZl2vfu
 +FeSvhVtnGv1qFRK4FYagdDWKMMnya48R5coKk1b6K60hFQU8Ow3og72mZZtRgV91LFEKq8uqXR
 wVvHiRlmTLFqfxC4mmMn98GOPhmoQWrL50rB9M+pm3thvyCOBebuz2xMfWrF9wXhBlnzfsYII3u
 BqjqSHqvDB+E+sRk+N5e4S78w+vm7s9uEaOc7Q1we93APueCvTd/aSIoEXJFlySjtBOk22jKYA6
 0
X-Received: by 2002:a05:7022:b190:10b0:1c4:a969:1539 with SMTP id
 a92af1059eb24-1c9b78e407fmr31725538c88.22.1798882461260; 
 Sat, 02 Jan 2027 01:34:21 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:20 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 35/88] accel/tcg: Introduce phys_addr_from_full
Date: Sat,  2 Jan 2027 20:32:06 +1100
Message-ID: <20270102093259.2313570-36-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Introduce a function to compute the physical address for a given
address using a CPUTLBEntryFull.

At the moment, each such tlb entry is aligned to TARGET_PAGE_BITS,
so the complete address can be had by adding the page offset from addr.

However, we will shortly represent more than TARGET_PAGE_BITS
within a single CPUTLBEntryFull, and then masking won't work.
But before and after the change, phys_addr corresponds exactly
to itree.start.  So all we need is the displacement from there.

Update uses of phys_addr in cputlb.c itself.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h | 5 +++++
 accel/tcg/cputlb.c        | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index c3c5084b83..c94d8dc48b 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -145,4 +145,9 @@ struct CPUTLBEntryFull {
     IntervalTreeNode ftree;
 };
 
+static inline hwaddr phys_addr_from_full(const CPUTLBEntryFull *f, vaddr addr)
+{
+    return f->phys_addr + (addr - f->itree.start);
+}
+
 #endif /* EXEC_TLB_COMMON_H */
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index af2e88b54a..eb879361f8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1165,7 +1165,7 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
 {
     if (!cpu->ignore_memory_transaction_failures
         && cpu->cc->tcg_ops->do_transaction_failed) {
-        hwaddr physaddr = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
+        hwaddr physaddr = phys_addr_from_full(full, addr);
 
         cpu->cc->tcg_ops->do_transaction_failed(cpu, physaddr, addr, size,
                                                 access_type, mmu_idx,
@@ -1409,7 +1409,7 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
     }
 
     full = tlbe->full;
-    data->phys_addr = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
+    data->phys_addr = phys_addr_from_full(full, addr);
 
     /* We must have an iotlb entry for MMIO */
     if (tlbe->slow_flags[access_type] & TLB_MMIO) {
-- 
2.53.0


