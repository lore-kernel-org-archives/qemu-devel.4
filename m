Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B644606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=f3fuAQ/U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhwi-0002aX-Lg; Fri, 01 Jan 2027 14:05:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvv-0001fr-91
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:59 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvr-00057e-Dt
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:57 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0xCM3003870
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=dI0Bp4oGRhJqP7Oo8
 xq54cxjh1pNjSQy0YTVWf99tRQ=; b=f3fuAQ/UW6o58TZZQ5C0+sx5HuIZG8NnD
 L42GLeSx1KE35qemenMtRsvf2wGp8Uq9Kfak0vb27cUAmEHl47cMKdOvb2ePdMYY
 BZs6tfKT0GnV1+bjIxnleyjTLaZfSUQNVq67VOyHw1qSfPzedPbKlIS58q9+K3QV
 akOW6ViimWxDtF+VLtWDJdnopavzXw8kNXnBLM+fIxrq6WsU95pw5XevliWZgKEk
 3AE9xzti5eg2X85+DA3MpDMiAE8aw9aJHES2bgybCb5zRvhH6/G2mAcXa39Xwral
 0GE0k0pjy4TKlt8lGgpSQEqSVj+R3wKYrK1NnkDNimFjoAVdKG4kA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rdwjd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InQBj649472
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:04:53 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabma5t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:04:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4pDX9044886
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:51 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 675585803F;
 Fri,  1 Jan 2027 19:04:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 132DC58064;
 Fri,  1 Jan 2027 19:04:46 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:45 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PULL 16/18] target/ppc: Add Power12 DD1.0 model
Date: Sat,  2 Jan 2027 00:33:38 +0530
Message-ID: <20270101190322.26493-36-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX3xBZAhJjLuzU
 gcbdHjq5PYCh7GE4vO5ymTkNzMNTcb93uoGaWrFE9b8drsvIu0qlQxmkjvAjfnYk6ii1OiNPLGm
 tSUu3PRaFt/Rl4ejl+6okxKat7/EY7oJMGNuCP/KDts91gXJNS9mgTHw8+qi162LeAhWwxww6ja
 9aS9PcCBE2M3B+mMc18sRNYKenqu+WDAczpF1STGfiRZwde+ySnXDueSb7humftRbNvrub9rarq
 FZpZXJcDuPsn3mC2bw0PKOJj1ipIEkdybWR5F41gVNY9s6/ln7uD20PxuptsJTjGTxIph39K32C
 p+7eG3W8p2HevbPRRgrxs0LT68CMcoUkqIHq/gfDyZHLN47NsTjpoGyvkGbTfJRVF1qf/ZdLNLG
 jijwf+KppAofEH4NKlWN1Xebs2dLKCxlqVjkgA7cUzDu1HHa/4YuWZ/zPnF6EI2k33OuKds8s1o
 W8xIRJmD8BCJ1yE+kzA==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37f8d6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=VIFAlnuRgtGfA4XINl4A:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 25FT-Q_7SjT_97Es5KEl3y2qJ0RQkK4e
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX1bPIab7r7jyg
 TKS2Lm5up66lE8UKWMWJQtE9qTIFyS7KfW9Mkew99O8xK7ygruOh2DHLRYjnVZ/slADs4LrHgnK
 S1X1Db6n1XXXVbGhpDBaTn5ig1xhz/Q=
X-Proofpoint-ORIG-GUID: 25FT-Q_7SjT_97Es5KEl3y2qJ0RQkK4e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

From: Frederic Barrat <fbarrat@linux.ibm.com>

Same inits as Power10 model for now, except for the PVR and ISA 3.2 defines.

Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Reviewed-by: Utkarsh Verma <uverma@linux.ibm.com>
Message-ID: <20270101130144.32963-4-amachhiw@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 target/ppc/cpu-models.h |  2 ++
 target/ppc/cpu.h        |  4 ++-
 target/ppc/cpu_init.h   | 10 +++++++
 target/ppc/cpu-models.c |  3 +++
 target/ppc/cpu_init.c   | 60 +++++++++++++++++++++++++++++++++++++++++
 5 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
