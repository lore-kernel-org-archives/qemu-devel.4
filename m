Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DB9606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qqWtaIfo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAWY-0006fK-Gc; Thu, 31 Dec 2026 02:24:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xjAWW-0006es-18; Thu, 31 Dec 2026 02:24:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xjAWT-00028z-Rr; Thu, 31 Dec 2026 02:24:31 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV60HgT334259; Thu, 31 Dec 2026 07:24:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=jhW3pO
 JKYQjQtlOGAYe6YdggxksoZYmVE9gd/Gw/Cfk=; b=qqWtaIfoFQLz47vUnrWpjs
 vxxrIs2POFpsCSsrWHef4/IlAhS2yovEo4bmCnNV8vH8FVZb2V6Aw8iU1i2q4CX9
 TGPCU2gaA1VPOpkEP0F+RWPNZlqlY2ns7vF/mKykx6Iaw0FtAbyJD5taDFHldHBV
 dZbGH7YGTjSRHsvF+IhdZJrptOJYCvql5oR6e4Rzel8LTG4yHnxHnegUKQbmBPBY
 HSs0wPeeQJgtwb0D5HYCslbFHAjW71JhSJpGuIvKcBCptPRNDYE/1GwRJkvg/ncL
 9ekitPVjXY9uNAtYFDYGNzco1xTVvTs3tt3pKOmcfqPGoAzMEPJrwXKHmOu2lBxw
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57v0t7e-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 07:24:17 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV64MZx2921833; Thu, 31 Dec 2026 07:24:17 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jvg5cp236-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 07:24:17 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BV7OF7128050004
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 31 Dec 2026 07:24:15 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 645E058053;
 Thu, 31 Dec 2026 07:24:15 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9E49E58043;
 Thu, 31 Dec 2026 07:24:10 +0000 (GMT)
Received: from [9.123.12.1] (unknown [9.123.12.1])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 31 Dec 2026 07:24:10 +0000 (GMT)
Message-ID: <2db1c27e-e7c7-47e7-95ca-792f087cd82b@linux.ibm.com>
Date: Thu, 31 Dec 2026 12:54:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] target/ppc: Add Power12 DD1.0 model
To: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
 <20261228072803.5171-4-amachhiw@linux.ibm.com>
Content-Language: en-US, en-ZM
From: Utkarsh Verma <uverma@linux.ibm.com>
In-Reply-To: <20261228072803.5171-4-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: ubPd0oFTz4sgIqbtOH6Y6zNwuLK-TRzs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyNyBTYWx0ZWRfX9LXLPOyp/dQh
 QOebP/8RsbMpoyXiV0iM8OBMeEeQ5F1tEBPYzXYBl55ghF2oEYcC3WlRRMhIVYl3yPvHtV1TcEP
 Nk70MDTjsyLiYjaW4U44sBRkjgipKN8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyNyBTYWx0ZWRfX6zzZd6ukQXOx
 ZzSRRCJ34PJeOFC0LWMZkpW/uD7nFC6o9+QbyQ5hP9um/IZVixi+3cgjpfjBfaj4XTshdLoBH0v
 1Ag85LMPI4yN9gTWPSa/Y1LZR2C9NDMYAZhaB2+UWJqeiUn4ZqPywCuk+NkyW04fQte+maENn5E
 8EPsSw0r2ur7uO5nClvZiNXZDm78aClp1rkk8APF8cTHVewK3u7fxPmu8Beu2x7KJ+8EdtnV9vF
 7JKZsAehCAUxhUA0OWILwUtWhMK5OiSlyx7N95My9MGJPMj17P/Y10KvIB04xQiD3zsGEukos1Y
 XhshjmRdcQiTMESEMctuHc/YCYpC7r/RzDUa6DWuxTLilHuPEd9zWpmzq+2wMjbaBUTaKfvfOWY
 s7uen9lDLJwXl8vlQ/zgK9JWWvelKg9KDtk9VM5wL3auhRH788LTexqBeHTFV1x7lk8kBLLqkHO
 84t2dMuF8LkUn7tXZqw==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b360321 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=6hwaOAk7zZdGZkJThtYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ixX0p03xjOIxrQjqg-A0Vl9bR5ilnAt-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310027
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Amit,

