Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5973D606A336
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qq/shfpV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJK2-0007gy-4z; Wed, 23 Dec 2026 05:11:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgJJw-0007g7-L0; Wed, 23 Dec 2026 05:11:44 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgJJt-0001YI-U6; Wed, 23 Dec 2026 05:11:43 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN80KBf1663959; Wed, 23 Dec 2026 10:11:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ODQT3a
 XYxAIqqs0ofKyFxDAak9nQEv8aNV2MvvZzfZE=; b=Qq/shfpVTz39wDsgEvqWaT
 eHGy3ZAZinJjogXT/iAhSoD4N/Pq7THXJG9agrIQU0s2/Xq4h978tCRUvD9y49pC
 2sum/8DxD4C6DgvDAql5quMHh1J6IBU1z/901oPQi/uX0Sk4N+p5Okll0dgLlRRe
 f8i7NKbStc2A8czPxKZdNdGxFk/pU4e4EnZBymvhg7xDCltWM91EJWX7efUHi3hR
 Ar48uaIkWsb+wPQiBYVGQP0qoSM7tAHmOwSjI4YsAYuroJ4ctG6CXLJ86SC+jZH1
 088UANxTx56viKDtK0pAcLdGadoxl9w3Ah9lnv0jLjPun26ceWGGyRaWb7xXyMsw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfxqt3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 10:11:38 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7nZTR877071; Wed, 23 Dec 2026 10:11:37 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vhckn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 10:11:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNABaGQ14811830
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 10:11:36 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5DA655805F;
 Wed, 23 Dec 2026 10:11:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 14C6658054;
 Wed, 23 Dec 2026 10:11:33 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 10:11:32 +0000 (GMT)
Message-ID: <62c51370-1340-4ff2-8312-c88159e64b25@linux.ibm.com>
Date: Wed, 23 Dec 2026 15:41:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/23] target/ppc: Ignore FPSCR W/L fields on e500mc,
 e5500 and e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-15-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-15-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: SfflMG6MpzRUAizYkEgdl5r2dQ-GbK5E
X-Proofpoint-GUID: xpWxfhY5USb0eV3zZRljc3boi1dK5V7d
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2b9e5a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=nTk3fblqnZa3Fprd_iwA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNyBTYWx0ZWRfXxEXKj/317dLL
 JYLd06G6tMPl4Mekf+QoI0RhUeBXv7OPU+YZYICl0zbzSIVbXt4GkdTobRQ/b0tpLjURAj4aMSV
 mPCcX1nus38D07y6s9PpjwiYLNz5JoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNyBTYWx0ZWRfX16EiB3M1qE9i
 /LmeXTcYRwViBn7n5h4ZBJ7xjHBCG2MpJS1uuO7qPOdsRiT3Cu0XqfDufA4OAr3EScpQ5Q2By/5
 IyVBPZWrnn1YxdejKax2ZUIDFph0695E5jujh1fty5WT9JBsbF7HFdzBk1BE8PTam1VVUnFDrfv
 4f0pKIFljoR6/li8tfFbCH0ZDdi38Avt6frKEPnN14i1ZJ3p2PK+FBiVzcqzl2nzPoOhi0nGTcm
 c82nTS3weOgFYhP3xjuWMV6jE6E5c0EQukZX/avNtucquCjA9HuI8K1dd7vhKnF0lahfgtS1gu+
 W+67u78O/AMZMXBRsjg2pGi9SmpZzsz9XTLDuf8kpRArNqJKKdMe9Koxmiq1QCHku1wNA9wiG2L
 Qg1K+XWs4npH4U4ml80QNhv4wksfKHAe4ZbgF/C/WVPzgNnxIjmOzME3ZK2BAFtB37+Iod//KMe
 hBHl4d5JQKDY4m33Kgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230037
Received-SPF: pass client-ip=148.163.158.5; envelope-from=rathc@linux.ibm.com;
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


