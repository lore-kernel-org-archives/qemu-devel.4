Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89615606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jLEz1Uar
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1cR-0007oz-HM; Tue, 22 Dec 2026 10:17:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xg1cL-0007oN-Tv; Tue, 22 Dec 2026 10:17:34 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xg1cG-0003t9-Iz; Tue, 22 Dec 2026 10:17:32 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEUDo5769127; Tue, 22 Dec 2026 15:17:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=vcYG2P
 MlZZaTKg+1O9LQaZbqqxG4Jjz+Q2ZsKO5jPXU=; b=jLEz1UartMCQQuH9bQk3Dh
 bOY8g/PUeExQkiaG3ETofliLrT3b45QixEtSinEhimziww9y+GXO7E3K2Vgcn4g5
 Kx85X38w95HF7AtUmhLrG+HpZLQ4VQpNL6HAh4G2PdFuudUqEy/NkppXk2ksOK+p
 apB4YTzMWGiyyoXxkRv4E0Wr6+xuONeIQjUUW/jAeZ39E1b+w/n76hdWeARKAkxK
 RHCO9ho5ucEMlrkkgKwjXVN7M9TN9iK7z4h/zZMYNt0go70ZsphkeEScL54JUhSE
 75lC07Ibqp9Lfj8hgQvrrkdGQCyy51CuPWHHztM+Sne4L7khFJyphuddXZf5aUjA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueum45-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 15:17:24 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEMIdi767788; Tue, 22 Dec 2026 15:17:24 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtgas8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 15:17:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMFHM1f32702980
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 15:17:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C0C258057;
 Tue, 22 Dec 2026 15:17:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 21EAB58058;
 Tue, 22 Dec 2026 15:17:19 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 15:17:18 +0000 (GMT)
Message-ID: <5493d2ca-2c7c-40f7-993c-3d0b99a5c9cd@linux.ibm.com>
Date: Tue, 22 Dec 2026 20:47:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/23] target/ppc: Register L2CFG0 and L2CSR1 on e500mc
 and e5500
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-9-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-9-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX91C+rExA0hrW
 M8VMloMtjKXz0HXRzE3h61zjx/zY6BIKIduqQsHIhgyQ+WwBuh70ZQc6nZAMBcLA+BizuOhCkkT
 9z86f+inEhxjbDSC8+V1Y8gyeMbqqc0KGfJeVcP0QJYN2+ainuralA3Ko7T9Bpy3S7juwv/pqfF
 mD1vgm1Pb4z2f5JAKFYeYh+5WTfhZifJ7L9//Hasl5WgQDmRdN8jElvXJyLIbkqKz/u55pWinut
 /Jll/PZPCUJ8+hplTuebHl0r3OrDHL/FqR9T0RvlcpiveLjGo3K9iChHmKGfndOiGbd7XwfLiZQ
 So9OfPv34ixmByMalB79Ei4RQPvE7Cz5Bb4uOW0g7yxzRa3o2oLAIeadaCruP5+g+6+2DzIO2ZH
 BTzmtakP3LELfslV4lfZGActivyTqlpWYBzU5LGZaWBy2fwwsqfWPOg3Rk3uvNjsrilf9sCtDGu
 ZWd1uN6IjNTF+Y8omqg==
X-Proofpoint-ORIG-GUID: xTkmYgwANZrNez2l8i4vKPoxnNHVKXLA
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2a9485 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=SXDSNmjefuTDSE5egl8A:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXydGp8EGVS7Kj
 FSZFkvUJdXjvCyUJ6sh9K3JbyixyurwoLtnBVMt95pNWpKv2cTzxDSegqCzDl4I0CWER0tTylR3
 eQnK1LlB2Ltf7PYvpuposnZw37IufJg=
X-Proofpoint-GUID: fbtVVYkMWa1_tX47tXFgAYPMVReA1MOO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043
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
> The e500mc and e5500 core manuals define L2CFG0 as read-only SPR 519
> (0x207) and L2CSR1 as writable SPR 1018 (0x3fa). U-Boot reads the
> former to discover the private L2 cache and programs the latter to
> select its stash ID. Missing registrations leave cache discovery
> and stash setup incomplete.
>
> Expose both registers on e500mc and e5500. Use the 128 KiB L2 geometry
> specified by the e500mc manual and a 256 KiB default for e5500,
> matching T1040/T1024. Other SoC integrations can override the capacity.
>
> Note the e6500 shared L2 uses memory-mapped registers, hence we do not
> add these SPRs to that core.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 2.15.1 and 2.15.3
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 2.15.1 and 2.15.3
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 2.12.1 and 2.12.3
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v1)
>
>   target/ppc/cpu.h      |  2 ++
>   target/ppc/cpu_init.c | 14 ++++++++++++++
>   2 files changed, 16 insertions(+)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 0dea3a9d2b..3d76b8a082 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -1978,6 +1978,7 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_Exxx_L1CFG0       (0x203)
>   #define SPR_Exxx_L1CFG1       (0x204)
>   #define SPR_Exxx_NPIDR        (0x205)
> +#define SPR_Exxx_L2CFG0       (0x207)
>   #define SPR_ATBL              (0x20E)
>   #define SPR_ATBU              (0x20F)
>   #define SPR_IBAT0U            (0x210)
> @@ -2343,6 +2344,7 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_750_TDCH          (0x3FA)
>   #define SPR_IABR2             (0x3FA)
>   #define SPR_40x_DCCR          (0x3FA)
> +#define SPR_Exxx_L2CSR1       (0x3FA)
>   #define SPR_ICTC              (0x3FB)
>   #define SPR_40x_ICCR          (0x3FB)
>   #define SPR_THRM1             (0x3FC)
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 5db9ea8b70..bf535d3081 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2974,6 +2974,20 @@ static void init_proc_e500(CPUPPCState *env, int version)
>                        &spr_read_generic, &spr_write_e500_l2csr0,
>                        0x00000000);
>       }
> +    if (version == fsl_e500mc || version == fsl_e5500) {
> +        /*
> +         * L2CSIZE is in 64 KiB units. Use 128 KiB for e500mc and a
> +         * 256 KiB default for e5500, matching the T1040/T1024 SoCs.
> +         * Other SoC models can override the e5500 capacity.
> +         */
> +        spr_register(env, SPR_Exxx_L2CFG0, "L2CFG0",
> +                     &spr_read_generic, SPR_NOACCESS,
> +                     &spr_read_generic, SPR_NOACCESS,
> +                     version == fsl_e500mc ? 0x3cb1c002 : 0x3cb1c004);
> +        spr_register(env, SPR_Exxx_L2CSR1, "L2CSR1",
> +                     SPR_NOACCESS, SPR_NOACCESS,
> +                     &spr_read_generic, &spr_write_generic32, 0);
> +    }
Hey, we are giving OS privilege level for read and write access here for 
L2CSR1.
 From the e5500 manual you have linked to above: table 2-3 
Special-Purpose Registers (SPRs) mentions L2CSR1 access to be Hypervisor 
level.

 From this context, I get the impression that we are registering L2CSR1 
as a Guest supervisior access instead of Hypervisor which the manual 
mentions.
Is this understanding correct ? Please let me know if I am missing 
something here.

Thanks,
Chinmay
>       spr_register(env, SPR_BOOKE_MCSRR0, "MCSRR0",
>                    SPR_NOACCESS, SPR_NOACCESS,
>                    &spr_read_generic, &spr_write_generic,

