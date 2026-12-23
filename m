Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E614606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Dh5AxPYj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgLCC-0006PY-Kw; Wed, 23 Dec 2026 07:11:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgLCA-0006Ok-Mu; Wed, 23 Dec 2026 07:11:50 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgLC9-0000FT-3X; Wed, 23 Dec 2026 07:11:50 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC4T5A3620726; Wed, 23 Dec 2026 12:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=JAPl6l
 xr8Y5I0eta1gD7r708ln9rZNr89Hplfa9DzYU=; b=Dh5AxPYjw9krkFFVARG4Ip
 lzdREUi5DZnHdsz+EcLd4AJJONYrmEDwc301uEonySAeeYOwaP0j0roAlbIQsOpT
 tzx496R6uvJoyKQIU+oI3zwfS6cstpVMRaiGnDRnONS6zY+kPLus5x1lhLc0MC7X
 T5vXJMqVanAXw5aOveK6a/10kLy9OhHTEDD/R9SnLMFpStzkBEDLrd3OxWfzqTEl
 Arz1jfBCq2QlAZ3maaA71FMlIvAqrgpmg4D1ZxIFLB3Uy99Kws+44GU2iiV3+OB6
 CnlMbC+M2b4OxThLhf31nireJw5SsIBM8Yv8QmBK74ouNWLZcrV3OujSJ5P2odDA
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5a5bq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:11:46 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC5QsN1149359; Wed, 23 Dec 2026 12:11:45 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vhpdx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:11:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNCBiPh19399410
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 12:11:44 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 454AB58054;
 Wed, 23 Dec 2026 12:11:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6D2865805A;
 Wed, 23 Dec 2026 12:11:41 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 12:11:41 +0000 (GMT)
Message-ID: <eb704160-03ae-4f43-8bb0-6d5415c9afe6@linux.ibm.com>
Date: Wed, 23 Dec 2026 17:41:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 22/23] target/ppc: Keep embedded processor control
 within 32 bits
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-23-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-23-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX1WJfEqYWrUcc
 970lPzDnnkRdQfYpyX2BDETT/ZPLXSgRQDktL0fS6KrU0HWbHDSeIXioKP1yeUl36ybBZ6OYy8V
 KoNWHZGLbqGqLyWMAy6X9Cpoa9SMdGQ=
X-Proofpoint-GUID: GeYkn58HPVFEViBnN_cM8Li95MCuejwW
X-Proofpoint-ORIG-GUID: NK9dF32Gt51OUql74Y-YPwBmBag4ZnJU
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2bba83 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=WImMMITYDcDc6HaZJJMA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfXzwUHe2WnTOJg
 SkV3IhL7fXnPp84NPQzdkvAhDGa4szXxzjs84FKWmtfG0ww7r7zCwfIIpauoqq7TE8UU5LJX2hi
 0DYBQotAjQmNO2OPR8URpfIL3tS+L5V6rYZxIJruXzDdrpFOB2dAmC8qUj/gkBOX//NUHoLJaz9
 iYYjOtusr4tFHZ83fPNbkUPQ0i5ESiJrnSKwFBWmiM3WYKpoZ3/R2/2fdwUlFfmfipRt1OpUAP5
 Yb3FbkVsjZjDw+6R6h7GlXGgEq8Ce8bAU75cgDQmc2ONFL9yLAEggF/bwOmI/0pkDMsPCdQ0Cv+
 Q15GYW4ncpE1sxaKE7zBgcgRnzY3YuUni2nvRZWeHLycrPvBPka6w6CBtJZ/gYVSLQX3dueNjIs
 WF9eIGfJZPBN0EWtcwRZnSbsivIcRAfWLJY9nCwaaTgwk+COqtGmxfmRx5jwfA+DVMEVzhFx5AG
 0qBVvTa5a2MNl8zFI/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230045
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
> EPCR is a 32-bit register documented in EREF section 4.6.3.
>
> Fixes: b81ccf8ae7f1 ("PPC: Add e5500 CPU target")
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu_init.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index b522702e2e..a2da7c509d 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -3030,7 +3030,7 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       if ((version == fsl_e5500) || (version == fsl_e6500)) {
>           spr_register(env, SPR_BOOKE_EPCR, "EPCR",
>                        SPR_NOACCESS, SPR_NOACCESS,
> -                     &spr_read_generic, &spr_write_generic,
> +                     &spr_read_generic, &spr_write_generic32,
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>                        0x00000000);
>           spr_register(env, SPR_BOOKE_MAS7_MAS3, "MAS7_MAS3",
>                        SPR_NOACCESS, SPR_NOACCESS,

