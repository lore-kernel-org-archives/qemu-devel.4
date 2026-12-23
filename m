Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86440606A68C
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TzAj9pKT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgGQn-00055B-6x; Wed, 23 Dec 2026 02:06:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgGQk-00054b-9m; Wed, 23 Dec 2026 02:06:34 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgGQi-0003mG-EX; Wed, 23 Dec 2026 02:06:34 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41GjU2511547; Wed, 23 Dec 2026 07:06:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=qwkHHZ
 XoXCS7IPAZfYktScZVyeLaxZG83ckUklVDalA=; b=TzAj9pKTyBC7YWhFxZJf8P
 nhytm5C47dHqurDemqhLq+8nZp3/AYj+Yw/gZqXsXi1l7W1jH/u47maZPD50q/Cz
 9iu905qzdq+aNy5EXyoMgSZKUxfqThVNWB0M8DtCvTp1ruE8B/UMwTVs649SiLMx
 EG+h8k1wf6bH2BNul4zhpquTlD4SYDFJFjEiU4juZfPs3GX474AoAqzHWMCQ6tod
 Noi/5KpIkBR3/R2sPBSByOFNNkd4k0wuqpGvqrRj0M4W2W8AitEmorEHqBJw4ATt
 5j6szh7YSwYFRdIkuZIWwZfjfWJVxtnOCEY4yxSZx2Y+EpgGDgfi9tSY8A0PMusQ
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp59747-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 07:06:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44ISw3258141; Wed, 23 Dec 2026 07:06:29 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19jxpc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 07:06:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN76SVf12190314
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 07:06:28 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD54458054;
 Wed, 23 Dec 2026 07:06:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D10625805C;
 Wed, 23 Dec 2026 07:06:24 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 07:06:24 +0000 (GMT)
Message-ID: <80d2d8f8-b408-45cd-b5dc-5f6f5eefc6ea@linux.ibm.com>
Date: Wed, 23 Dec 2026 12:36:23 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/23] target/ppc: Register PWRMGTCR0 on e6500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-11-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-11-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX45bUM6U5AMkw
 PkiSr+GbN0cjMgkMKDli3n/h5toTOgmNXA58538x1ge2iVfh8aWLPTcuTkHYZrCBtuaMxFkIq7U
 68RAs+fkNdOf9D+lKln3Dal2KyQnmUM=
X-Proofpoint-GUID: 1aceM4yzK8cUDO_AzWWqazdvqnCtGZjQ
X-Proofpoint-ORIG-GUID: ltrHzB1CUVcduBGaByc8i8BnbSKs9tco
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2b72f6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=t8oVwd2stdDS4r4YXXMA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX2/+/Ums++UQb
 F5u59Os5iAo1lfvb/rXQo6FT1h7iwQDns+lUh2Ti9/ds/QXyFvrm+3MIt+PYWrQpuy/k0eWnMl+
 Ka+SdF+NgL3+dXimJt1zG9AEIYH+6B8IiGUkmqBiPwvqXSoTVAUvtz75KAkhIr4NUpNWeFS8W6M
 JW+uLnY2qfIX/PKIa5VQJCg925aTOqR3qrJR68xw8JIiAeBht4LXkzoqsxawGC4YgG0gaYub7rK
 xwNjt3nH8pIwjR33QhCiqODqqcDrtyZYttSEqhJBfVItt88WCdn3phqLdn54VmuboUGQMs93qTw
 xCw9AT+5BX8URsK7mCI6uSBNNtfqy97SZ2v53O9psUlALd7ojywRGkzoQsuB9BydveppSTXxEkU
 sVoj7e52nqV1y9Q4/oJ1MEyJsBYWqEijgJCzsLDLQjIwvmXROSQXDa4BFVLvVUC2DIS7uV7+Vpd
 5Dx+30Z+lUeR1tYX/2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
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
> The e6500 core manual defines PWRMGTCR0 as SPR 1019 (0x3fb). QorIQ
> U-Boot and kernel access its fields during processor power setup.
>
> Define and register PWRMGTCR0 using the existing 32-bit SPR storage
> to retain the programmed control fields.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference: E6500RM (Rev.0), section 2.7.7
> https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v1)
>
>   target/ppc/cpu.h      | 1 +
>   target/ppc/cpu_init.c | 3 +++
>   2 files changed, 4 insertions(+)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index e93f699f83..2bc0e36c5f 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -2348,6 +2348,7 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_Exxx_L2CSR1       (0x3FA)
>   #define SPR_ICTC              (0x3FB)
>   #define SPR_40x_ICCR          (0x3FB)
> +#define SPR_Exxx_PWRMGTCR0    (0x3FB)
>   #define SPR_THRM1             (0x3FC)
>   #define SPR_403_PBL1          (0x3FC)
>   #define SPR_SP                (0x3FD)
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 7bb4e4bcb2..cc702d7c7d 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -3026,6 +3026,9 @@ static void init_proc_e500(CPUPPCState *env, int version)
>       }
>   
>       if (version == fsl_e6500) {
> +        spr_register(env, SPR_Exxx_PWRMGTCR0, "PWRMGTCR0",
> +                     SPR_NOACCESS, SPR_NOACCESS,
> +                     &spr_read_generic, &spr_write_generic32, 0);
Hey,
I have the same query here as in patch 8. The E6500RM manual, table 2-2 
mentions this reg's access level as Hypervisor. But I think we are 
providing the OS level access here.
Please lemme know if this understanding is correct or if I'm missing 
something.

Thanks,
Chinmay
>           /* Thread identification */
>           spr_register(env, SPR_TIR, "TIR",
>                        SPR_NOACCESS, SPR_NOACCESS,

