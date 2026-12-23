Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31C7606A68B
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VtRsVolr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGLF-00047x-MX; Wed, 23 Dec 2026 02:00:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgGL6-00046W-4m; Wed, 23 Dec 2026 02:00:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgGL0-0005o0-P1; Wed, 23 Dec 2026 02:00:41 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41HUh1113634; Wed, 23 Dec 2026 07:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2ad07F
 6X+i8umHPp1neQM4UenR+j71haDhaTacPwbwk=; b=VtRsVolrdINK1RuU1HHG2v
 F4Mh/0jCKugPSoU3bZC1MNTE2AdZeHsi6eHpZA6tCySrEIXQFuedUTjOnPkoJ94O
 gJXHymSheLQER2e0LdkHyTS3gVsIdbcB2/YbVP3jRF/h8eo6v3BwrJcuFwU018Y2
 kVk8tj+Q538mxaZEP3rOfMOSCpsuXLkAC3Qol8xVwxIoaHXOSZ323xixeE6iI46d
 dnwqf47dYM1xZMjTkehQV/rq2adX6Oq7RIHj1q/7nDS3KX/U45CvI+9D/INrVATe
 ljAzCQFwBfw5eOSbJQXYpREpWrLtPBcQdkHnxlg4FJ1B7mFEVOuzKOKfHFIW0bew
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfx51e-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 07:00:35 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44C831745185; Wed, 23 Dec 2026 07:00:35 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g23pc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 07:00:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN70Xjh18547276
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 07:00:33 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 32D2258054;
 Wed, 23 Dec 2026 07:00:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1DD3F5805D;
 Wed, 23 Dec 2026 07:00:30 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 07:00:29 +0000 (GMT)
Message-ID: <24d88ef2-9bb8-4312-b3ac-100775773727@linux.ibm.com>
Date: Wed, 23 Dec 2026 12:30:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 09/23] target/ppc: Register MAS5 and MAS8 on
 e500mc/e5500/e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-10-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-10-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: YYe8FoRzVgceyZl6JG8_BvNMhfU7n_PC
X-Proofpoint-GUID: gozR_3yjX28VGdVHRs89VtykGk0sKl1T
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2b7194 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=sC1K_eU8GFBdCJugRwYA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX81+ECxdbvIb1
 +kfLDM6UpUovdx8uaiwoGhhLnyfqT6uM/jHSQJzEYeHeSC9B4vWhAFWke38MXooR9ZOokykMwa+
 +827WDFigAflrfjmXhvVVzrMFQU9Hjc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX0BkjxnUAWHSZ
 XF/Dxua5g5OPYqCIiXrhwNNEg/cIYdP4o6DDuuxHCTU85aZQ3zd+lRM/ShF3SsDkxsGeSkWGu7x
 oQfwWvCutzL71CYESPtrplKJVY8pK1GZ7zVh3EbI649pssYDOokaOGgByxH3JbMq5cj2jdiz0HQ
 3PS2ngBzxggMQcQTzoLcN5ksdStvXCjskKOKKFlWEHAnxet1XiyjXujIN5MQkj2F728mkXqPv0A
 T7WCcX899zFjO8KaPzK//eu1Roh9cL+rA77ZEaIHZkXKFOARiSogP+d9TWfcI6fnR48bIGpRNap
 2meAM8RdIFnYKAwWuyA5dXNQVlFQ+BjVJ5omzW85cGt6JB4js1gMHHPDh4IelamdYnh+rc/UGmp
 8E5tTuiAJQ1BQo4VzB0pu/xqCulbWe1L46apHYZfKrht931TBsfssaiMZLPItvUUB5g2tm8iBs9
 lwcM4bbpA4u3FYBkOFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025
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
> The e500mc, e5500 and e6500 core manuals define MAS5 and MAS8 as
> SPRs 339 (0x153) and 341 (0x155). MAS5 supplies GS and LPID values
> for TLB searches and invalidations, while MAS8 holds guest-space
> and LPID context for TLB entries.
>
> Register both alongside the other BookE MMU assist registers using
> the existing 32-bit SPR storage. Exclude e500v1 and e500v2, which
> do not implement MAS5 or MAS8.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 2.16.6.6 and 2.16.6.9
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 2.16.6.6 and 2.16.6.9
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 2.13.10.6 and 2.13.10.9
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v1)
>
>   target/ppc/cpu.h      | 1 +
>   target/ppc/cpu_init.c | 8 ++++++++
>   2 files changed, 9 insertions(+)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 3d76b8a082..e93f699f83 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -1933,6 +1933,7 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_BOOKE_MAS5        (0x153)
>   #define SPR_BOOKE_TCR         (0x154)
>   #define SPR_PPE42_TCR         (0x154)
> +#define SPR_BOOKE_MAS8        (0x155)
>   #define SPR_BOOKE_TLB0PS      (0x158)
>   #define SPR_BOOKE_TLB1PS      (0x159)
>   #define SPR_BOOKE_TLB2PS      (0x15A)
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index bf535d3081..7bb4e4bcb2 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2901,6 +2901,14 @@ static void init_proc_e500(CPUPPCState *env, int version)
>                     env->spr[SPR_PVR]);
>       }
>       register_BookE206_sprs(env, 0x000000DF, tlbncfg, mmucfg);
> +    if (version != fsl_e500v1 && version != fsl_e500v2) {
> +        spr_register(env, SPR_BOOKE_MAS5, "MAS5",
> +                     SPR_NOACCESS, SPR_NOACCESS,
> +                     &spr_read_generic, &spr_write_generic32, 0);
> +        spr_register(env, SPR_BOOKE_MAS8, "MAS8",
> +                     SPR_NOACCESS, SPR_NOACCESS,
> +                     &spr_read_generic, &spr_write_generic32, 0);
> +    }
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>       register_usprgh_sprs(env);
>   
>       if (version != fsl_e500v1) {

