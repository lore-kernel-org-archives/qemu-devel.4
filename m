Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42469606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:38:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinJ1-00059G-1Y; Wed, 30 Dec 2026 01:37:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xinIy-00058L-RU
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:37:00 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xinIq-0004Ek-DH
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:36:55 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8AxS_B_pjRrAHYtAA--.56057S3;
 Wed, 30 Dec 2026 14:36:47 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJCxIeF_pjRraasAAA--.5358S3;
 Wed, 30 Dec 2026 14:36:47 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Song Gao <17746591750@163.com>
Cc: Xianglai Li <lixianglai@loongson.cn>, qemu-devel@nongnu.org,
 SignKirigami <prcups@krgm.moe>
Subject: [PATCH 5/5] target/loongarch: Apply mmu_idx_to_plv with
 get_physical_address()
Date: Wed, 30 Dec 2026 14:38:24 +0800
Message-ID: <20261230063824.3058159-6-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230063824.3058159-1-maobibo@loongson.cn>
References: <20261230063824.3058159-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJCxIeF_pjRraasAAA--.5358S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAF4fCryDZw4ktF1UAF1kJFc_yoWrXFyDpr
 yUZFySkr4kGrZ8Aw4kX3sFvF15urs3Ww1Ika9xCr9YyFyDXr1vk34fur12vF18Xa48uw1Y
 qa1UJF1jq3WYvFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUvIb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
 6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
 Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE
 14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
 0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02
 F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw
 1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7Cj
 xVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
 4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jo
 sjUUUUUU=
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

Apply API mmu_idx_to_plv() in function get_physical_address(),
where mmu_index is compared with MMU_DA_IDX. Now mmu_index is combined
of vm_level and plv.

With ptw mmu idx, its value comes from mk_mmu_idx(vm_level, MMU_DA_IDX),
and with secondary mmu idx, its value comes from
mk_mmu_idx(vm_level - 1, MMU_KERNEL_IDX);

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 target/loongarch/cpu_helper.c | 42 ++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/target/loongarch/cpu_helper.c b/target/loongarch/cpu_helper.c
index 8d1291f9bb..3f46c019e1 100644
--- a/target/loongarch/cpu_helper.c
+++ b/target/loongarch/cpu_helper.c
@@ -52,11 +52,14 @@ void get_dir_base_width(const CPULoongArchState *env, uint64_t *dir_base,
 TLBRet loongarch_check_pte(const CPULoongArchState *env, MMUContext *context,
                            MMUAccessType access_type, int mmu_idx)
 {
-    uint64_t plv = mmu_idx;
+    uint64_t plv;
     uint64_t tlb_entry, tlb_ppn;
     uint8_t tlb_ps, tlb_plv, tlb_nx, tlb_nr, tlb_rplv;
     bool tlb_v, tlb_d;
+    int vm_level;
 
+    vm_level = mmu_idx_vm_level(mmu_idx);
+    plv = mmu_idx_to_plv(mmu_idx);
     tlb_entry = context->pte;
     tlb_ps = context->ps;
     tlb_v = pte_present(env, tlb_entry);
@@ -105,7 +108,7 @@ TLBRet loongarch_check_pte(const CPULoongArchState *env, MMUContext *context,
     if (!tlb_nr) {
         context->prot |= PAGE_READ;
     }
-    context->mmu_index = tlb_plv;
+    context->mmu_index = mk_mmu_idx(vm_level, tlb_plv);
     if (tlb_d) {
         context->prot |= PAGE_WRITE;
     }
@@ -122,12 +125,15 @@ TLBRet loongarch_ptw(CPULoongArchState *env, MMUContext *context,
     uint64_t palen_mask = loongarch_palen_mask(env);
     uint64_t dir_base, dir_width;
     uint64_t base, pte, old;
-    int level, ptw_idx = MMU_DA_IDX;
+    int level, vm_level, ptw_idx;
     vaddr address;
     TLBRet ret;
-    CPUSysState *sys = env_sys(env);
+    CPUSysState *sys;
     MemOpIdx oi;
 
+    vm_level = mmu_idx_vm_level(mmu_idx);
+    ptw_idx = mk_mmu_idx(vm_level, MMU_DA_IDX);
+    sys = get_sys(env, vm_level);
     address = context->addr;
     if ((address >> 63) & 0x1) {
         base = sys->CSR_PGDH;
@@ -283,22 +289,32 @@ TLBRet get_physical_address(CPULoongArchState *env, MMUContext *context,
                             MMUAccessType access_type, int mmu_idx,
                             int is_debug)
 {
-    int user_mode = mmu_idx == MMU_USER_IDX;
-    int kernel_mode = mmu_idx == MMU_KERNEL_IDX;
-    uint32_t plv, base_c, base_v;
+    int user_mode, kernel_mode;
+    uint32_t plv, base_c, base_v, vm_level;
     int64_t addr_high;
     const CPUSysState *sys = env_sys(env);
     vaddr address;
 
     /* Check PG and DA */
     address = context->addr;
-    if (mmu_idx == MMU_DA_IDX) {
-        context->physical = address & loongarch_palen_mask(env);
-        context->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        context->mmu_index = MMU_DA_IDX;
-        return TLBRET_MATCH;
+    plv = mmu_idx_to_plv(mmu_idx);
+    vm_level = mmu_idx_vm_level(mmu_idx);
+    if (plv == MMU_DA_IDX) {
+        if (vm_level == VM_LEVEL0) {
+            context->physical = address & loongarch_palen_mask(env);
+            context->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+            context->mmu_index = mmu_idx;
+            return TLBRET_MATCH;
+        } else {
+            /* page table walk with vm_level - 1  */
+            vm_level -= 1;
+            mmu_idx = mk_mmu_idx(vm_level, MMU_KERNEL_IDX);
+        }
     }
 
+    user_mode = plv == MMU_USER_IDX;
+    kernel_mode = plv == MMU_KERNEL_IDX;
+    sys = get_sys(env, vm_level);
     plv = kernel_mode | (user_mode << R_CSR_DMW_PLV3_SHIFT);
     if (is_la64(env)) {
         base_v = address >> R_CSR_DMW_64_VSEG_SHIFT;
@@ -315,7 +331,7 @@ TLBRet get_physical_address(CPULoongArchState *env, MMUContext *context,
         if ((plv & sys->CSR_DMW[i]) && (base_c == base_v)) {
             context->physical = dmw_va2pa(env, address, sys->CSR_DMW[i]);
             context->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-            context->mmu_index = MMU_DA_IDX;
+            context->mmu_index = mk_mmu_idx(vm_level, MMU_DA_IDX);
             return TLBRET_MATCH;
         }
     }
-- 
2.54.0


