Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D500606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PVWy7XeA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwfm-0003pR-0s; Tue, 22 Dec 2026 05:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfwfi-0003pG-04; Tue, 22 Dec 2026 05:00:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfwfg-0001k8-8g; Tue, 22 Dec 2026 05:00:41 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9Unh0094761; Tue, 22 Dec 2026 10:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=DuHf+3
 t2UOqGj/YMwaW/8gW4fJ0JhF6tor0QdEKUinA=; b=PVWy7XeA8XB/1nW/Jii+qN
 By/yZTmPlspZcOGxdfakzsJogrHTxlaXCE4YZyRgbIoFgkNdmIhQydwrGkOZsYMC
 P/R2CU+P6B/RPLritoP4/RoViH7rHaSrhUEqd6LtBMLe3xWTDBSv7j4qa3CO0SOd
 B5JcZIA1HJhhY1FqCNYothEUiITc2jkyF3D6A3H7GElFEL5RKZwIYlLAQTf+SlOi
 fZuDOE23CX1KFx19WHByQ4DAHiE0AemJ3PSLHU6XaKxGnaLRJ3us5gqFUmgmN6co
 RQ0u2abdbiE44c4+ZAjEcJSg9eQ+COs3rbht1Pnd15Y8WGnMbtRhkCL7qLsQpUXA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkd62v-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:00:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JYw34005291; Tue, 22 Dec 2026 10:00:35 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgaef-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 10:00:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMA0Xwr52756960
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 10:00:34 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BD66158062;
 Tue, 22 Dec 2026 10:00:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0370C58063;
 Tue, 22 Dec 2026 10:00:31 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 10:00:30 +0000 (GMT)
Message-ID: <45bf69ea-122c-4a80-8f7e-7a4e7c6c5d28@linux.ibm.com>
Date: Tue, 22 Dec 2026 15:30:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/23] target/ppc: Correct PIR write access on e500
 cores
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-2-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-2-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: rm_lntWh2cwNlVXO-BIFa6AMDZer3yjB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX7cSaTgowhvRQ
 uQk6YbQgrr00XXug3GeJt2pDqmTaBXNPDMJvM9Z0xD9K97ba1lE/2C0saL93460bhML/P/uVrX4
 jaBPtXYPXMOlTSQC6y59Re59LbFal3M=
X-Proofpoint-ORIG-GUID: p4FfM8LxqjU3rqvPicTNEWEuIDhIOVa9
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a4a44 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=8AirrxEcAAAA:8
 a=69wJf7TsAAAA:8 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=p2kpcAp12K8uLpzN6pQA:9
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX+280R/0W7L86
 eUf2lRINaOe0/dgz6pTtAViqbP2AuUMLaru1hzYfoTvLwOH391BblaDpbDrbLqu32SybBryjZcJ
 gUUYWMCjJ7CEeNcNRrhYDn+sksSy3rIvIX1wjGilEAEoPsITDPhrYFz5WkhDJ1Ys/eMOjXmRkEE
 FHNeSSgAKcvCr/v4eGWQ4wAuNUvGY7AE7pGc18u9yBLyprRvHSmmzqpZQjQ0jlvMnTOOmeKrB6L
 pi5nxQxMATZRdKS+zfQjCRGzMiSobr+VG1WImq9aPwXyTnHlEaZGehogecgeY2SViol9BtTD0tq
 R7XD/J2vamuuWRy1IzQQsBHtU1KaUl0QPE9pJD2clbxunD4vZgR5XFPO5oJeuODwT8d5sy3e46U
 ejk6L+43RQxLKZ81OmdSBvB/GIOv8ye4z/n3CqWxzgM4kXpznsXm3W5jP01IVrzu5Qsm3sFYPGb
 fOhYYptV6la5A54ndfw==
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
> The BookE PIR registration reuses the classic PowerPC 604 write
> callback, which writes SPR 1023 and masks the value to four bits.
> BookE PIR is SPR 286; on e500, SPR 1023 is SVR, so a PIR write can
> corrupt SVR while leaving PIR unchanged.
>
> The e500v1/e500v2 manual defines PIR as read-only. The e500mc, e5500
> and e6500 manuals allow hypervisor software to write PIR after reset.
> Reject writes on e500v1/e500v2 and use the generic 32-bit SPR write
> callback on the other three cores to update the correct register
> without the four-bit restriction.
>
> Fixes: 76a66253e5e4 ("Great PowerPC emulation code resynchronisation and improvments")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500CORERM (Rev.1), section 2.5.2
>    https://www.nxp.com/docs/en/reference-manual/E500CORERM.pdf
> - E500MCRM (Rev.3), section 2.9.7
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 2.9.7
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 2.9.8
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
Hi Bin,
Thanks for attaching the reference URLs, does help with review a lot.

For e500 cores, I do see the table 2-1 in manual mention PIR as read only.
And for the other ones, I do see Guest supervisor (OS).
With that,

Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>

>
> (no changes since v1)
>
>   target/ppc/cpu_init.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 7f3036d903..9731bc0bfa 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2837,7 +2837,9 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       /* Processor identification */
>       spr_register(env, SPR_BOOKE_PIR, "PIR",
>                    SPR_NOACCESS, SPR_NOACCESS,
> -                 &spr_read_generic, &spr_write_pir,
> +                 &spr_read_generic,
> +                 (version == fsl_e500v1 || version == fsl_e500v2) ?
> +                     SPR_NOACCESS : &spr_write_generic32,
>                    0x00000000);
>   
>       spr_register(env, SPR_BOOKE_SPEFSCR, "SPEFSCR",

