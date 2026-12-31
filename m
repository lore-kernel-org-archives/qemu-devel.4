Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF790606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=ht2IOTHa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj8Fv-0003bM-2U; Wed, 30 Dec 2026 23:59:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj8Fu-0003b0-16
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 23:59:14 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj8Fr-0003gq-W9
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 23:59:13 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso3572147f8f.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 20:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798693150; x=1799297950; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6eoMRBwKGlJGubiFsfqPt0I+rQ++NPxpWJGCZsIMfr8=;
 b=ht2IOTHaH8GTcXUpbclQND8uWxnjoDEMqzbQHgvG1LWWORDQd50FX21Filx8Lmw4GK
 1s3+caB96ggDPdXfwqawGQXdQC39mNIJ99n0rFDuqWPn5XzoW4y+4HZlRwriK8Qc7kET
 E30jYHD2XTioYUanRCHm1p6QNyFrkXO6CO/Kpf0SUe29mmF1tQuCQ27Tu3J7xBK9kTZB
 X/LM2gm6uk1qBxMVrftrmH35QATK5kvvSCJsqppDd18uIQ74Xj1fCECPszFW6HEByfC4
 X8NtjWDCYr3UdAOwbrLof1Cl9SE55baXtgKDPeeL68oAc3IsmkmfYoUbAJIvWKZkL26x
 78+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693150; x=1799297950;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6eoMRBwKGlJGubiFsfqPt0I+rQ++NPxpWJGCZsIMfr8=;
 b=1o2u0+ycqJHcx/wbwnvv1gNKnn4NCGoKH35ul0srbkt3Vp7KrWyi+tljNZPX/eF2pp
 ofv8tcEs2/abSMkOrSDRz78NY0drh/qJvnLxfA6Z3cw2nPJzullQKtS+xc1aitDSwbTf
 dMmCKMJLJH3pmQie32aoy4tvyaK2yGwcMYqfUOpjI/khS0siinCuaLUz2zpfIeNf5VN2
 fl6x4LT46b/YcsCFYtOaGKVt/tPd5v7KTlAGfy38gjjGbygduZj1rAWojXJVtmE8ibom
 m9GqGW/+GbwPAY5tBuhWVVOx2WjV56nTY1pnXbsQXCMoDDQmobokcvGm4gBcIjaXL1eA
 0lwg==
X-Gm-Message-State: AB4q+uFu+hB7B23EeHeWNWSl+/k0VV0+oqb62RXKm+2tKG8/Y3mIP8MK
 6SxyfjWXwVSw0hfRock3YMDwDlcinCALuVH5/AkIoVrbwuTnIMIsWPrKM8P0/DVXwJNhUYl74rl
 SaeUB
X-Gm-Gg: AZFdTZdLozIi0vcz0h+3DXHuFdQDF4qFR0YSoitdm2aR40LsghxsTykNJ0XUT95W251
 iDTjQV+MGuKU/j2laLogAWDjnfYR8L33X3iKfNubMhq/dfyLShtSh8XYu2yz6T5mXzTsu97alqw
 FWSyRL9SPAPuq+Tvs9GMnibBNMDrpZuFOKi1s3BlkVYJ26Omv2lY3KPtEqaRP9QGMN9MjYiJ4O+
 KJphGvkVfGQrW1lCq3glvFOs+OkiOdx0xUOO1C7ZeBu+KsCdGpW+C5nSSyyr+ez/5dfI1S7Z6eB
 jVbCYfTqcenVgZ1B7p61NiDoFIwC/VLdtatp9LJ8K4c+xVyHerrU4151klolxF6ba4gUEudM0Ip
 veWOeqbJSflwM1idXBwjGkq+TB3ByvdFAXXYrdf8+WsF9lk5ELmzlazfFbPUZCUmXajhmeFzcdC
 W4gKdQPFRWycTgi8GbhWy4F0GxS3/0GHoBIpP1ueH5sUU7juuCj1pJE1b1uocqpLOG7HTECM4le
 sJ4N+dArA8GJXBqQq3SxKLV4CqSj5sr9ZwMYPC8beWxwzOVi9Ge5glVswHEDqpW3QB/laEYIATY
 j1BNgMs7I0E7r/YhJ37bje6A7UAQMLwVYepdSTDvsE3tnkLNKBx3eaq319NQ
