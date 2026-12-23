Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967D3606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WYLwukg7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIPB-0005tp-Ny; Wed, 23 Dec 2026 04:13:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgIP9-0005tZ-W9; Wed, 23 Dec 2026 04:13:04 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgIP7-0005T4-T2; Wed, 23 Dec 2026 04:13:03 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN80VUO2925958; Wed, 23 Dec 2026 09:12:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=4PT5U6
 sSNvRKYPndVZYCRNBcXQJbUnHLmnVDcJ/IdEc=; b=WYLwukg7qrZIpqfZPfMt/5
 ZmDEP4QcjC6gFRa03mzr4GO/1m8UxN8X3ceXgNJXQHXo6f1WGDqpDFupLCLB+PL6
 wKxBYGp0/h4LkzQOQMx+qSHNitikgPdOLN33xff/PeQKdlxVbpDjoCR4Y1A19Yrk
 4EvHuL/TE42SCgMMYZaF8c/TZsviisXdHECr45AYEYfLfuYt+yllzfg/z9Yi2mLR
 Tft0bRUBWdthjRSCAssODBho3r6Cc6tjSeQtLEJ18/6uXMSm7lOe5u9HJ6DNu/vL
 UTm7xGSkQ1Dn8p0UatCI7w5A/C3DawWyrLjJAz1Pw9D08D7nT9WLm5Dvit4gK7sA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefnu4v-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 09:12:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7nc8J1247315; Wed, 23 Dec 2026 09:12:58 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvkxy5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 09:12:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN9CuL720775490
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 09:12:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C58045805F;
 Wed, 23 Dec 2026 09:12:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A121C5805C;
 Wed, 23 Dec 2026 09:12:53 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 09:12:53 +0000 (GMT)
Message-ID: <5715b0d6-9d78-48c5-9a60-7a2a739e99bd@linux.ibm.com>
Date: Wed, 23 Dec 2026 14:42:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 11/23] target/ppc: Register IVOR42 on e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-12-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-12-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b909b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=VpFKcfmupFCcCVvGH2MA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: edYipmHJf1RJzeWCLwymmrGhtLmWRcXP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3a6Rtg5LVddu
 RqskN8F5B3iIWrhsC4WBi3N30l+TfrrfR6ynJKYWc4QyRCrFGwehUw9uFS2p1tYRcQ8L6NlsITr
 nI8wCXGahG9TK7GredM642RJ4wA22mEfJxupx5aZPj51hNQejd11cQGyfnk5mQsxbpNJzTracXZ
 JO8VPYL9hLkkdBRVHoxZQ1xexlpOKkbOuz0lNrOMxhT5CWPRdu8K4Uk8wKGtxwzKR/tlBMpckVd
 VWXqZFo6DGMYaXtUWEFdt/LTtKP7DCG/ezczDlrI+3Je7osZLyiRJ4d7zI8sOEnnF0GRZmXdp2Y
 lI0BlvVpbZf4PysQFnJz79szHA0HeulyTn/rd6TWXfjfSp8Fc9tf5E1u03Nfg8byV4LY0z+Rzol
 6SteN/9ZAfdWNXxuORYSSPUSpwDNuBo9lZt25S1kyCGBoLnMGevdBJ4ASQS3OO3NA2lH6Y6hdBb
 UvzrfgLTu40TkLWSXKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXxLsSMnwTK87j
 4h4uIo9pV0nQROH52JcUhcky9YK/iBmMJbUasczJPUH/+WeX6nIyptqToQvj9YQoC1jeZGBV+TK
 GhuI7e239FD+Y2gG/Xzp3urcN3MvTq4=
X-Proofpoint-GUID: d3kIZr0x2y_f1H-WdaY9oODH5YIo485d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033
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
> The e6500 core manual defines IVOR42 as the LRAT error interrupt
> offset register. U-Boot programs it during interrupt setup, but
> currently the QEMU e6500 IVOR mask excludes bit 42.
>
> Include IVOR42 in the mask so the existing BookE SPR registration
> exposes its offset. This permits the register accesses without
> implementing LRAT translation or LRAT exception delivery.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference: E6500RM (Rev.0), section 2.9.5 and 4.9.22
> https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> Changes in v3:
> - Drop the redudent 'currently' in the commit message
>
>   target/ppc/cpu_init.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index cc702d7c7d..224e1ff77b 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2824,7 +2824,7 @@ static void init_proc_e500(CPUPPCState *env, int version)
>           ivor_mask = 0x000003FE0000FFFFULL;
>           break;
>       case fsl_e6500:
> -        ivor_mask = 0x000003FF0000FFFFULL;
> +        ivor_mask = 0x000007FF0000FFFFULL;
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           break;
>       }
>       register_BookE_sprs(env, ivor_mask);

