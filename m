Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AF4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BpHA0cP8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgL5y-0004Lf-KU; Wed, 23 Dec 2026 07:05:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgL5s-0004FY-Qg; Wed, 23 Dec 2026 07:05:21 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xgL5g-0003hw-HH; Wed, 23 Dec 2026 07:05:10 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNC4elZ1877399; Wed, 23 Dec 2026 12:05:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Re7T2E
 tC0LMlAJfYCG628LcADeESy7FVTGf3W/5zbNQ=; b=BpHA0cP8tyWsHojRFYRG8R
 16cjxfQVcDHCV6t6iIX9fV+fjCBxew6XStwx1RK1I9QU8mQioajE7ImQvNFFB1tg
 IFE/yPRQlhMDGJKdMkaXQ5EoMSyfHh+1M2wJ1fR5XWVUZIRGbJtQUf1ZPfYTWmcF
 dibjW8YKvhbOcsdqHI+HUhy5Z5RcL3xE02HlOvdlYplgG0pYnrKcPcUvxc7gYAxb
 BlkNmXJA4rnm2iV+1t8eGGofw3C8+0paNsvSLzQfn6YXkMKINOKX1BVPXS/gUoY/
 MOMKwB92i1DcZIfi8c9RyI8ZKIGENhPviNwi3wAMN7R4oprWN2TDvnwovvzAWNDg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpma5rf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:05:05 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7oAeQ3495549; Wed, 23 Dec 2026 12:05:04 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19kq3g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 12:05:04 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNC53gu24642068
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 12:05:03 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5992258066;
 Wed, 23 Dec 2026 12:05:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EA65F58062;
 Wed, 23 Dec 2026 12:04:59 +0000 (GMT)
Received: from [9.111.81.174] (unknown [9.111.81.174])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 12:04:59 +0000 (GMT)
Message-ID: <a3464bcf-881e-4b2c-8d2a-5e96437acb20@linux.ibm.com>
Date: Wed, 23 Dec 2026 17:34:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 20/23] target/ppc: Limit e500mc and e5500 to one PID
 register
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-21-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-21-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX3Qrm1ASD7XzE
 vjzV3BmTr5bj2pLqQRf+n61sQhCczgNP7TInhUEolJApmzTsnRUbiaxFrDuk2mEAaSthH7/uYn3
 tOrZFOT75rBoCNM7+VmSNsM5tuPDsaR+m1ffL7VZ6dlFJ91X+J4c8Sg+3Q/JMxoVOKlr1cThIA8
 VHVlSP1pfpxjUwh53jWyauSbYdobMC4UPWwsMW9QmHXX6jCQgP+j/GmPy77O65vvkr+8vMuudY+
 z9MxVX/KHlMapT7khFDxo29xq9JYff+bwLCVqMzZn8lWdd59/5RpPII45AHOiAT+j5OZKoPSig1
 23p7StIEErJ9mQb2i2HFq3tSoZFm8eXX2+okJKgi5xUZykf6+jCx/aeLOkBR9tTFeyzzWwgg/VN
 C4Al+J3ZG9Lae0wa87lmdKeMQ9Ts6hZXgqYoMB5yFi8ZDh5Su9VydN8UgsgACibOLAi1zwt7F5w
 IY1nfS2dme4msx1gBTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfXzuwQMH3H5GYG
 1W6OtEXBP/tHt6eVVD24jyXGvMkXSNzuT9pZ0Ao0r5Bv0UNLFN2govLrRbvv3bSvlqbrd002T/H
 4JDNA2RUY6UAaJ1sjmbWqX7nh/WIM0o=
X-Proofpoint-GUID: x3gstI3e01LYk2DG6mMUiE5puiN6m-Ma
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2bb8f2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=FRSEYCzRAAAA:8
 a=VnNF1IyMAAAA:8 a=WjPgxGM592nYFYeZjeQA:9 a=QEXdDO2ut3YA:10
 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: zGxea97pAer6TtT6EWRXDTDT61hw6wzf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230045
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
> The e500mc and e5500 implement only PID0, but inherit the default of
> three PID registers. This incorrectly exposes PID1 and PID2 through
> register_BookE206_sprs().
>
> Set nb_pids to one in their shared initialization, matching
> MMUCFG[NPIDS] and the e500mc Core Reference Manual, revision 3, section
> 2.16.4, and e5500RM revision 4, section 2.16.4.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>
> ---
>
> Changes in v3:
> - New
>
>   target/ppc/cpu_init.c | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 72a46d72fd..8cbdd36df4 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2868,6 +2868,7 @@ static void init_proc_e500(CPUPPCState *env, int version)
>           mmucfg = MMUCFG_MAVN_V1 | MMUCFG_NTLBS(2) |
>                    MMUCFG_NPIDS(1) | MMUCFG_PIDSIZE(8) |
>                    MMUCFG_RASIZE(36) | MMUCFG_LPIDSIZE(6);
> +        env->nb_pids = 1;
>           tlbncfg[0] = register_tlbncfg(4, 1, 1, 0, 512);
>           tlbncfg[1] = register_tlbncfg(64, 1, 12, TLBnCFG_AVAIL | TLBnCFG_IPROT, 64);
>           break;