X-Received: by 2002:a05:6000:41de:b0:4ed:ae18:d4c7 with SMTP id
 ffacd0b85a97d-4effb797885mr47089717f8f.7.1798693149831; 
 Wed, 30 Dec 2026 20:59:09 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm67137437f8f.6.2026.12.30.20.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:59:08 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: truncate HLVX addresses to 32 bits on RV32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Thu, 31 Dec 2026 09:59:04 +0500
Message-ID: <179869314491.1383060.8296097646308768147@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x432.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With an rv32 CPU in qemu-system-riscv64, HLVX.HU and HLVX.WU to an
address at or above 0x80000000 raise an instruction access fault. The
address comes from get_gpr(EXT_NONE), which is sign-extended to 64
bits, and the HLVX helpers pass it to cpu_ld*_code_mmu() as is. RV32
has a 32-bit address space, and qemu-system-riscv32 and Spike both
load from the 32-bit address.

HLV and HSV go through adjust_addr_virt(), which truncates the address
on RV32 with the "truncate vector load/store addresses to 32 bits on
RV32" patch. HLVX does not, so truncate it in the HLVX helpers.

Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
Based-on: <179846573020.928530.9905706098178909343@10xengineers.ai>
("[PATCH v2] target/riscv: truncate vector load/store addresses to 32 bits on RV32")

With both patches, HLV, HLVX and HSV to a RAM address (0x8xxxxxxx)
from M-mode with an rv32,h=true CPU on qemu-system-riscv64 give the
same results as Spike.
Without them, hlv.w/hlv.bu raise a load access fault, hlvx.wu an
instruction access fault and hsv.w a store access fault.

 target/riscv/tcg/op_helper.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index e9c0207e..3609c1d5 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -813,6 +813,18 @@ void HELPER(hyp_hsv_d)(CPURISCVState *env, target_ulong addr, target_ulong val)
     cpu_stq_mmu(env, adjust_addr_virt(env, addr), val, oi, ra);
 }
 
+/*
+ * HLVX does not go through adjust_addr_virt(), but the address is
+ * still 32 bits on rv32.
+ */
+static target_ulong hlvx_addr(CPURISCVState *env, target_ulong addr)
+{
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        return (uint32_t)addr;
+    }
+    return addr;
+}
+
 /*
  * TODO: These implementations are not quite correct.  They perform the
  * access using execute permission just fine, but the final PMP check
@@ -826,7 +838,7 @@ target_ulong HELPER(hyp_hlvx_hu)(CPURISCVState *env, target_ulong addr)
     int mmu_idx = check_access_hlsv(env, true, ra);
     MemOpIdx oi = make_memop_idx(mo_endian_env(env) | MO_UW, mmu_idx);
 
-    return cpu_ldw_code_mmu(env, addr, oi, GETPC());
+    return cpu_ldw_code_mmu(env, hlvx_addr(env, addr), oi, GETPC());
 }
 
 target_ulong HELPER(hyp_hlvx_wu)(CPURISCVState *env, target_ulong addr)
@@ -835,7 +847,7 @@ target_ulong HELPER(hyp_hlvx_wu)(CPURISCVState *env, target_ulong addr)
     int mmu_idx = check_access_hlsv(env, true, ra);
     MemOpIdx oi = make_memop_idx(mo_endian_env(env) | MO_UL, mmu_idx);
 
-    return cpu_ldl_code_mmu(env, addr, oi, ra);
+    return cpu_ldl_code_mmu(env, hlvx_addr(env, addr), oi, ra);
 }
 
 void HELPER(ssamoswap_disabled)(CPURISCVState *env)
-- 
2.43.7


