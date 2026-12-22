Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4776D606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P+D4fWds
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwjk-0004uY-Aq; Tue, 22 Dec 2026 05:04:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfwjj-0004uK-7M; Tue, 22 Dec 2026 05:04:51 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfwjg-0005gu-NU; Tue, 22 Dec 2026 05:04:50 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UAAC2661234; Tue, 22 Dec 2026 10:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=AEUzy0
 4/y/p3m1O+x2HQgwRmkQMclrbbzeFGzYyX8QA=; b=P+D4fWdsaXaqngti75884x
 dsdY8obXcwHfrb27f1hInXsemFX0iT5Yj7D4jSrS+I8hTWTEOpTpXiRC7H023Jge
 g+6sfVf6TDlapKCWOAemEGnldrgQfgf7guJJC7PhfSKyOvuzDVsrYkMrjhVLALmK
 pGIpZsEANLjQJJQtBZU+L9jvog03kQ85hpIE1KNOb8TnG3A/67in/wsrq87kJWnB
 bl9gXFL8ygZlpyfBK0ngurJpKOYsGsLvzqrDwudEegcw0h2wmOrM21jFgwDBipNA
 7N/AQG0Jmjijlpzta9SFnEkIVUJAvaUcz03ZHQ2BEtrH+DnC1K3xbwffFyWTRGpA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm5gc9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:04:45 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JKfN4005156; Tue, 22 Dec 2026 10:04:44 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgb1x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:04:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMA4hi455312892
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 10:04:43 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 088CD58059;
 Tue, 22 Dec 2026 10:04:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 33BE258064;
 Tue, 22 Dec 2026 10:04:40 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 10:04:39 +0000 (GMT)
Message-ID: <4eb974aa-35bf-40fc-a3b7-4a67aba4f208@linux.ibm.com>
Date: Tue, 22 Dec 2026 15:34:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/23] target/ppc: Split the ISA 2.05 instruction
 feature group
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-13-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-13-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX16d3wW8U6t0i
 De6y125ppyEMfaleR1HY3pEF2UTR0ahYgZFfy/CkJHI3Q1qoNFnLa7gtT6ztnzQVNoSPZwOBJ+O
 YizukTiIwUrqZJ16CK2W8WSTL7KgNXsty8eaNXQvOD7/A+8+tpmoj5i7la+j7F5RdOGqnk4L2c0
 BEp/+9cdIwphsR2Tb8ieSDmJ4AB/GlHYu7FI5YAx5m2rS1bj+nETEhcP6HfF8KQ2J7D3+PKGB/X
 G+AKLnWm3/CHRqKgpfdCshgguFfc1UNMiag+w+nt1lrd/oal2coXR9keTv5dLiXZRe9n7Osmiqj
 pSwmBsL0hkvX6j6zHgXR2U2PT9u3N5/aY8WcBVyiO0rFtHDK7fLMlmwFebfK71ahVaWqLH0xM7u
 xobi9yMOnlnCm0dKEBYVXNVldhmK0aCDnLZBTHeNIa6nOyjINzRaBUC9LOQoEvGp5iQVnpZwpic
 VOUNs9ilyjKkyDGZmYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX+FcyhI+/Q0lg
 iHIHoxFsDFYyUuqdnuOH3OW/wQzaB+1AetUUwYPKpJn21Im3ErwTU3qVX+ZI3B+KVEfpkcC3Hw8
 slPZz2P0hkPte9p9/5FIl6wNTzbqF1Y=
