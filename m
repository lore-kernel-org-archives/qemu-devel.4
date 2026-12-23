Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A87606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Joly9t6C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgKfd-0006ho-PW; Wed, 23 Dec 2026 06:38:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgKfc-0006hZ-GL; Wed, 23 Dec 2026 06:38:12 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgKfa-0003lD-TH; Wed, 23 Dec 2026 06:38:12 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN80M6k2941627; Wed, 23 Dec 2026 11:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BVCbLg
 7JYKoD0zedDWzgytWvjZZwQnRcf8lYXF+NQek=; b=Joly9t6CVa2Rhd3KnKLbaT
 4pCLUvabjElcff7IZiizXvHkbIiGks4PuX6g5zAX7YHwTBvQAfjybYm7vikLVmjA
 Oys8KqBxjVoL2FtZbtjPBtq1isIjc/TS6rJAIQKXaQWMFdsjP2AOYU99p6EDbi+j
 VbGA/3DzRA19C9uVy6n2xUQ9t/sCJnJaBaJm62byfA8CIjsQL26RUUe107TWzhUG
 XAeztqwzYP121nlx1S2sWvaYpBdk7G1afTgY3x2R0Z30CfPVETjXpSDj+UdM7zcD
 K4TiOhpDBI3jzKhdlr5hqUWEntMWZ1MBTOHN+QiR7X/OD3JBYVjT/AKyUFsJ4Rew
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkhphh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 11:38:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7nYpt3105464; Wed, 23 Dec 2026 11:38:08 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh46rj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 11:38:08 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNBbCwd16712246
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 11:37:12 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5BFF45805D;
 Wed, 23 Dec 2026 11:38:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6516158066;
 Wed, 23 Dec 2026 11:38:04 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 11:38:04 +0000 (GMT)
Message-ID: <1965e45e-28b1-4aef-9b2d-e2db9fe36d11@linux.ibm.com>
Date: Wed, 23 Dec 2026 17:08:02 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/23] target/ppc: Complete MMU configuration for e500
 family cores
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-20-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-20-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 1rXe70FqpL5fVqp8utY5yEz4gla95VjS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX+OTHkUxCR1jw
 XGfqoU+VJ6eXOMKGmjF5m2m8X7+xgWZwLtShBybxcuT3EH8evfJslUE+/nN/rMqERUpll2wgNu1
 WjmggnnnOl3I/1phKRGHPyQIS+yCXUU=
X-Proofpoint-ORIG-GUID: hD1EYexWIY-_wkQpl_IUZTkdkJ4uuniz
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2bb2a1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=V75niRZlR_D6RkZwjrcA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX8vgTeEpVnBxV
 ez00my89/nmx8S3CjmK0x3KIcUQfmMYWsPqcTBA3uxCOQ+ZECOX4Udz5j8E0Fbwtq7ElsD75FAt
 VYSnyOnpWFHqZizs7Plw/eIHSOElt4dCXjRij9AQ+OQmNBe0RHRMznN6Cmpxbn5oOOv1aLxIm1k
 nXkZvv1XBRjgJzcaHIK2QiZBCTem5iV5orOWEZED0tP/q6HZ0omvK0TFXM3q+8/bQaIwdqWUEgP
 RT1cSbD6gfU5gdtGFF5DlKkGy4WLLfA8Z2Ep34m3kTYCjAJmNr9mIqN/c64kXFoW6EPjwtHI+xG
 Z8t8DbEuiKCpaZV08uscQ60cg12PKAJBLO7BjkP6gGGN0lRKCtI6ZyRaBqY52tPRmeF3/qNv5HI
 Y9yZzLVgkI00bajxNaqgdYxp3qvHA/CyLsgQB4wHBQnm30clRzbIyNpRtiDHz7Crzj+wc7whET8
 txqfxedbgmNB6OxwowA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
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
> Add the missing MMUCFG register initialization for the e500v1, e500v2,
> e500mc and e5500 models.
>
> For e500v1/v2, use 0x000019c4 from the field definitions in the PowerPC
> e500 Core Family Reference Manual, revision 1, section 2.12.3. For
> e500mc and e5500, use the shared 0x064809c4 configuration, which
> matches the e500mc Core Reference Manual, revision 3, section 2.16.4,
> and e5500RM revision 4, section 2.16.4.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu_init.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 945754e9a4..72a46d72fd 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2852,15 +2852,22 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       env->nb_ways = 2;
>       switch (version) {
>       case fsl_e500v1:
> +        mmucfg = MMUCFG_MAVN_V1 | MMUCFG_NTLBS(2) |
> +                 MMUCFG_NPIDS(3) | MMUCFG_PIDSIZE(8);
>           tlbncfg[0] = register_tlbncfg(2, 1, 1, 0, 256);
>           tlbncfg[1] = register_tlbncfg(16, 1, 9, TLBnCFG_AVAIL | TLBnCFG_IPROT, 16);
>           break;
>       case fsl_e500v2:
> +        mmucfg = MMUCFG_MAVN_V1 | MMUCFG_NTLBS(2) |
> +                 MMUCFG_NPIDS(3) | MMUCFG_PIDSIZE(8);
>           tlbncfg[0] = register_tlbncfg(4, 1, 1, 0, 512);
>           tlbncfg[1] = register_tlbncfg(16, 1, 12, TLBnCFG_AVAIL | TLBnCFG_IPROT, 16);
>           break;
>       case fsl_e500mc:
>       case fsl_e5500:
> +        mmucfg = MMUCFG_MAVN_V1 | MMUCFG_NTLBS(2) |
> +                 MMUCFG_NPIDS(1) | MMUCFG_PIDSIZE(8) |
> +                 MMUCFG_RASIZE(36) | MMUCFG_LPIDSIZE(6);
>           tlbncfg[0] = register_tlbncfg(4, 1, 1, 0, 512);
>           tlbncfg[1] = register_tlbncfg(64, 1, 12, TLBnCFG_AVAIL | TLBnCFG_IPROT, 64);
>           break;

