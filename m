Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA70606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ssid8n2/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcI7-0006ud-7f; Fri, 01 Jan 2027 08:03:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcHI-0006EQ-2X; Fri, 01 Jan 2027 08:02:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcH7-0005et-P6; Fri, 01 Jan 2027 08:02:32 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0MmW3717560; Fri, 1 Jan 2027 13:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0t90b/yHO0Hj2UDXP
 55UD2sJmLFizxfJ+INIDR80V+k=; b=Ssid8n2/VgeinNM/M6j46WQT3bq89Hnwn
 0u/kHfxNWwx5PKIqVJXrj+V6Fhl5qorDBIWKYpcFjjkl2yYd6UkVxoJjV/9XGLc3
 QT1D79z/1tYja+rAmHpoMYKDMnd4EU6ywBHV8632AIrdxKCH5FLeJIaDyzmZZBm6
 RXxelF5WdqaxsMBXbXVq9wyO33TIiOTBtO0e/002gGTOOlcFIvwVHWv5jd7F5dYk
 IrLEFNJQa7J8pTjsC4gvvsx7wmPL3Pgqi8NKOQSV2DHm8lLIVejFvFgYFhINoRZu
 ptLJExyfoGBnNZjOoYwGYe1+19papR7K/7OwNZ0q5uu7QC75omNpQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57v4weq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AvhIP2491645; Fri, 1 Jan 2027 13:02:18 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595eu0a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:18 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701D2GJN14287308
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:02:16 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A1AC58084;
 Fri,  1 Jan 2027 13:02:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 84ED85807D;
 Fri,  1 Jan 2027 13:02:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.150])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 13:02:11 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Utkarsh Verma <uverma@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v3 3/5] target/ppc: Add Power12 DD1.0 model
Date: Fri,  1 Jan 2027 18:31:42 +0530
Message-ID: <20270101130144.32963-4-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: uiharUjcaCa6vKPdSXx7RfB0qFECElZT
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX99b62cbfuS8a
 eUe32qTm+ldr2GkzrIW5szSa2sbK9/mwGps9HZ10vf7qXrcpeWIU2sWEQXBJW6LKaeNAX/sQ6zO
 mBFbFy2PyEkeJRx9h6fsussB7cMuICE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX4C2xJwfa0ZsS
 UXTk4Hhw1FkcVzb+gemL7obmCby7jVqutLtT6shPnFQ9aCpNFSYnyQV6FmnXwkgjod0xouQDYPS
 dnQ/W2DZNyQdIYPrG0rgqs5r4VKu2SngO2pngbZPWcWmetVYqZX86N5OFs4ypMZvV9FiOQWwEUY
 bs+dUAQRw+YtM9JzkUjEnnUgSGemQ2M7hzSHI8l77CWo4/BSZ18VkRNs4QLnIGU2VtGK7sx2jnX
 p7zt/bCP1E3ArR7VmhZQR7geOhpwiunzGfYiV6aPd727vsUgsrV/kMa1DolbhYlDwlMILvIftbC
 /qD8Ho1/y5JT4fMrwpSlBNWpM2+PsQpWl6DeQy/WrMxdiwIX9+C4J7cH0ladgZtbv22OWdg8oSk
 vKe6IS7WCGQTMDaKm3E+KkKxG1SyYm5/L69xhwX0Q+uBvHmrZnenmNNn7JcZML1aepuScrXRUFD
 +sTKX4Nrw41rNQkrwhQ==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b37a3db cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=U1b1-gZ2kF0u3NnZfH8A:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: wXxLuPj12OUsRz7ineBESob1KXpBpjW-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
---
 target/ppc/cpu-models.c |  3 +++
 target/ppc/cpu-models.h |  2 ++
 target/ppc/cpu.h        |  4 ++-
 target/ppc/cpu_init.c   | 60 +++++++++++++++++++++++++++++++++++++++++
 target/ppc/cpu_init.h   | 10 +++++++
 5 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/target/ppc/cpu-models.c b/target/ppc/cpu-models.c
index aa13654e83e8..33c388e08eb9 100644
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
diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
index fcd34649dbe7..0a0a04018b58 100644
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
index 37b2698e4539..a647315e06de 100644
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
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index d82c320922b2..4278d8496989 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -6719,6 +6719,66 @@ POWERPC_FAMILY(POWER11)(ObjectClass *oc, const void *data)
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
diff --git a/target/ppc/cpu_init.h b/target/ppc/cpu_init.h
index 4ba559d8af25..4bc4832c58f6 100644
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
-- 
2.54.0 (Apple Git-157)


