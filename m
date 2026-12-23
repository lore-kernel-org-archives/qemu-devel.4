Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36403606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pEdJolFb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgKdY-0006E1-S8; Wed, 23 Dec 2026 06:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgKdR-0006DH-KP; Wed, 23 Dec 2026 06:35:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgKdP-0001K6-Pz; Wed, 23 Dec 2026 06:35:57 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN80PdH2982414; Wed, 23 Dec 2026 11:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=sVLI6G
 tVTM7UKl9zNEM9/B+X4FmaQWzu13TR5W2N3Wg=; b=pEdJolFbn7oHuYMEj17YjL
 +1Vanxemg1ACpD12AvO+oA5DvGWnlYkaWOi+ullhInIm/f5GdQ0RQHy5TxIaH0AO
 9AGV91D+Wo9gLW/PioAHFk+HhYjIl+hf6HJlPhH97XwQEjVsIbCp3GpedUkQlUh9
 MRuXWo53f+V0YP2Jkm0fpiSbTrDosREhSESd27szdI8+k4l4WhnclJRXFSX7kAXm
 tk0bkuqbqJMZ2gHOK28edFaWhUzyj2ZtnepCow57U0oBNq9jqHoHu+kOFMYaHPKB
 6O/AZm7rvkCcKsfE4GG2xTS31nC+oWZms7oWTgaxABjPYjQTuyfCtmDjjVj10tcw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uey0x1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 11:35:53 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7o2PH1878110; Wed, 23 Dec 2026 11:35:52 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtkdu9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 11:35:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNBZpTo33358386
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 11:35:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8E55E58054;
 Wed, 23 Dec 2026 11:35:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B39F85805F;
 Wed, 23 Dec 2026 11:35:48 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 11:35:48 +0000 (GMT)
Message-ID: <0a97ee82-f912-44f4-9e22-ab7feef65fa9@linux.ibm.com>
Date: Wed, 23 Dec 2026 17:05:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 18/23] target/ppc: Build e6500 MMUCFG values from field
 encodings
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-19-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-19-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX+H0QlGoUukG2
 hOVa1SP1LuEy1TjlrPuTYhIV9P/LXtyz0HDiGvdl4pZd3SR6GWf4jA0ifiOdNk/e51hnCZ7uptr
 sHDSrP1REyhHLGEI5/p/GI85DwYSGVOKGRvPcaL1gzOBSqWq4/iKJtUDfi8G6WlcyXAH5IgpIFd
 GmKD6WaNtET/WSJHJgS3/snmleU/hYsPzyUVPeXL4NGcTaf1XlTDqHkHohAQwdqRzk/ZBq0EZaV
 RuQ8QU/Cd6ZbUZ+480mRH3KXss8oTU4/loTc7aCgTPOfR+4/27gXc85Ui9hUZs0x2j47X3upoJ8
 mIzKjoTCyJVzlicxYU1ZOWYNxJrxeZEn9/r5bBzgJ9jwoMeP36PmV2AC2CODb+1SAWbRw3fIbiX
 EFHGAt4+1/fXAIwphk5slTxDYg7L3BSYGARvfCOz+Ae9MdEfsGOoxVowIZsdev2Kov2o5gIFGbT
 aetDoH7yUp/zkKWCQqA==
X-Proofpoint-ORIG-GUID: IJ8x5oyv_KQMHl6tNsiWVNrOi3eVv_Ou
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2bb219 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=pdJyc6LeOo_2JeMnyE0A:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfXyBx0j3bq+NUV
 gH8OqrXQljZlgr+jL6SsrMDw7BtAJseHcrzXVjh3PFFbLh4Q5GyFvlmbDStzW/etPROZULCzs5a
 f/K1f3hTJG5d1NqussLlX0jTimVzNfY=
X-Proofpoint-GUID: bgVvRc1VRhexZuePGuW3ioEL3Utu10WP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230043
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
> Add field encoders for TLB count, PID count, PID width, real address
> width and LPID width for the MMUCFG register. Compose the e6500
> configuration from these encoders. The value remains 0x06510b45.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu.h      | 24 +++++++++++++++---------
>   target/ppc/cpu_init.c |  4 +++-
>   2 files changed, 18 insertions(+), 10 deletions(-)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 7fe02887de..451b794a21 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -1120,15 +1120,21 @@ FIELD(FPSCR, FI, FPSCR_FI, 1)
>   #define MAS8_TLBPID             0x00000fff
>   
>   /* Bit definitions for MMUCFG */
> -#define MMUCFG_MAVN     0x00000003      /* MMU Architecture Version Number */
> -#define MMUCFG_MAVN_V1  0x00000000      /* v1.0 */
> -#define MMUCFG_MAVN_V2  0x00000001      /* v2.0 */
> -#define MMUCFG_NTLBS    0x0000000c      /* Number of TLBs */
> -#define MMUCFG_PIDSIZE  0x000007c0      /* PID Reg Size */
> -#define MMUCFG_TWC      0x00008000      /* TLB Write Conditional (v2.0) */
> -#define MMUCFG_LRAT     0x00010000      /* LRAT Supported (v2.0) */
> -#define MMUCFG_RASIZE   0x00fe0000      /* Real Addr Size */
> -#define MMUCFG_LPIDSIZE 0x0f000000      /* LPID Reg Size */
> +#define MMUCFG_MAVN            0x00000003 /* MMU Architecture Version Number */
> +#define MMUCFG_MAVN_V1         0x00000000 /* v1.0 */
> +#define MMUCFG_MAVN_V2         0x00000001 /* v2.0 */
> +#define MMUCFG_NTLBS_MASK      0x0000000c /* Number of TLBs minus one */
> +#define MMUCFG_NTLBS(n)        (((n) - 1U) << 2)
> +#define MMUCFG_PIDSIZE_MASK    0x000007c0 /* PID width minus one */
> +#define MMUCFG_PIDSIZE(n)      (((n) - 1U) << 6)
> +#define MMUCFG_NPIDS_MASK      0x00007800 /* Number of PID registers */
> +#define MMUCFG_NPIDS(n)        ((n) << 11)
> +#define MMUCFG_TWC             0x00008000 /* TLB Write Conditional (v2.0) */
> +#define MMUCFG_LRAT            0x00010000 /* LRAT Supported (v2.0) */
> +#define MMUCFG_RASIZE_MASK     0x00fe0000 /* Real address width */
> +#define MMUCFG_RASIZE(n)       ((n) << 17)
> +#define MMUCFG_LPIDSIZE_MASK   0x0f000000 /* LPID width */
> +#define MMUCFG_LPIDSIZE(n)     ((n) << 24)
>   
>   /* Bit definitions for MMUCSR0 */
>   #define MMUCSR0_TLB1FI  0x00000002      /* TLB1 Flash invalidate */
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 52340bb84c..945754e9a4 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2865,7 +2865,9 @@ static void init_proc_e500(CPUPPCState *env, int version)
>           tlbncfg[1] = register_tlbncfg(64, 1, 12, TLBnCFG_AVAIL | TLBnCFG_IPROT, 64);
>           break;
>       case fsl_e6500:
> -        mmucfg = 0x6510B45;
> +        mmucfg = MMUCFG_MAVN_V2 | MMUCFG_NTLBS(2) |
> +                 MMUCFG_NPIDS(1) | MMUCFG_PIDSIZE(14) | MMUCFG_LRAT |
> +                 MMUCFG_RASIZE(40) | MMUCFG_LPIDSIZE(6);
>           env->nb_pids = 1;
>           tlbncfg[0] = 0x08052400;
>           tlbncfg[1] = 0x40028040;