On 12/28/26 12:58 PM, Amit Machhiwal wrote:
> From: Frederic Barrat <fbarrat@linux.ibm.com>
> 
> Same inits as Power10 model for now, except for the PVR and ISA 3.2 defines.
> 
> Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
> Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> ---
>   target/ppc/cpu-models.c |  3 +++
>   target/ppc/cpu-models.h |  2 ++
>   target/ppc/cpu.h        |  4 ++-
>   target/ppc/cpu_init.c   | 60 +++++++++++++++++++++++++++++++++++++++++
>   target/ppc/cpu_init.h   | 10 +++++++
>   5 files changed, 78 insertions(+), 1 deletion(-)
> 
> diff --git a/target/ppc/cpu-models.c b/target/ppc/cpu-models.c
> index aa13654e83e8..33c388e08eb9 100644
> --- a/target/ppc/cpu-models.c
> +++ b/target/ppc/cpu-models.c
> @@ -744,6 +744,8 @@
>                   "POWER10 v2.0")
>       POWERPC_DEF("power11_v2.0",  CPU_POWERPC_POWER11_DD20,           POWER11,
>                   "POWER11_v2.0")
> +    POWERPC_DEF("power12_v1.0",  CPU_POWERPC_POWER12_DD1,            POWER12,
> +                "POWER12 v1.0")
>   #endif /* defined (TARGET_PPC64) */
>   
>   /***************************************************************************/
> @@ -918,6 +920,7 @@ PowerPCCPUAlias ppc_cpu_aliases[] = {
>       { "power9", "power9_v2.2" },
>       { "power10", "power10_v2.0" },
>       { "power11", "power11_v2.0" },
> +    { "power12", "power12_v1.0" },
>   #endif
>   
>       /* Generic PowerPCs */
> diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
> index fcd34649dbe7..91d199d7c5c9 100644
> --- a/target/ppc/cpu-models.h
> +++ b/target/ppc/cpu-models.h
> @@ -352,6 +352,8 @@ enum {
>       CPU_POWERPC_POWER10_DD20       = 0x00801200,
>       CPU_POWERPC_POWER11_BASE       = 0x00820000,
>       CPU_POWERPC_POWER11_DD20       = 0x00821200,
> +    CPU_POWERPC_POWER12_BASE       = 0x00830000,
> +    CPU_POWERPC_POWER12_DD1        = 0x00830100,

Maybe you can make the CPU_POWERPC_POWER12_DD1 as 0x00831100 (12th bit 
changed to 1 for SMT4 small core) just like the other CPU families. The 
commit 7f65ebb0 (target/ppc: Use SMT4 small core chip type in POWER9/10 
PVRs) made the 12th bit 1 for POWER9/10 PVR and POWER11 also followed 
the same convention, so I guess it makes sense to do the same for 
POWER12 as well. Though the difference doesn't really matter as QEMU 
does not use this anywhere and there is no functional impact with either 
of the values but it's good to have consistency among all CPU models.

Thanks,
Utkarsh

>       CPU_POWERPC_970_v22            = 0x00390202,
>       CPU_POWERPC_970FX_v10          = 0x00391100,
>       CPU_POWERPC_970FX_v20          = 0x003C0200,
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 1d5b7d234940..890013c40c10 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -2597,6 +2597,8 @@ enum {
>       PPC2_PPE42X        = 0x0000000000100000ULL,
>       /* PPE42XM instructions                                                  */
>       PPC2_PPE42XM       = 0x0000000000200000ULL,
> +    /* POWER ISA 3.2                                                         */
> +    PPC2_ISA320        = 0x0000000000400000ULL,
>   
>   #define PPC_TCG_INSNS2 (PPC2_BOOKE206 | PPC2_VSX | PPC2_PRCNTL | PPC2_DBRX | \
>                           PPC2_ISA205 | PPC2_ISA207 | PPC2_PERM_ISA206 | \
> @@ -2605,7 +2607,7 @@ enum {
>                           PPC2_FP_CVT_S64 | PPC2_TM | PPC2_PM_ISA206 | \
>                           PPC2_ISA300 | PPC2_ISA310 | PPC2_MEM_LWSYNC | \
>                           PPC2_BCDA_ISA206 | PPC2_PPE42 | PPC2_PPE42X | \
> -                        PPC2_PPE42XM)
> +                        PPC2_PPE42XM | PPC2_ISA320)
>   };
>   
>   /*****************************************************************************/
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index b43b669bfbf7..031ac39255f2 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -6719,6 +6719,66 @@ POWERPC_FAMILY(POWER11)(ObjectClass *oc, const void *data)
>       pcc->l1_icache_size = 0x8000;
>   }
>   
> +static void init_proc_POWER12(CPUPPCState *env)
> +{
> +    init_proc_POWER10(env);
> +}
> +
> +static bool ppc_pvr_match_power12(PowerPCCPUClass *pcc, uint32_t pvr, bool best)
> +{
> +    uint32_t base = pvr & CPU_POWERPC_POWER_SERVER_MASK;
> +    uint32_t pcc_base = pcc->pvr & CPU_POWERPC_POWER_SERVER_MASK;
> +
> +    if (!best && (base == CPU_POWERPC_POWER12_BASE)) {
> +        return true;
> +    }
> +
> +    if (base != pcc_base) {
> +        return false;
> +    }
> +
> +    if ((pvr & 0x0f00) == (pcc->pvr & 0x0f00)) {
> +        return true;
> +    }
> +
> +    return false;
> +}
> +
> +POWERPC_FAMILY(POWER12)(ObjectClass *oc, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(oc);
> +    PowerPCCPUClass *pcc = POWERPC_CPU_CLASS(oc);
> +
> +    dc->fw_name = "PowerPC,POWER12";
> +    dc->desc = "POWER12";
> +    pcc->spapr_logical_pvr = CPU_POWERPC_LOGICAL_3_20;
> +    pcc->pvr_match = ppc_pvr_match_power12;
> +    pcc->pcr_mask = PPC_PCR_MASK_POWER12;
> +    pcc->pcr_supported = PPC_PCR_SUPPORTED_POWER12;
> +    pcc->init_proc = init_proc_POWER12;
> +    pcc->check_pow = check_pow_nocheck;
> +    pcc->check_attn = check_attn_hid0_power9;
> +    pcc->insns_flags = PPC_INSNS_FLAGS_POWER12;
> +    pcc->insns_flags2 = PPC_INSNS_FLAGS2_POWER12;
> +    pcc->msr_mask = PPC_MSR_MASK_POWER12;
> +    pcc->lpcr_mask = PPC_LPCR_MASK_POWER12;
> +
> +    pcc->lpcr_pm = LPCR_PDEE | LPCR_HDEE | LPCR_EEE | LPCR_DEE | LPCR_OEE;
> +    pcc->mmu_model = POWERPC_MMU_3_00;
> +#if !defined(CONFIG_USER_ONLY)
> +    /* segment page size remain the same */
> +    pcc->hash64_opts = &ppc_hash64_opts_POWER7;
> +    pcc->radix_page_info = &POWER10_radix_page_info;
> +    pcc->lrg_decr_bits = 56;
> +#endif
> +    pcc->excp_model = POWERPC_EXCP_POWER1x;
> +    pcc->bus_model = PPC_FLAGS_INPUT_POWER9;
> +    pcc->bfd_mach = bfd_mach_ppc64;
> +    pcc->flags = POWERPC_FLAGS_POWER12;
> +    pcc->l1_dcache_size = 0x8000;
> +    pcc->l1_icache_size = 0x8000;
> +}
> +
>   #if !defined(CONFIG_USER_ONLY)
>   void cpu_ppc_set_vhyp(PowerPCCPU *cpu, PPCVirtualHypervisor *vhyp)
>   {
> diff --git a/target/ppc/cpu_init.h b/target/ppc/cpu_init.h
> index 4ba559d8af25..4bc4832c58f6 100644
> --- a/target/ppc/cpu_init.h
> +++ b/target/ppc/cpu_init.h
> @@ -13,6 +13,7 @@
>   
>   #define PPC_INSNS_FLAGS_POWER10 PPC_INSNS_FLAGS_POWER9
>   #define PPC_INSNS_FLAGS_POWER11 PPC_INSNS_FLAGS_POWER10
> +#define PPC_INSNS_FLAGS_POWER12 PPC_INSNS_FLAGS_POWER11
>   
>   #define PPC_INSNS_FLAGS2_POWER_COMMON                                \
>       (PPC2_VSX | PPC2_ISA207 | PPC2_DFP | PPC2_DBRX |                 \
> @@ -26,6 +27,8 @@
>   #define PPC_INSNS_FLAGS2_POWER10                                     \
>       (PPC_INSNS_FLAGS2_POWER_COMMON | PPC2_ISA310)
>   #define PPC_INSNS_FLAGS2_POWER11 PPC_INSNS_FLAGS2_POWER10
> +#define PPC_INSNS_FLAGS2_POWER12                                     \
> +    (PPC_INSNS_FLAGS2_POWER11 | PPC2_ISA320)
>   
>   #define PPC_MSR_MASK_POWER_COMMON           \
>       ((1ull << MSR_SF) |                     \
> @@ -51,18 +54,23 @@
>   #define PPC_MSR_MASK_POWER10        \
>       PPC_MSR_MASK_POWER_COMMON
>   #define PPC_MSR_MASK_POWER11 PPC_MSR_MASK_POWER10
> +#define PPC_MSR_MASK_POWER12 PPC_MSR_MASK_POWER11
>   
>   #define PPC_PCR_MASK_POWER9         \
>       (PCR_COMPAT_2_05 | PCR_COMPAT_2_06 | PCR_COMPAT_2_07)
>   #define PPC_PCR_MASK_POWER10        \
>       (PPC_PCR_MASK_POWER9 | PCR_COMPAT_3_00)
>   #define PPC_PCR_MASK_POWER11 PPC_PCR_MASK_POWER10
> +#define PPC_PCR_MASK_POWER12        \
> +    (PPC_PCR_MASK_POWER11 | PCR_COMPAT_3_10)
>   
>   #define PPC_PCR_SUPPORTED_POWER9    \
>       (PCR_COMPAT_3_00 | PCR_COMPAT_2_07 | PCR_COMPAT_2_06 | PCR_COMPAT_2_05)
>   #define PPC_PCR_SUPPORTED_POWER10   \
>       (PPC_PCR_SUPPORTED_POWER9 | PCR_COMPAT_3_10)
>   #define PPC_PCR_SUPPORTED_POWER11 PPC_PCR_SUPPORTED_POWER10
> +#define PPC_PCR_SUPPORTED_POWER12   \
> +    (PPC_PCR_SUPPORTED_POWER11 | PCR_COMPAT_3_20)
>   
>   #define PPC_LPCR_MASK_POWER9                                                 \
>       (LPCR_VPM1 | LPCR_ISL | LPCR_KBV | LPCR_DPFD |                           \
> @@ -75,6 +83,7 @@
>   #define PPC_LPCR_MASK_POWER10   \
>       (PPC_LPCR_MASK_POWER9 | LPCR_HAIL)
>   #define PPC_LPCR_MASK_POWER11 PPC_LPCR_MASK_POWER10
> +#define PPC_LPCR_MASK_POWER12 PPC_LPCR_MASK_POWER11
>   
>   #define POWERPC_FLAGS_POWER_COMMON                                       \
>       (POWERPC_FLAG_VRE | POWERPC_FLAG_SE | POWERPC_FLAG_BE |              \
> @@ -86,5 +95,6 @@
>   #define POWERPC_FLAGS_POWER10 \
>       (POWERPC_FLAGS_POWER_COMMON | POWERPC_FLAG_BHRB)
>   #define POWERPC_FLAGS_POWER11 POWERPC_FLAGS_POWER10
> +#define POWERPC_FLAGS_POWER12 POWERPC_FLAGS_POWER11
>   
>   #endif /* TARGET_PPC_CPU_INIT_H */


