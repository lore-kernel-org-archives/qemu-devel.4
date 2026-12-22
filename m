Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B354C606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BXryULUj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfx7U-0002Qe-10; Tue, 22 Dec 2026 05:29:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfx7J-0002Pu-TI; Tue, 22 Dec 2026 05:29:14 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfx7H-00074R-Jw; Tue, 22 Dec 2026 05:29:13 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UJkB094031; Tue, 22 Dec 2026 10:29:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=P1fzLn
 7aNVLAGzBsUZtK1iS+5vPQnuX7/IbYMXpBudU=; b=BXryULUjgw2e0PBQSz4sZV
 x2Z/IVrJDQ4Huh/i3c+Z0QrnyTETn7KtiI5eeQ1ns6ZRd8HgarlGuWXoelYT0dgB
 HzGAzyRMDRaR1IUzadf1q7mFOkocuyiNsc8LHXVYO5Dp/v0iTDX6b1OX3+dqdzlq
 62Cc0ZZOipGZbF4kmOsWritQRSAFegibxkOEJRM4HvXBin7PuxW0tE5eR43oiCOn
 5DuFy3CwXd2osWBXawhA17emc4ktCmXaSXb/IUVy7rGIst4yY894/H0wXihStZie
 Bq2rXmOUYBBMrCmfr6GbtY9BDG1776QoxExncRK7ztxoSzxIQ9UDccelQ8P7O31Q
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkd945-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:29:09 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JKja4005156; Tue, 22 Dec 2026 10:29:09 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgd3m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:29:09 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMASCS714942944
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 10:28:12 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BFB1458057;
 Tue, 22 Dec 2026 10:29:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 03A4E58059;
 Tue, 22 Dec 2026 10:29:04 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 10:29:03 +0000 (GMT)
Message-ID: <cdebce60-e47a-4e49-8534-374af9294a36@linux.ibm.com>
Date: Tue, 22 Dec 2026 15:59:02 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/23] target/ppc: Correct the MAS5 SPR number
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-3-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-3-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 4zUavxz3vwX9C2ZkgIz1XGxqy3QhaFIJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX8WrkB3QbnNot
 kE/6NQeO8Seh6X9XpdLFlyP97uDEYTk47sMYEadf5bb/EVD32Hze5gsKQLYlYrM7hv49HY5nSbz
 uLeqmQAZ64xuFTF9NQ2nMNUYDSI7iuA=
X-Proofpoint-ORIG-GUID: Z6PaATUyOP0fCSOyF3dOr8hX1bvHJy0g
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a50f5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=8AirrxEcAAAA:8
 a=69wJf7TsAAAA:8 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=YZDf0AviQa6y6jaLkK8A:9
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX2ZgPtvIBtin6
 5WgyHGFEJzO+BrSjXsLIZleo+Z13hJ8b82d9iyaIcBs2h27Z6i2pzjvzMsLf67CSbQGAIfnHauH
 BEmJgSLvWhZcbwYbzze5pAGTxWm6YZS6VhUUGlC57SCmOgrSgvkgowlTM06MKuFILMX+92MnSff
 nzP5eX5iJrXh7C0bhTeNVLt0FMkObFq3V07T7R0wFGHs7ukqOuigF84B7tZggf3OURFCJK3OSrA
 XiOb3RW9EiGLUn3cDkZ6rfZ4LJCOknavJPXClpaS2eK7nGzdc1X2pa9brzk8z5+3kG/kubFa7cD
 +FMVXmosUa8y+Nf2PeBLJxxTEmyoGfDIF7W098GfW3xy+gTEO3MUxz2NO8s/SA3UIrfuJrePCUo
 wlIaAC0HVm5ITc2s7aKnwUZLWQL3k2jY0i8nVOYH8W2WSwOB2mFnhGngZSUM7G8L474yfCiQrSu
 kZsF1arHsRmhRc7zGMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220023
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
> The e500mc, e5500 and e6500 core manuals define MAS5 as SPR 339
> (0x153), but the existing definition assigns it number 629 (0x275).
> Correct the number and place the definition in its numeric group.
>
> While we are here, adjust the order of SPR_HEIR so that it is
> inserted in ascending order.
>
> Fixes: 80d11f4467c4 ("Add definitions for Freescale PowerPC implementations")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
> Reference: EREF_RM (Rev.1), section 4.2.2 and 4.12.10.6
> https://www.nxp.com/webapp/Download?colCode=EREF_RM
>
> (no changes since v1)
>
>   target/ppc/cpu.h | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 0f44096bad..0cbc55c470 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -1928,8 +1928,9 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_HMER              (0x150)
>   #define SPR_HMEER             (0x151)
>   #define SPR_PCR               (0x152)
> -#define SPR_HEIR              (0x153)
>   #define SPR_BOOKE_LPIDR       (0x152)
> +#define SPR_HEIR              (0x153)
> +#define SPR_BOOKE_MAS5        (0x153)
>   #define SPR_BOOKE_TCR         (0x154)
>   #define SPR_PPE42_TCR         (0x154)
>   #define SPR_BOOKE_TLB0PS      (0x158)
> @@ -2044,7 +2045,6 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_BOOKE_MAS2        (0x272)
>   #define SPR_BOOKE_MAS3        (0x273)
>   #define SPR_BOOKE_MAS4        (0x274)
> -#define SPR_BOOKE_MAS5        (0x275)
>   #define SPR_BOOKE_MAS6        (0x276)
>   #define SPR_BOOKE_PID1        (0x279)
>   #define SPR_BOOKE_PID2        (0x27A)

