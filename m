Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4300606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsz3nsXe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIWP-0007yJ-60; Wed, 23 Dec 2026 04:20:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgIWM-0007xV-Lt; Wed, 23 Dec 2026 04:20:30 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgIWK-0006tX-Ss; Wed, 23 Dec 2026 04:20:30 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN80cVc2983016; Wed, 23 Dec 2026 09:20:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=lHhFW7
 CIOzjLTMpJfLccAaqTAwkSgqNSujZHH8vl15s=; b=Wsz3nsXevPa7tzGDy9hovI
 dkVTzNq6c9TOjq6Nt32hDFuc5r3naZfG7qxSiBKWEt5usYIgqEHT0izQvRMdyAL8
 0gXlJATPLHtTphHeFGsTm4RNfvdpIRx2Vgd+hme8ykx0Xm4RQnpR0im3ZuKd5e5G
 Uhv/qgXWis2Sq3UryM5ewXsobVCG2iQZG6G2zzx1aqdSv/nSQlJmuD1M2xLxdaeh
 hpNTTk6o94cY1qBgJiRZEr3AdnXGw5mxVbrPf89rsEoQ4iwbWYf9u/954FN5DMEg
 /hVkLNdNkNSIbvndAM6UebTr4c/5ycuD8XUHxrxhUfoj2fQGFd1FErYqZ8Gy930Q
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uexkdn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 09:20:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7o375877349; Wed, 23 Dec 2026 09:20:25 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vh8hn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 09:20:25 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN9KONC47120648
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 09:20:24 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E7AE95805C;
 Wed, 23 Dec 2026 09:20:23 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A6B9B5805D;
 Wed, 23 Dec 2026 09:20:20 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 09:20:20 +0000 (GMT)
Message-ID: <fbe9372f-cdc5-42eb-8a14-4b9448d3cd47@linux.ibm.com>
Date: Wed, 23 Dec 2026 14:50:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 13/23] target/ppc: Enable byte comparison and parity on
 e5500 and e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-14-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-14-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX9UbMjmVIKlGJ
 xEVpsjLUz/2tNEMnNynVAavaNCRiIzJgavnHbK6EowoXPlQHAR/l+APkcs1spJMgtfnCvViumLd
 I/sQgo7WRnwT2Cp6YdLmpQo8I7mKmzEZzePhxTIQJcS6oMm3iQ8sIHb0Y44q3g9YDpV0/mnejAO
 hLNkbCNu0HA5jvh3GgJsfNBx0bG7ZJivw9su1lgUsheBzCaPt1arxSQyRZNuLZXYnzq4JAwZux4
 hkkf/JHai+Hi36yCrFSKoTPJKHUcbT6ySrJJAfxEY+8SESCB8MUzahYSE9AaGO98MlgFhemC4jK
 /SnpcjnxKOHP7V9ecyXkSV07RsEmBMQIcOpOoee8h+ESXz+MZv5cBg19IRNLU6ZiZVXI9Bl2PY0
 qR2A+xzzsvWURGoMjkDNAef4KYBwtWe22AZIifAUQAEiCf2LXb58yuERAT7PkR62DHSvN2iMhfv
 3afw/0XsEd1xf7uu8ww==
X-Proofpoint-ORIG-GUID: i5wcRlo1d5U8cjXllLBlWkd1dAE8B1uH
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2b925a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=L7StFHiv6gssJWa-Jv0A:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2DBZW4BtjGPO
 OtNbJHbXVqjz3F+efCr7Voza73LZTCSFqb8XQ6myBAj6ZqjI9JFHA9FY3IQQT2+ZHTSM3F0Imm3
 XchIW6B5Ys9Uh017193fEUgE2pAl2Qw=
X-Proofpoint-GUID: ZkX1ulDQ0VI5rFViUVs6__pgeWaUkVUH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033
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
> The e5500 and e6500 implement cmpb, prtyw and prtyd, as listed in
> table 3-7 of their reference manuals.
>
> Enable only the integer instruction feature flag on these cores.
> The e500mc explicitly excludes cmpb and prtyw in table 3-1, so keep
> this feature disabled there. Unsupported floating-point
> instructions and extended FPSCR access remain disabled.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 3.1.1
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 3.1.1 and 3.4.3.1.3
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 3.1.1 and 3.4.3.1.3
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v2)
>
> Changes in v2:
> - Enable the shared ISA 2.05 integer flag on e5500 and e6500
>
>   target/ppc/cpu_init.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 5fff6d8199..ffd4930cb5 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -3216,7 +3216,7 @@ POWERPC_FAMILY(e5500)(ObjectClass *oc, const void *data)
>                          PPC_MEM_TLBSYNC | PPC_TLBIVAX | PPC_MEM_SYNC |
>                          PPC_64B | PPC_POPCNTB | PPC_POPCNTWD;
>       pcc->insns_flags2 = PPC2_BOOKE206 | PPC2_PRCNTL | PPC2_PERM_ISA206 |
> -                        PPC2_FP_CVT_S64;
> +                        PPC2_FP_CVT_S64 | PPC2_INT_ISA205;
>       pcc->msr_mask = (1ull << MSR_CM) |
>                       (1ull << MSR_GS) |
>                       (1ull << MSR_UCLE) |
> @@ -3265,7 +3265,8 @@ POWERPC_FAMILY(e6500)(ObjectClass *oc, const void *data)
>                          PPC_MEM_TLBSYNC | PPC_TLBIVAX | PPC_MEM_SYNC |
>                          PPC_64B | PPC_POPCNTB | PPC_POPCNTWD | PPC_ALTIVEC;
>       pcc->insns_flags2 = PPC2_BOOKE206 | PPC2_PRCNTL | PPC2_PERM_ISA206 |
> -                        PPC2_FP_CVT_S64 | PPC2_ATOMIC_ISA206;
> +                        PPC2_FP_CVT_S64 | PPC2_ATOMIC_ISA206 |
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
> +                        PPC2_INT_ISA205;
>       pcc->msr_mask = (1ull << MSR_CM) |
>                       (1ull << MSR_GS) |
>                       (1ull << MSR_UCLE) |

