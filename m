Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B29E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:48:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWci-0007fC-9u; Tue, 29 Dec 2026 07:48:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xiWcf-0007ee-Fz
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:48:13 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xiWcb-0006tN-RQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:48:13 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8DxjdAGrDNrqCUtAA--.27653S3;
 Tue, 29 Dec 2026 20:48:06 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxbuACrDNr1kMAAA--.1642S3;
 Tue, 29 Dec 2026 20:48:03 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Song Gao <17746591750@163.com>
Cc: Xianglai Li <lixianglai@loongson.cn>,
	qemu-devel@nongnu.org
Subject: [PATCH 1/2] target/loongarch: Add MSG interrupt mask support
Date: Tue, 29 Dec 2026 20:49:44 +0800
Message-ID: <20261229124945.2999009-2-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229124945.2999009-1-maobibo@loongson.cn>
References: <20261229124945.2999009-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxbuACrDNr1kMAAA--.1642S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7uFy8AFy5CF1DuFy3Ar4DKFX_yoW5JFW7pr
 W7CryUKr48GrZFyas7Xay5tFnxXrnrKw42van7AryxCay5JrWFqr1rtasFgF4UGa40gFW0
 v3sYyw1UZa17XabCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv
 67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
 Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
 6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
 vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
 42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
 kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2nYFDUUUU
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

The MSG interrupt status is bit 14 of CSR_ESTAT. Unlike other CPU
interrupts, the MSG interrupt mask is not bit 14 of CSR_ECFG; instead,
there is a separate MSG interrupt enable register, CSR_MSGIE.

CSR_MSGIE is a priority filter register: an MSG interrupt whose number
is no smaller than the value in CSR_MSGIE can be triggered. If
CSR_MSGIE is 0, all MSG interrupts can be triggered; if it is 255, only
MSG interrupt 255 can be triggered.

Add MSG interrupt mask support.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 target/loongarch/cpu-csr.h        | 2 ++
 target/loongarch/csr.c            | 1 +
 target/loongarch/tcg/csr_helper.c | 7 ++++---
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/target/loongarch/cpu-csr.h b/target/loongarch/cpu-csr.h
index 73fedef81f..334cf5583a 100644
--- a/target/loongarch/cpu-csr.h
+++ b/target/loongarch/cpu-csr.h
@@ -251,7 +251,9 @@ FIELD(CSR_MSGIR, INTNUM, 0, 8)
 FIELD(CSR_MSGIR, ACTIVE, 31, 1)
 CSR_WRMASK(MSGIR, 0, 1)
 
+#define LOONGARCH_CSR_MSGIE          0xa5
 FIELD(CSR_MSGIE, PT, 0, 8)
+CSR_WRMASK(MSGIE, 0, 8)
 
 /* Direct map windows CSRs*/
 #define LOONGARCH_CSR_DMW(N)         (0x180 + N)
diff --git a/target/loongarch/csr.c b/target/loongarch/csr.c
index 78db13a268..5f5794380e 100644
--- a/target/loongarch/csr.c
+++ b/target/loongarch/csr.c
@@ -127,6 +127,7 @@ static CSRInfo csr_info[] = {
     CSR_OFF_ARRAY_FLAGS(MSGIS, 2, CSRFL_READONLY | CSRFL_WIDTH64),
     CSR_OFF_ARRAY_FLAGS(MSGIS, 3, CSRFL_READONLY | CSRFL_WIDTH64),
     CSR_OFF_FLAGS(MSGIR, CSRFL_READONLY),
+    CSR_OFF(MSGIE),
 };
 
 CSRInfo *get_csr(unsigned int csr_num)
diff --git a/target/loongarch/tcg/csr_helper.c b/target/loongarch/tcg/csr_helper.c
index af5a464178..a20c3ec70f 100644
--- a/target/loongarch/tcg/csr_helper.c
+++ b/target/loongarch/tcg/csr_helper.c
@@ -68,13 +68,14 @@ target_ulong HELPER(csrrd_tval)(CPULoongArchState *env)
 
 target_ulong HELPER(csrrd_msgir)(CPULoongArchState *env)
 {
-    int irq, new;
+    int irq, new, start;
     CPUSysState *sys = env_sys(env);
 
-    irq = find_first_bit((unsigned long *)sys->CSR_MSGIS, 256);
+    start = sys->CSR_MSGIE;
+    irq = find_next_bit((unsigned long *)sys->CSR_MSGIS, 256, start);
     if (irq < 256) {
         clear_bit(irq, (unsigned long *)sys->CSR_MSGIS);
-        new = find_first_bit((unsigned long *)sys->CSR_MSGIS, 256);
+        new = find_next_bit((unsigned long *)sys->CSR_MSGIS, 256, start);
         if (new < 256) {
             return irq;
         }
-- 
2.54.0


