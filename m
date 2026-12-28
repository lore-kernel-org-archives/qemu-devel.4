Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A3B606A68D
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:09:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6it-0007R0-K3; Mon, 28 Dec 2026 04:08:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi6ir-0007Qf-IG
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:08:53 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi6ip-0001WB-0e
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:08:53 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8DxC9IfJzJrfecsAA--.14430S3;
 Mon, 28 Dec 2026 17:08:47 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJBxJs0eJzJrCT5DAA--.27159S3;
 Mon, 28 Dec 2026 17:08:46 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Song Gao <17746591750@163.com>
Cc: Xianglai Li <lixianglai@loongson.cn>, Yemu Lu <luyemu@loongson.cn>,
 qemu-devel@nongnu.org
Subject: [PATCH v2 1/6] target/loongarch: Use local variable for exception
 index
Date: Mon, 28 Dec 2026 17:10:23 +0800
Message-ID: <20261228091028.2732953-2-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228091028.2732953-1-maobibo@loongson.cn>
References: <20261228091028.2732953-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJBxJs0eJzJrCT5DAA--.27159S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAry3uFyrtF1kXFWxWryrKrX_yoW5GFyxpF
 17u342gFZ7tF17ZryqqayrK3W5Ga17C3ykGw1Ig34Fk3sYqr1vkw4v939Iqr15ZFWkZa48
 Zay5ZryUJa1UurgCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
 67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28Icx
 kI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
 xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42
 IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY
 6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aV
 CY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU1A9N7UUUUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add local variable excp for exception index.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 target/loongarch/tcg/tlb_helper.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/target/loongarch/tcg/tlb_helper.c b/target/loongarch/tcg/tlb_helper.c
index de9c22f32c..0c061ff948 100644
--- a/target/loongarch/tcg/tlb_helper.c
+++ b/target/loongarch/tcg/tlb_helper.c
@@ -47,51 +47,51 @@ bool check_ps(const CPULoongArchState *env, uint8_t tlb_ps)
 static void raise_mmu_exception(CPULoongArchState *env, vaddr address,
                                 MMUAccessType access_type, TLBRet tlb_error)
 {
+    int32_t excp = 0;
     CPUState *cs = env_cpu(env);
     CPUSysState *sys = env_sys(env);
 
     switch (tlb_error) {
     default:
     case TLBRET_BADADDR:
-        cs->exception_index = access_type == MMU_INST_FETCH
-                              ? EXCCODE_ADEF : EXCCODE_ADEM;
+        excp = (access_type == MMU_INST_FETCH) ? EXCCODE_ADEF : EXCCODE_ADEM;
         break;
     case TLBRET_NOMATCH:
         /* No TLB match for a mapped address */
         if (access_type == MMU_DATA_LOAD) {
-            cs->exception_index = EXCCODE_PIL;
+            excp = EXCCODE_PIL;
         } else if (access_type == MMU_DATA_STORE) {
-            cs->exception_index = EXCCODE_PIS;
+            excp = EXCCODE_PIS;
         } else if (access_type == MMU_INST_FETCH) {
-            cs->exception_index = EXCCODE_PIF;
+            excp = EXCCODE_PIF;
         }
         sys->CSR_TLBRERA = FIELD_DP64(sys->CSR_TLBRERA, CSR_TLBRERA, ISTLBR, 1);
         break;
     case TLBRET_INVALID:
         /* TLB match with no valid bit */
         if (access_type == MMU_DATA_LOAD) {
-            cs->exception_index = EXCCODE_PIL;
+            excp = EXCCODE_PIL;
         } else if (access_type == MMU_DATA_STORE) {
-            cs->exception_index = EXCCODE_PIS;
+            excp = EXCCODE_PIS;
         } else if (access_type == MMU_INST_FETCH) {
-            cs->exception_index = EXCCODE_PIF;
+            excp = EXCCODE_PIF;
         }
         break;
     case TLBRET_DIRTY:
         /* TLB match but 'D' bit is cleared */
-        cs->exception_index = EXCCODE_PME;
+        excp = EXCCODE_PME;
         break;
     case TLBRET_XI:
         /* Execute-Inhibit Exception */
-        cs->exception_index = EXCCODE_PNX;
+        excp = EXCCODE_PNX;
         break;
     case TLBRET_RI:
         /* Read-Inhibit Exception */
-        cs->exception_index = EXCCODE_PNR;
+        excp = EXCCODE_PNR;
         break;
     case TLBRET_PE:
         /* Privileged Exception */
-        cs->exception_index = EXCCODE_PPI;
+        excp = EXCCODE_PPI;
         break;
     }
 
@@ -107,7 +107,9 @@ static void raise_mmu_exception(CPULoongArchState *env, vaddr address,
     } else {
         sys->CSR_BADV = address;
         sys->CSR_TLBEHI = address & (TARGET_PAGE_MASK << 1);
-   }
+    }
+
+    cs->exception_index = excp;
 }
 
 static void invalidate_tlb_entry(CPULoongArchState *env, int index)
-- 
2.54.0


