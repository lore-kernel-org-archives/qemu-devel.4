Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDBD606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ajxia7py
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfyuI-0007q2-4u; Tue, 22 Dec 2026 07:23:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfyuF-0007oz-MN; Tue, 22 Dec 2026 07:23:51 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfyuD-0003Eo-S0; Tue, 22 Dec 2026 07:23:51 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UWXe064492; Tue, 22 Dec 2026 12:23:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2qoBai
 tyFTq6awOrPPlIli24fygf5N6uNZHuLNqwrIE=; b=ajxia7pyhQFPGRMek3XiBb
 a9BSvktvOSfzfa9iUB1m7V5L9zDBvuZfD6lgMupLfGJ+iAFHEVVAtVkFq1xYu0Dk
 +73DrW2hX6mHhFkb0RVNRPWthrteR//0eVVrvrSsFtGsyOAVKSftIA0dikgZoLwz
 KzJVivL7Dr44wpQjzA8G3WMStgW2PTmxkbD17C1qaamqbuCUYqDndYK9yb+mqcSy
 93cse1XaWHfGkKc1jlqu3XZpwemO9dOIhvHEWWzm9lkM2J3bZs7/vTJg68LLWxwP
 ajoghm1vtBiaEblm2lq85OsCYJMjSh6REleMqtH/R10Vgxr3RRoIxR97aG/V69xQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefj50m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:23:47 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JMD31673012; Tue, 22 Dec 2026 12:23:46 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh0kfc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:23:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMCNjS722938330
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 12:23:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1531D5805D;
 Tue, 22 Dec 2026 12:23:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3A6D458059;
 Tue, 22 Dec 2026 12:23:42 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 12:23:41 +0000 (GMT)
Message-ID: <f822d9f4-e3e7-40a0-9c89-28ec5d545153@linux.ibm.com>
Date: Tue, 22 Dec 2026 17:53:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/23] target/ppc: Complete e500mc and e5500 L1 cache
 configuration
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-5-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-5-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a6bd3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=uxLY_nlSgWprTCiZyooA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: lCcPIWsZK_EohEdplGFgAihtcg2kwt7v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfXy+M4tsE6yYZQ
 6oR7WM/kC6OAyzzXiLGIOb5u3j50X8snpLq16Tc5Icy2lf1GO8xROzoIN4mLCoQrIwUlpMt4YLb
 wgrHvU/C64LvmkhIDoVyPmjRHB5RP/i65r7crh+494/cXuAaMMO3UBfn010ca8VpxQdqzFOZ5zl
 w6rfRqpC+1YlRhG3NJ0lOZ7PD8dYSYwqXOt/kFqyo1iwUilAnigj5m5bcdVCRe4AJzDLEN3sGFd
 THnY4GVHkICYCXoeEJ608FejRzZnzv1Rgg2wZRtQdpREQg9O3pHHKu9gQFcC3cnIGiSsusTQKrB
 E7TrbElivy8AEwKKIrde9PS9lstgXQSEQr2rI4MPSj7Vs2t14pmfeDZw3t/c3O1LNWkM/TfYsJ+
 wHIVKb3DeCkeSzYFo4e+FkaJ177hzfCCmM8N+xrUYRdEhwxnWPeNP+HjMo7Ir1p2z8dCHEKCWGH
 tSxPDdGMpTVSRQKgetg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfX6eIPtQvPjLIE
 4oR2lZ0keWjq7HB7UPPzsipUEAhoVucB4IhfQkPRZ02wcGPJajeoSBcmYeyo6yvGl3VvKMX+rAO
 hqAqxjlLktSZ0TgItieUShNk9mUqSjA=
X-Proofpoint-GUID: ReJTva6ouF5oK2FsrcbJgSanet5SjyDl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220031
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
> The e500mc and e5500 manuals specify pseudo-LRU replacement, cache
> locking and parity detection for both L1 caches. The reset values
> describe the block size, associativity and capacity, but leave
> CREPL/ICREPL, CLA/ICLA and CPA/ICPA clear.
>
> Set those fields to their documented values so both L1CFG0 and
> L1CFG1 reset to 0x00B83820, including the shared eight-way, 32 KiB
> cache geometry.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 2.14.4 and 2.14.5
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 2.14.4 and 2.14.5
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
>
> (no changes since v1)
>
>   target/ppc/cpu_init.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 2de2684c69..5549728ec2 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2886,8 +2886,9 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       case fsl_e5500:
>           env->dcache_line_size = 64;
>           env->icache_line_size = 64;
> -        l1cfg0 |= 0x00800000; /* 64 byte cache block size */
> -        l1cfg1 |= 0x00800000; /* 64 byte cache block size */
> +        /* 64 byte blocks, pseudo-LRU replacement, cache locking and parity */
> +        l1cfg0 |= 0x00B80000;
> +        l1cfg1 |= 0x00B80000;
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           break;
>       case fsl_e6500:
>           env->dcache_line_size = 32;