index fcd34649db..0a0a04018b 100644
--- a/target/ppc/cpu-models.h
+++ b/target/ppc/cpu-models.h
@@ -352,6 +352,8 @@ enum {
     CPU_POWERPC_POWER10_DD20       = 0x00801200,
     CPU_POWERPC_POWER11_BASE       = 0x00820000,
     CPU_POWERPC_POWER11_DD20       = 0x00821200,
+    CPU_POWERPC_POWER12_BASE       = 0x00830000,
+    CPU_POWERPC_POWER12_DD1        = 0x00831100,
     CPU_POWERPC_970_v22            = 0x00390202,
     CPU_POWERPC_970FX_v10          = 0x00391100,
     CPU_POWERPC_970FX_v20          = 0x003C0200,
diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
index 37b2698e45..a647315e06 100644
--- a/target/ppc/cpu.h
+++ b/target/ppc/cpu.h
@@ -2597,6 +2597,8 @@ enum {
     PPC2_PPE42X        = 0x0000000000100000ULL,
     /* PPE42XM instructions                                                  */
     PPC2_PPE42XM       = 0x0000000000200000ULL,
+    /* POWER ISA 3.2                                                         */
+    PPC2_ISA320        = 0x0000000000400000ULL,
 
 #define PPC_TCG_INSNS2 (PPC2_BOOKE206 | PPC2_VSX | PPC2_PRCNTL | PPC2_DBRX | \
                         PPC2_ISA205 | PPC2_ISA207 | PPC2_PERM_ISA206 | \
@@ -2605,7 +2607,7 @@ enum {
                         PPC2_FP_CVT_S64 | PPC2_TM | PPC2_PM_ISA206 | \
                         PPC2_ISA300 | PPC2_ISA310 | PPC2_MEM_LWSYNC | \
                         PPC2_BCDA_ISA206 | PPC2_PPE42 | PPC2_PPE42X | \
-                        PPC2_PPE42XM)
+                        PPC2_PPE42XM | PPC2_ISA320)
 };
 
 /*****************************************************************************/
diff --git a/target/ppc/cpu_init.h b/target/ppc/cpu_init.h
index 4ba559d8af..4bc4832c58 100644
--- a/target/ppc/cpu_init.h
+++ b/target/ppc/cpu_init.h
@@ -13,6 +13,7 @@
 
 #define PPC_INSNS_FLAGS_POWER10 PPC_INSNS_FLAGS_POWER9
 #define PPC_INSNS_FLAGS_POWER11 PPC_INSNS_FLAGS_POWER10
