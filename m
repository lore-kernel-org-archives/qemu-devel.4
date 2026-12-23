Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C59606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WpLeSR2E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgL7h-0004ua-VL; Wed, 23 Dec 2026 07:07:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgL7d-0004tf-9T; Wed, 23 Dec 2026 07:07:09 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgL7Z-0005Uw-MX; Wed, 23 Dec 2026 07:07:07 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC4MiG3620420; Wed, 23 Dec 2026 12:07:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=a7kGv4
 wCbID9XmQ9sAV9Vm3H2u805KbLozP5HUHxBzc=; b=WpLeSR2EfMS86t85ERu7Bl
 aL33hOQACJk33GfpU74bePaOTNI4p2jf/droa+NRCTmrwilYI2sruM9dZ8iacRll
 2r68PSv5a/8egBp4C8x0ymf4+9rDZA0IPSoP/lhiJYGiunH7dVwn/B7UZFGjcDPb
 9um7e87pJ8/TbkCHt9L4qHvkxf9EWLw9shIymFohUDczDTAOqO1Vu4ZmgmYVi3f6
 l4YctXLyQKgpHNYUFjZxpJ+uSYNq6tVwXkPonm9vi83G2nneP6OBAD0t28q5uwZE
 bTvcZf1oMaQzbE0JoBz8Y+DQM1KaSSpcl1mw4FUn3pzOIsOahT2U3/+Gu6BCCNaA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5a4ud-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:07:03 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC5X5J2149113; Wed, 23 Dec 2026 12:07:02 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtkg93-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:07:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNC70nS24117842
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 12:07:00 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A98F25805D;
 Wed, 23 Dec 2026 12:07:00 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C2B205805F;
 Wed, 23 Dec 2026 12:06:57 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 12:06:57 +0000 (GMT)
Message-ID: <4840b901-b34b-4c85-b7e7-8bdc20c2c032@linux.ibm.com>
Date: Wed, 23 Dec 2026 17:36:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 21/23] target/ppc: Express e6500 TLB configuration with
 named fields
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-22-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-22-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfXzDtkCSY7XVC6
 yKxwC87jkNtDGP2tzvi3WcASj31TDkWwknEQD3jYN+Y8DG16E9UKd96zyEZJvQ8rWT+NJnDFedE
 EueXoGBAvjVAEkG/9fucQLnhsq4QDog=
X-Proofpoint-GUID: kOI4wV36r_83n8IuLGslC2R7qyj63Pzi
X-Proofpoint-ORIG-GUID: WmsZ1kqsZkdPQisuoNq46sOog2tgWLL8
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2bb967 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=N3vB3EJqkA7wuxd3ddgA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX5qCDc2sfTxCi
 KWauAc8SjFkhmAjW46pxKx32xwCeBGxlcpQcMIk7qyqJSAQaifCIlsEJDwlY5eGUw8ruYPwkmFj
 3SKmvyFFl1k/q1x4sDYb2c5O1DXABZbNEFWHhgte5OSeuzVevevQaaW41xWFD5k0S1PHm/jzlNz
 HJUuxjh0tCkvoH/B5GyFAC5RiCU8GutrfU7nac1uxUoyvzSaNT6o/wtOJs8/AlWX1YN+cd29EpS
 Lwvh3CXC4U24RoCZ6unh0Oa7S39nNYluHtVUL8mgL57Ia5TgOoOSeKuCfJ8TcoxdvSfc2tNCuPE
 A+fLv6yfRT97y60YsHe/Eq/ZwdtPrIlsdeh3yku+y49GJaq8QXhUKVJ6SfnRtFg/Hmq1b2WJ0Qb
 08uEDlFBxxFVJvqKQ0qR+ZpCxqgnvYFTspvpvBQhiripgypadxJiloIWPrH+IAd3VRvKLt1ZjOR
 Pe3O00K6/TsTWdDH1sw==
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
> Use register_tlbncfg() with the existing named flags for better
> readability. The register values remain 0x08052400 and 0x40028040.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu_init.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 8cbdd36df4..b522702e2e 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2877,8 +2877,12 @@ static void init_proc_e500(CPUPPCState *env, int version)
>                    MMUCFG_NPIDS(1) | MMUCFG_PIDSIZE(14) | MMUCFG_LRAT |
>                    MMUCFG_RASIZE(40) | MMUCFG_LPIDSIZE(6);
>           env->nb_pids = 1;
> -        tlbncfg[0] = 0x08052400;
> -        tlbncfg[1] = 0x40028040;
> +        /* MMU v2 reports page sizes through TLBnPS */
> +        tlbncfg[0] = register_tlbncfg(8, 0, 0,
> +                                      TLBnCFG_PT | TLBnCFG_GTWE | TLBnCFG_HES,
> +                                      1024);
> +        tlbncfg[1] = register_tlbncfg(64, 0, 0,
> +                                      TLBnCFG_IND | TLBnCFG_IPROT, 64);
>           break;
>       default:
>           cpu_abort(env_cpu(env), "Unknown CPU: " TARGET_FMT_lx "\n",

