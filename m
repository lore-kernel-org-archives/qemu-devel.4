Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364E3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bgliNCgA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfynL-0005xO-Ae; Tue, 22 Dec 2026 07:16:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfynF-0005uP-Hu; Tue, 22 Dec 2026 07:16:37 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfynD-0008QO-PO; Tue, 22 Dec 2026 07:16:37 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UR9K3011174; Tue, 22 Dec 2026 12:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=kAhVdB
 Oe+tELg7NFyHaXAkg0xIh6zgHaO4udEFhGUxE=; b=bgliNCgArhThbOmtF29T+H
 gNIGRXUicPgRij/VHhFlWnbF0+gdNwdTFNzAZKSYA2ckhN/tEHDnBTYQUUE30Kjh
 m0Nj/5woHjryMvPBG3CmHBYZdU80J9WJcB3Gd3LMUbBLFwCy2qx2Kp327C5ewzYi
 IqOehoBWwT37X2aSiRQp7z1Vc7pbHPIpC6eIQLqJahO3MQMw1u1qaA6u5S4l5meS
 43zMRxG+VYxURdkjUJpoX1JIeKLCHHl6/AvQXWKdS6onQV2CWOWpZQfvYdM+e4TP
 e/AesyXfrSBncwUFj9cX6ddKi7ikNY7xZsE1En/KKW5TA2dohoZNKqW2WmmVJNSw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sftxg8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:16:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JRZa3624142; Tue, 22 Dec 2026 12:16:31 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0f2s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 12:16:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMCGUtc721446
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 12:16:30 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 15AFD58057;
 Tue, 22 Dec 2026 12:16:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C2E45805D;
 Tue, 22 Dec 2026 12:16:27 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 12:16:26 +0000 (GMT)
Message-ID: <b4334f38-bfa8-4909-85e2-ca12f71a0955@linux.ibm.com>
Date: Tue, 22 Dec 2026 17:46:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/23] target/ppc: Correct the e500mc and e5500 cache
 block size fields
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-4-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-4-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: yt8tWyeMzYvkdMB1hSahbjOF8IdLH7NJ
X-Proofpoint-GUID: nkaFVV6hPoyrTv_36E0r5c4YV3GW2TH3
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a6a20 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=8AirrxEcAAAA:8
 a=69wJf7TsAAAA:8 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=QujOMN8636i2521GLtIA:9
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfX4O0Z7bQHRxue
 uV5JImgwX/1Ktg4lTryFc1iS2gcT+16gX0vLL7A/r9beOfefeKzf2f5Fgazc+vt2au7kPUUGgUe
 RdNJCFvRX7SgQx0C+NMH7HkY45bTYfE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfXxmk7CkKX+feO
 LqC0Lb3t38ZXMV1iVks7T8h+noPXDEmAbhJ7kMGfR78T4Yz2SmLWFC4Hlm/LKYhnvBJskU+k9ee
 FJvPNcf/BpwVvbbCbH+J4a1UT/AKeLqq0Ztb2IvxD2dQ2mV8R+616krGUPgaQbpW+ZIeIsJy9pu
 FI1BcbponJyvZLkuyYjZY3zctGv9ux/shpP0wyMNXm2C+sLCl+GeAP9wgYlFRzn0SJIRQ19v1Hb
 WUn9R9DQxDMB25p8DOnTRi4NpXdIAxOeZntdQJPv24JG2GquDvwk9CDnzBCqC4wzmbZNEvgtSSW
 m848VkHb05pW2YorPg+XLACA5RIMihmC4pC0d8grfAkd+7qESI2dseLc8Xcq2FuvtYH0Ou3NMby
 QyqiJdXoToCdaT72TVB7RtAmLrGd2jak/P5TuhaIBepC8ZGYpeHn/WizYf6tFn0HbR3SFQQaF6f
 NQBGldgffUO1seNOEuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220031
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
> The L1 configuration registers encode a 64-byte cache block with
> CBSIZE=1. The models instead set CBSIZE=2, advertising 128 bytes
> despite using 64 bytes for cache operations.
>
> Use the correct field value for both caches.
>
> Fixes: a496e8eeba51 ("PPC: E500: Populate L1CFG0 SPR")
> Fixes: d2ea2bf740c5 ("PPC: Add L1CFG1 SPR emulation")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), sections 2.14.4 and 2.14.5
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), sections 2.14.4 and 2.14.5
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
>
> (no changes since v1)
>
>   target/ppc/cpu_init.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 9731bc0bfa..2de2684c69 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2886,8 +2886,8 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       case fsl_e5500:
>           env->dcache_line_size = 64;
>           env->icache_line_size = 64;
> -        l1cfg0 |= 0x1000000; /* 64 byte cache block size */
> -        l1cfg1 |= 0x1000000; /* 64 byte cache block size */
> +        l1cfg0 |= 0x00800000; /* 64 byte cache block size */
> +        l1cfg1 |= 0x00800000; /* 64 byte cache block size */
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           break;
>       case fsl_e6500:
>           env->dcache_line_size = 32;