+#define PPC_INSNS_FLAGS_POWER12 PPC_INSNS_FLAGS_POWER11
 
 #define PPC_INSNS_FLAGS2_POWER_COMMON                                \
     (PPC2_VSX | PPC2_ISA207 | PPC2_DFP | PPC2_DBRX |                 \
@@ -26,6 +27,8 @@
 #define PPC_INSNS_FLAGS2_POWER10                                     \
     (PPC_INSNS_FLAGS2_POWER_COMMON | PPC2_ISA310)
 #define PPC_INSNS_FLAGS2_POWER11 PPC_INSNS_FLAGS2_POWER10
+#define PPC_INSNS_FLAGS2_POWER12                                     \
+    (PPC_INSNS_FLAGS2_POWER11 | PPC2_ISA320)
 
 #define PPC_MSR_MASK_POWER_COMMON           \
     ((1ull << MSR_SF) |                     \
@@ -51,18 +54,23 @@
 #define PPC_MSR_MASK_POWER10        \
     PPC_MSR_MASK_POWER_COMMON
 #define PPC_MSR_MASK_POWER11 PPC_MSR_MASK_POWER10
+#define PPC_MSR_MASK_POWER12 PPC_MSR_MASK_POWER11
 
 #define PPC_PCR_MASK_POWER9         \
     (PCR_COMPAT_2_05 | PCR_COMPAT_2_06 | PCR_COMPAT_2_07)
 #define PPC_PCR_MASK_POWER10        \
     (PPC_PCR_MASK_POWER9 | PCR_COMPAT_3_00)
 #define PPC_PCR_MASK_POWER11 PPC_PCR_MASK_POWER10
+#define PPC_PCR_MASK_POWER12        \
+    (PPC_PCR_MASK_POWER11 | PCR_COMPAT_3_10)
 
 #define PPC_PCR_SUPPORTED_POWER9    \
     (PCR_COMPAT_3_00 | PCR_COMPAT_2_07 | PCR_COMPAT_2_06 | PCR_COMPAT_2_05)
 #define PPC_PCR_SUPPORTED_POWER10   \
     (PPC_PCR_SUPPORTED_POWER9 | PCR_COMPAT_3_10)
 #define PPC_PCR_SUPPORTED_POWER11 PPC_PCR_SUPPORTED_POWER10
+#define PPC_PCR_SUPPORTED_POWER12   \
+    (PPC_PCR_SUPPORTED_POWER11 | PCR_COMPAT_3_20)
 
 #define PPC_LPCR_MASK_POWER9                                                 \
     (LPCR_VPM1 | LPCR_ISL | LPCR_KBV | LPCR_DPFD |                           \
@@ -75,6 +83,7 @@
 #define PPC_LPCR_MASK_POWER10   \
     (PPC_LPCR_MASK_POWER9 | LPCR_HAIL)
 #define PPC_LPCR_MASK_POWER11 PPC_LPCR_MASK_POWER10
+#define PPC_LPCR_MASK_POWER12 PPC_LPCR_MASK_POWER11
 
 #define POWERPC_FLAGS_POWER_COMMON                                       \
     (POWERPC_FLAG_VRE | POWERPC_FLAG_SE | POWERPC_FLAG_BE |              \
@@ -86,5 +95,6 @@
 #define POWERPC_FLAGS_POWER10 \
     (POWERPC_FLAGS_POWER_COMMON | POWERPC_FLAG_BHRB)
 #define POWERPC_FLAGS_POWER11 POWERPC_FLAGS_POWER10
+#define POWERPC_FLAGS_POWER12 POWERPC_FLAGS_POWER11
 
 #endif /* TARGET_PPC_CPU_INIT_H */
diff --git a/target/ppc/cpu-models.c b/target/ppc/cpu-models.c
index aa13654e83..33c388e08e 100644
--- a/target/ppc/cpu-models.c
+++ b/target/ppc/cpu-models.c
@@ -744,6 +744,8 @@
                 "POWER10 v2.0")
     POWERPC_DEF("power11_v2.0",  CPU_POWERPC_POWER11_DD20,           POWER11,
                 "POWER11_v2.0")
+    POWERPC_DEF("power12_v1.0",  CPU_POWERPC_POWER12_DD1,            POWER12,
+                "POWER12 v1.0")
 #endif /* defined (TARGET_PPC64) */
 
 /***************************************************************************/
@@ -918,6 +920,7 @@ PowerPCCPUAlias ppc_cpu_aliases[] = {
     { "power9", "power9_v2.2" },
     { "power10", "power10_v2.0" },
     { "power11", "power11_v2.0" },
+    { "power12", "power12_v1.0" },
 #endif
 
     /* Generic PowerPCs */
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index e789d46205..89ecd11221 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6709,6 +6709,66 @@ POWERPC_FAMILY(POWER11)(ObjectClass *oc, const void *data)
     pcc->l1_icache_size = 0x8000;
 }
 
+static void init_proc_POWER12(CPUPPCState *env)
+{
+    init_proc_POWER10(env);
+}
+
+static bool ppc_pvr_match_power12(PowerPCCPUClass *pcc, uint32_t pvr, bool best)
+{
+    uint32_t base = pvr & CPU_POWERPC_POWER_SERVER_MASK;
+    uint32_t pcc_base = pcc->pvr & CPU_POWERPC_POWER_SERVER_MASK;
+
+    if (!best && (base == CPU_POWERPC_POWER12_BASE)) {
+        return true;
+    }
+
+    if (base != pcc_base) {
+        return false;
+    }
+
+    if ((pvr & 0x0f00) == (pcc->pvr & 0x0f00)) {
+        return true;
+    }
+
+    return false;
+}
+
+POWERPC_FAMILY(POWER12)(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    PowerPCCPUClass *pcc = POWERPC_CPU_CLASS(oc);
+
+    dc->fw_name = "PowerPC,POWER12";
+    dc->desc = "POWER12";
+    pcc->spapr_logical_pvr = CPU_POWERPC_LOGICAL_3_20;
+    pcc->pvr_match = ppc_pvr_match_power12;
+    pcc->pcr_mask = PPC_PCR_MASK_POWER12;
+    pcc->pcr_supported = PPC_PCR_SUPPORTED_POWER12;
+    pcc->init_proc = init_proc_POWER12;
+    pcc->check_pow = check_pow_nocheck;
+    pcc->check_attn = check_attn_hid0_power9;
+    pcc->insns_flags = PPC_INSNS_FLAGS_POWER12;
+    pcc->insns_flags2 = PPC_INSNS_FLAGS2_POWER12;
+    pcc->msr_mask = PPC_MSR_MASK_POWER12;
+    pcc->lpcr_mask = PPC_LPCR_MASK_POWER12;
+
+    pcc->lpcr_pm = LPCR_PDEE | LPCR_HDEE | LPCR_EEE | LPCR_DEE | LPCR_OEE;
+    pcc->mmu_model = POWERPC_MMU_3_00;
+#if !defined(CONFIG_USER_ONLY)
+    /* segment page size remain the same */
+    pcc->hash64_opts = &ppc_hash64_opts_POWER7;
+    pcc->radix_page_info = &POWER10_radix_page_info;
+    pcc->lrg_decr_bits = 56;
+#endif
+    pcc->excp_model = POWERPC_EXCP_POWER1x;
+    pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
+    pcc->bfd_mach = bfd_mach_ppc64;
+    pcc->flags = POWERPC_FLAGS_POWER12;
+    pcc->l1_dcache_size = 0x8000;
+    pcc->l1_icache_size = 0x8000;
+}
+
 #if !defined(CONFIG_USER_ONLY)
 void cpu_ppc_set_vhyp(PowerPCCPU *cpu, PPCVirtualHypervisor *vhyp)
 {
-- 
2.52.0