X-Proofpoint-GUID: 1QhAfUeJc_H_F5GgpGIIjum3RyaUtkKS
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a4b3e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=d0YDV-Yn5gCOaL1A2TEA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: 8ktKA5VUigKO5I5rvN6GLaN1yXnR__hP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023
Received-SPF: pass client-ip=148.163.156.1; envelope-from=rathc@linux.ibm.com;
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/8/26 17:30, Bin Meng wrote:
> The ISA 2.05 flag couples integer instructions to floating-point
> instructions and extended FPSCR access. The e5500 and e6500 implement
> cmpb and parity instructions but lack these floating-point features,
> so enabling the entire group cannot describe their hardware.
>
> Split the ISA 2.05 instructions into integer and floating-point groups.
> Keep the existing capabilities of POWER7 and later models, and include
> all new flags in the TCG supported instruction mask.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
>
> (no changes since v2)
>
> Changes in v2:
> - Group ISA 2.05 features into integer and floating-point flags
> - Use the first free bit for the floating-point group
> - Align flag definitions and comment endings
>
>   target/ppc/cpu.h                           | 10 ++++++----
>   target/ppc/cpu_init.h                      |  3 ++-
>   target/ppc/cpu_init.c                      |  6 ++++--
>   target/ppc/translate.c                     | 10 ++++++----
>   target/ppc/translate/fixedpoint-impl.c.inc |  6 +++---
>   target/ppc/translate/fp-impl.c.inc         |  8 ++++----
>   target/ppc/translate/fp-ops.c.inc          |  9 ++++++---
>   7 files changed, 31 insertions(+), 21 deletions(-)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 2bc0e36c5f..4cba527a45 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -2570,8 +2570,8 @@ enum {
>       PPC2_PRCNTL        = 0x0000000000000008ULL,
>       /* Byte-reversed, indexed, double-word load and store                    */
>       PPC2_DBRX          = 0x0000000000000010ULL,
> -    /* Book I 2.05 PowerPC specification                                     */
> -    PPC2_ISA205        = 0x0000000000000020ULL,
> +    /* ISA 2.05 integer instructions (cmpb, prtyw and prtyd)                 */
> +    PPC2_INT_ISA205    = 0x0000000000000020ULL,
>       /* POWER ISA 2.07                                                        */
>       PPC2_ISA207        = 0x0000000000000040ULL,
>       /* ISA 2.06B bpermd                                                      */
> @@ -2604,15 +2604,17 @@ enum {
>       PPC2_PPE42X        = 0x0000000000100000ULL,
>       /* PPE42XM instructions                                                  */
>       PPC2_PPE42XM       = 0x0000000000200000ULL,
> +    /* ISA 2.05 floating-point instructions and extended FPSCR access        */
> +    PPC2_FP_ISA205     = 0x0000000000400000ULL,
>   
>   #define PPC_TCG_INSNS2 (PPC2_BOOKE206 | PPC2_VSX | PPC2_PRCNTL | PPC2_DBRX | \
> -                        PPC2_ISA205 | PPC2_ISA207 | PPC2_PERM_ISA206 | \
> +                        PPC2_INT_ISA205 | PPC2_ISA207 | PPC2_PERM_ISA206 | \
>                           PPC2_DIVE_ISA206 | PPC2_ATOMIC_ISA206 | \
>                           PPC2_FP_CVT_ISA206 | PPC2_FP_TST_ISA206 | PPC2_DFP | \
>                           PPC2_FP_CVT_S64 | PPC2_TM | PPC2_PM_ISA206 | \
>                           PPC2_ISA300 | PPC2_ISA310 | PPC2_MEM_LWSYNC | \
>                           PPC2_BCDA_ISA206 | PPC2_PPE42 | PPC2_PPE42X | \
> -                        PPC2_PPE42XM)
> +                        PPC2_PPE42XM | PPC2_FP_ISA205)
>   };
>   
>   /*****************************************************************************/
> diff --git a/target/ppc/cpu_init.h b/target/ppc/cpu_init.h
> index 4ba559d8af..100d406fbd 100644
> --- a/target/ppc/cpu_init.h
> +++ b/target/ppc/cpu_init.h
> @@ -17,7 +17,8 @@
>   #define PPC_INSNS_FLAGS2_POWER_COMMON                                \
>       (PPC2_VSX | PPC2_ISA207 | PPC2_DFP | PPC2_DBRX |                 \
>        PPC2_PERM_ISA206 | PPC2_DIVE_ISA206 | PPC2_ATOMIC_ISA206 |      \
> -     PPC2_FP_CVT_ISA206 | PPC2_FP_TST_ISA206 | PPC2_ISA205 |         \
> +     PPC2_FP_CVT_ISA206 | PPC2_FP_TST_ISA206 |                       \
> +     PPC2_INT_ISA205 | PPC2_FP_ISA205 |                              \
>        PPC2_FP_CVT_S64 | PPC2_ISA300 | PPC2_PRCNTL |                   \
>        PPC2_MEM_LWSYNC | PPC2_BCDA_ISA206)
>   
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 224e1ff77b..5fff6d8199 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -6220,7 +6220,8 @@ POWERPC_FAMILY(POWER7)(ObjectClass *oc, const void *data)
>                          PPC_SEGMENT_64B | PPC_SLBI |
>                          PPC_POPCNTB | PPC_POPCNTWD |
>                          PPC_CILDST;
> -    pcc->insns_flags2 = PPC2_VSX | PPC2_DFP | PPC2_DBRX | PPC2_ISA205 |
> +    pcc->insns_flags2 = PPC2_VSX | PPC2_DFP | PPC2_DBRX |
> +                        PPC2_INT_ISA205 | PPC2_FP_ISA205 |
>                           PPC2_PERM_ISA206 | PPC2_DIVE_ISA206 |
>                           PPC2_ATOMIC_ISA206 | PPC2_FP_CVT_ISA206 |
>                           PPC2_FP_TST_ISA206 | PPC2_FP_CVT_S64 |
> @@ -6381,7 +6382,8 @@ POWERPC_FAMILY(POWER8)(ObjectClass *oc, const void *data)
>       pcc->insns_flags2 = PPC2_VSX | PPC2_ISA207 | PPC2_DFP | PPC2_DBRX |
>                           PPC2_PERM_ISA206 | PPC2_DIVE_ISA206 |
>                           PPC2_ATOMIC_ISA206 | PPC2_FP_CVT_ISA206 |
> -                        PPC2_FP_TST_ISA206 | PPC2_ISA205 | PPC2_FP_CVT_S64 |
> +                        PPC2_FP_TST_ISA206 | PPC2_FP_CVT_S64 |
> +                        PPC2_INT_ISA205 | PPC2_FP_ISA205 |
>                           PPC2_TM | PPC2_PM_ISA206 | PPC2_MEM_LWSYNC |
>                           PPC2_BCDA_ISA206;
>       pcc->msr_mask = (1ull << MSR_SF) |
> diff --git a/target/ppc/translate.c b/target/ppc/translate.c
> index 467b8f3d4e..516a7125c3 100644
> --- a/target/ppc/translate.c
> +++ b/target/ppc/translate.c
> @@ -4403,7 +4403,7 @@ static bool trans_ICBIEP(DisasContext *ctx, arg_X_ea *a)
>   static void gen_dform39(DisasContext *ctx)
>   {
>       if ((ctx->opcode & 0x3) == 0) {
> -        if (ctx->insns_flags2 & PPC2_ISA205) {
> +        if (ctx->insns_flags2 & PPC2_FP_ISA205) {
>               return gen_lfdp(ctx);
>           }
>       }
> @@ -4415,7 +4415,7 @@ static void gen_dform3D(DisasContext *ctx)
>   {
>       if ((ctx->opcode & 3) == 0) { /* DS-FORM */
>           /* stfdp */
> -        if (ctx->insns_flags2 & PPC2_ISA205) {
> +        if (ctx->insns_flags2 & PPC2_FP_ISA205) {
>               return gen_stfdp(ctx);
>           }
>       }
> @@ -4429,9 +4429,11 @@ GEN_HANDLER_E(cp_abort, 0x1F, 0x06, 0x1A, 0x03FFF801, PPC_NONE, PPC2_ISA300),
>   GEN_HANDLER_E(paste, 0x1F, 0x06, 0x1C, 0x03C00000, PPC_NONE, PPC2_ISA300),
>   GEN_HANDLER(rlwnm, 0x17, 0xFF, 0xFF, 0x00000000, PPC_INTEGER),
>   /* handles lfdp, lxsd, lxssp */
> -GEN_HANDLER_E(dform39, 0x39, 0xFF, 0xFF, 0x00000000, PPC_NONE, PPC2_ISA205),
> +GEN_HANDLER_E(dform39, 0x39, 0xFF, 0xFF, 0x00000000,
> +              PPC_NONE, PPC2_FP_ISA205),
>   /* handles stfdp, stxsd, stxssp */
> -GEN_HANDLER_E(dform3D, 0x3D, 0xFF, 0xFF, 0x00000000, PPC_NONE, PPC2_ISA205),
> +GEN_HANDLER_E(dform3D, 0x3D, 0xFF, 0xFF, 0x00000000,
> +              PPC_NONE, PPC2_FP_ISA205),
>   GEN_HANDLER(mcrxr, 0x1F, 0x00, 0x10, 0x007FF801, PPC_MISC),
>   GEN_HANDLER(mfspr, 0x1F, 0x13, 0x0A, 0x00000001, PPC_MISC),
>   GEN_HANDLER(mftb, 0x1F, 0x13, 0x0B, 0x00000001, PPC_MFTB),
> diff --git a/target/ppc/translate/fixedpoint-impl.c.inc b/target/ppc/translate/fixedpoint-impl.c.inc
> index 5195db4e9a..15afbab32a 100644
> --- a/target/ppc/translate/fixedpoint-impl.c.inc
> +++ b/target/ppc/translate/fixedpoint-impl.c.inc
> @@ -1545,7 +1545,7 @@ static bool trans_XOR(DisasContext *ctx, arg_XOR *a)
>   
>   static bool trans_CMPB(DisasContext *ctx, arg_CMPB *a)
>   {
> -    REQUIRE_INSNS_FLAGS2(ctx, ISA205);
> +    REQUIRE_INSNS_FLAGS2(ctx, INT_ISA205);
>       gen_helper_CMPB(cpu_gpr[a->ra], cpu_gpr[a->rt], cpu_gpr[a->rb]);
>       return true;
>   }
> @@ -1636,7 +1636,7 @@ static bool trans_PRTYW(DisasContext *ctx, arg_PRTYW *a)
>       TCGv rs = cpu_gpr[a->rs];
>       TCGv t0 = tcg_temp_new();
>   
> -    REQUIRE_INSNS_FLAGS2(ctx, ISA205);
> +    REQUIRE_INSNS_FLAGS2(ctx, INT_ISA205);
>       tcg_gen_shri_tl(t0, rs, 16);
>       tcg_gen_xor_tl(ra, rs, t0);
>       tcg_gen_shri_tl(t0, ra, 8);
> @@ -1652,7 +1652,7 @@ static bool trans_PRTYD(DisasContext *ctx, arg_PRTYD *a)
>       TCGv t0 = tcg_temp_new();
>   
>       REQUIRE_64BIT(ctx);
> -    REQUIRE_INSNS_FLAGS2(ctx, ISA205);
> +    REQUIRE_INSNS_FLAGS2(ctx, INT_ISA205);
>       tcg_gen_shri_tl(t0, rs, 32);
>       tcg_gen_xor_tl(ra, rs, t0);
>       tcg_gen_shri_tl(t0, ra, 16);
> diff --git a/target/ppc/translate/fp-impl.c.inc b/target/ppc/translate/fp-impl.c.inc
> index e0d9fa2e24..5040be632b 100644
> --- a/target/ppc/translate/fp-impl.c.inc
> +++ b/target/ppc/translate/fp-impl.c.inc
> @@ -324,7 +324,7 @@ TRANS(FNABS, do_move_b, 1ULL << 63, tcg_gen_ori_i64);
>   static bool trans_FCPSGN(DisasContext *ctx, arg_FCPSGN *a)
>   {
>       TCGv_i64 t0, t1, t2;
> -    REQUIRE_INSNS_FLAGS2(ctx, ISA205);
> +    REQUIRE_INSNS_FLAGS2(ctx, FP_ISA205);
>       REQUIRE_FPU(ctx);
>       t0 = tcg_temp_new_i64();
>       t1 = tcg_temp_new_i64();
> @@ -592,13 +592,13 @@ static void gen_mtfsf(DisasContext *ctx)
>       flm = FPFLM(ctx->opcode);
>       l = FPL(ctx->opcode);
>       w = FPW(ctx->opcode);
> -    if (unlikely(w & !(ctx->insns_flags2 & PPC2_ISA205))) {
> +    if (unlikely(w & !(ctx->insns_flags2 & PPC2_FP_ISA205))) {
>           gen_inval_exception(ctx, POWERPC_EXCP_INVAL_INVAL);
>           return;
>       }
>       if (!l) {
>           t0 = tcg_constant_i32(flm << (w * 8));
> -    } else if (ctx->insns_flags2 & PPC2_ISA205) {
> +    } else if (ctx->insns_flags2 & PPC2_FP_ISA205) {
>           t0 = tcg_constant_i32(0xffff);
>       } else {
>           t0 = tcg_constant_i32(0xff);
> @@ -627,7 +627,7 @@ static void gen_mtfsfi(DisasContext *ctx)
>       }
>       w = FPW(ctx->opcode);
>       bf = FPBF(ctx->opcode);
> -    if (unlikely(w & !(ctx->insns_flags2 & PPC2_ISA205))) {
> +    if (unlikely(w & !(ctx->insns_flags2 & PPC2_FP_ISA205))) {
>           gen_inval_exception(ctx, POWERPC_EXCP_INVAL_INVAL);
>           return;
>       }
> diff --git a/target/ppc/translate/fp-ops.c.inc b/target/ppc/translate/fp-ops.c.inc
> index 9bc9c3a3c3..42dbda3750 100644
> --- a/target/ppc/translate/fp-ops.c.inc
> +++ b/target/ppc/translate/fp-ops.c.inc
> @@ -1,14 +1,17 @@
>   GEN_HANDLER_E(lfdepx, 0x1F, 0x1F, 0x12, 0x00000001, PPC_NONE, PPC2_BOOKE206),
> -GEN_HANDLER_E(lfiwax, 0x1f, 0x17, 0x1a, 0x00000001, PPC_NONE, PPC2_ISA205),
> +GEN_HANDLER_E(lfiwax, 0x1f, 0x17, 0x1a, 0x00000001,
> +              PPC_NONE, PPC2_FP_ISA205),
>   GEN_HANDLER_E(lfiwzx, 0x1f, 0x17, 0x1b, 0x1, PPC_NONE, PPC2_FP_CVT_ISA206),
> -GEN_HANDLER_E(lfdpx, 0x1F, 0x17, 0x18, 0x00200001, PPC_NONE, PPC2_ISA205),
> +GEN_HANDLER_E(lfdpx, 0x1F, 0x17, 0x18, 0x00200001,
> +              PPC_NONE, PPC2_FP_ISA205),
>   
>   #define GEN_STXF(name, stop, opc2, opc3, type)                                \
>   GEN_HANDLER(name##x, 0x1F, opc2, opc3, 0x00000001, type),
>   
>   GEN_STXF(stfiw, st32fiw, 0x17, 0x1E, PPC_FLOAT_STFIWX)
>   GEN_HANDLER_E(stfdepx, 0x1F, 0x1F, 0x16, 0x00000001, PPC_NONE, PPC2_BOOKE206),
> -GEN_HANDLER_E(stfdpx, 0x1F, 0x17, 0x1C, 0x00200001, PPC_NONE, PPC2_ISA205),
> +GEN_HANDLER_E(stfdpx, 0x1F, 0x17, 0x1C, 0x00200001,
> +              PPC_NONE, PPC2_FP_ISA205),
>   
>   GEN_HANDLER(mcrfs, 0x3F, 0x00, 0x02, 0x0063F801, PPC_FLOAT),
>   GEN_HANDLER(mtfsb0, 0x3F, 0x06, 0x02, 0x001FF800, PPC_FLOAT),