On 11/8/26 17:30, Bin Meng wrote:
> Table 3-1 of the e500mc, e5500 and e6500 reference manuals specifies
> that mtfsfi ignores W and mtfsf ignores W and L, behaving as if these
> fields were zero. The existing translation rejects W=1 without
> extended FPSCR support and honors L=1, which does not match these
> cores.
>
> Add a processor behavior flag to ignore these fields without
> advertising extended FPSCR support. Keep the ordinary field mask
> and rounding-mode updates effective.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 3.1.1
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 3.1.1
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 3.1.1
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v2)
>
> Changes in v2:
> - Align the FPSCR W/L behavior flag comment ending
>
>   target/ppc/cpu.h                   | 2 ++
>   target/ppc/cpu_init.c              | 9 ++++++---
>   target/ppc/translate/fp-impl.c.inc | 6 ++++++
>   3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 4cba527a45..7fe02887de 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -846,6 +846,8 @@ enum {
>       POWERPC_FLAG_BHRB      = 0x01000000,
>       /* Use PPE42-specific behavior                                           */
>       POWERPC_FLAG_PPE42     = 0x02000000,
> +    /* Treat FPSCR instruction W and L fields as zero                        */
> +    POWERPC_FLAG_FPSCR_IGNORE_WL = 0x04000000,
>   };
>   
>   /*
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index ffd4930cb5..52340bb84c 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -3188,7 +3188,8 @@ POWERPC_FAMILY(e500mc)(ObjectClass *oc, const void *data)
>       /* FIXME: figure out the correct flag for e500mc */
>       pcc->bfd_mach = bfd_mach_ppc_e500;
>       pcc->flags = POWERPC_FLAG_CE | POWERPC_FLAG_DE |
> -                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK;
> +                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK |
> +                 POWERPC_FLAG_FPSCR_IGNORE_WL;
>   }
>   
>   #ifdef TARGET_PPC64
> @@ -3238,7 +3239,8 @@ POWERPC_FAMILY(e5500)(ObjectClass *oc, const void *data)
>       /* FIXME: figure out the correct flag for e5500 */
>       pcc->bfd_mach = bfd_mach_ppc_e500;
>       pcc->flags = POWERPC_FLAG_CE | POWERPC_FLAG_DE |
> -                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK;
> +                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK |
> +                 POWERPC_FLAG_FPSCR_IGNORE_WL;
>   }
>   
>   static void init_proc_e6500(CPUPPCState *env)
> @@ -3288,7 +3290,8 @@ POWERPC_FAMILY(e6500)(ObjectClass *oc, const void *data)
>       pcc->bus_model = PPC_FLAGS_INPUT_BookE;
>       pcc->bfd_mach = bfd_mach_ppc_e500;
>       pcc->flags = POWERPC_FLAG_CE | POWERPC_FLAG_DE |
> -                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK | POWERPC_FLAG_VRE;
> +                 POWERPC_FLAG_PMM | POWERPC_FLAG_BUS_CLK | POWERPC_FLAG_VRE |
> +                 POWERPC_FLAG_FPSCR_IGNORE_WL;
>   }
>   
>   #endif
> diff --git a/target/ppc/translate/fp-impl.c.inc b/target/ppc/translate/fp-impl.c.inc
> index 5040be632b..7e866a876f 100644
> --- a/target/ppc/translate/fp-impl.c.inc
> +++ b/target/ppc/translate/fp-impl.c.inc
> @@ -592,6 +592,9 @@ static void gen_mtfsf(DisasContext *ctx)
>       flm = FPFLM(ctx->opcode);
>       l = FPL(ctx->opcode);
>       w = FPW(ctx->opcode);
> +    if (ctx->flags & POWERPC_FLAG_FPSCR_IGNORE_WL) {
> +        l = w = 0;
> +    }
>       if (unlikely(w & !(ctx->insns_flags2 & PPC2_FP_ISA205))) {
>           gen_inval_exception(ctx, POWERPC_EXCP_INVAL_INVAL);
>           return;
> @@ -627,6 +630,9 @@ static void gen_mtfsfi(DisasContext *ctx)
>       }
>       w = FPW(ctx->opcode);
>       bf = FPBF(ctx->opcode);
> +    if (ctx->flags & POWERPC_FLAG_FPSCR_IGNORE_WL) {
> +        w = 0;
> +    }
>       if (unlikely(w & !(ctx->insns_flags2 & PPC2_FP_ISA205))) {
>           gen_inval_exception(ctx, POWERPC_EXCP_INVAL_INVAL);
>           return;

