Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10AC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OXOnVO/M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgLYR-0006z2-F3; Wed, 23 Dec 2026 07:34:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgLYP-0006yF-JH; Wed, 23 Dec 2026 07:34:49 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgLYN-0000TG-PW; Wed, 23 Dec 2026 07:34:49 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC4wbJ2224362; Wed, 23 Dec 2026 12:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=H/YF0Q
 CLGIRDguBjyS4UEtoiGwg9mZUT60VAB4V7ik0=; b=OXOnVO/MAym0G49MjPcEKY
 NdV+34ed9DdWBDUEwiTaA2kBCmbqtQ4cN9ORXNRS0lMsq1DLQcVihtnwVE61vO3y
 +PifVk5AaGvQ/xOokPWEj1puWBbNDi3ZgmlVBWkmkIHZXkRZwzww3j23iQgNKysx
 qu94pKOmhLmLBxLjXnAPVWtu88CAQ+j2e4tq4f5StIbVL3B1EvxFSZkfkC+aS5ua
 06qYCsSGJ07h2PmdjRK4U5PKZeNl8FKgCTMfpT4ISW2KyMvpl34ZtgwFDA1zxcnq
 S3dmqcq/1sZWYo0dq5iOjed2CbAoeUvfiKMbPjAH0jFdddwrBWjA1jwIsrKN4pww
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfy5jx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:34:45 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNCYcm11549536; Wed, 23 Dec 2026 12:34:45 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgg8vw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:34:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNCYi6k6226470
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 12:34:44 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 36B585805D;
 Wed, 23 Dec 2026 12:34:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E48DD5805C;
 Wed, 23 Dec 2026 12:34:40 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 12:34:40 +0000 (GMT)
Message-ID: <823171d3-12bb-4d40-87d4-5e857160ceb9@linux.ibm.com>
Date: Wed, 23 Dec 2026 18:04:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 23/23] target/ppc: Match e500mc/e5500/e6500 host PVR
 revisions
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-24-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-24-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: U7O6aJg1_Ulz7PiugnXpBhbrrTkcqFfR
X-Proofpoint-GUID: WtIAmPyP1ziel7IJeFFAGiXsm_QRijnS
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2bbfe6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=CVaO2K9XFO9oS4uwyHoA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfX7Ng1iBD+QSta
 xqbNfNpuMV3pKzJYfQBazBQzlkECXkZhgLJGLvAWpEOUec1b+RRmCJBZHSQJyVsjzaegvnenNIA
 Yj8pRU/l3oSRurm99I2Zvg62BC3dRVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfX7saw6v13xKw/
 1O+ELZrSJ20G569hF2gpfZDp/xOs+R07AEZUbSDPVXIqXzkzEPqU5DUUyyUIN7JTpMCYfyULEDL
 Q1kmazSp+XGRvXBetURGsuXBSgWvS2CnsmOA/IIm4iAz9fOpmqZu3oUwyRKhQjWXugFktNu8lrV
 dWkXLjvkeuZIgsxrTU0udnT7PEux37Ddvyp3EfsN8LBgajtKV9cjL+FhonveYVoT+xnPogmLdZd
 4POKEygVTC7yJSR1hinyzQH/VWsbOKOdmYvtMWRZDG1GxVZ223MbKtlp8LFn4euIDk6+XqBxdgd
 fYb8shOU6Qdv4sHC7jLoFGG+MWGnfvJ+V1DsBaLdK9qK86i5Dh7Rf6A1729pyso01HsXHV2vPzu
 crM6i4sAnJV/kO9J1uIZTKtRIq4ll6W75xqIVQADTi3qbCsnyXTkQtpbnEnjzabZamzhn6vHvFr
 KB5OabL4XFORXpc1NYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230047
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
> The generic models use PVRs 0x80230020, 0x80240020 and 0x80400020.
> The default PVR callback is an exact comparison, so KVM's fallback
> lookup fails on various P/T-series SoCs and the VMM cannot register
> the host CPU type.
>
> Match the architected core-version field in the upper 16 bits for
> all three families, allowing differences in the revision field.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu_init.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index a2da7c509d..42d69d0865 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -3159,6 +3159,12 @@ POWERPC_FAMILY(e500v2)(ObjectClass *oc, const void *data)
>                    POWERPC_FLAG_BUS_CLK;
>   }
>   
> +static bool ppc_pvr_match_booke(PowerPCCPUClass *pcc, uint32_t pvr, bool best)
> +{
> +    /* Match the core version while allowing hardware revision differences */
> +    return (pvr & 0xffff0000) == (pcc->pvr & 0xffff0000);
> +}
> +
>   static void init_proc_e500mc(CPUPPCState *env)
>   {
>       init_proc_e500(env, fsl_e500mc);
> @@ -3170,6 +3176,7 @@ POWERPC_FAMILY(e500mc)(ObjectClass *oc, const void *data)
>       PowerPCCPUClass *pcc = POWERPC_CPU_CLASS(oc);
>   
>       dc->desc = "e500mc core";
> +    pcc->pvr_match = ppc_pvr_match_booke;
>       pcc->init_proc = init_proc_e500mc;
>       pcc->check_pow = check_pow_none;
>       pcc->check_attn = check_attn_none;
> @@ -3218,6 +3225,7 @@ POWERPC_FAMILY(e5500)(ObjectClass *oc, const void *data)
>       PowerPCCPUClass *pcc = POWERPC_CPU_CLASS(oc);
>   
>       dc->desc = "e5500 core";
> +    pcc->pvr_match = ppc_pvr_match_booke;
>       pcc->init_proc = init_proc_e5500;
>       pcc->check_pow = check_pow_none;
>       pcc->check_attn = check_attn_none;
> @@ -3268,6 +3276,7 @@ POWERPC_FAMILY(e6500)(ObjectClass *oc, const void *data)
>       PowerPCCPUClass *pcc = POWERPC_CPU_CLASS(oc);
>   
>       dc->desc = "e6500 core";
> +    pcc->pvr_match = ppc_pvr_match_booke;
>       pcc->init_proc = init_proc_e6500;
>       pcc->check_pow = check_pow_none;
>       pcc->check_attn = check_attn_none;

