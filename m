Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97240606A684
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UHZ41J9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4kDkH7y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiy7Y-0001z0-Aq; Wed, 30 Dec 2026 13:09:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiy7V-0001yW-HR
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 13:09:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiy7S-0007Cs-RG
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 13:09:53 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGqFnO3895066
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 18:09:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jUjqfse0QpfKMc2iF6aRJpn8Wi5d9uR0W6ZQ5b5aVPw=; b=UHZ41J9ndWyrg0Q+
 axIjnPYJevSH+YuTmXEQq59YLeEJvp0p96Br1yRLREBJhQ9JiVRQZUcSxNJfwPM8
 ZIvFdmD1gBRtYvMzl8RP/ngaKHN3goUkfvAOhG8r5Li4aDl2G8euZsvRjbrEWktg
 n6HodvShLsVELCaUDwy+5B1EkgxQ6ZRDgpVfZ7Ppasr8cH1GXebZPKNDMcEoM7L5
 08XF0wihtqMaiYsWN2R709hNwlvjgR8qUpPVvAreThLvxJ1h5VX7NskWJgXcs+jh
 gThjHS5YwWpPFRuj1PL5TSCn0irmrqNSlYh3sHLIdaiWYE7adIQKT5++K4VBF+qR
 lxCpZQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rjuh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 18:09:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9264e1e1959so112987176d6.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 10:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798654188; x=1799258988; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jUjqfse0QpfKMc2iF6aRJpn8Wi5d9uR0W6ZQ5b5aVPw=;
 b=B4kDkH7y0ikxpVPcdB6dAMFRkIxUniRySEoCZm8iRqVzpuOuls5gxiNawZJINitQhJ
 s/qvJczSBmkACqwcykW3AJoOm5P2X4rAYgk574pLE3g23Tovs6XttvJtsYwnaOBsDBt/
 8b3gjXd7n+9KOXGF+E61QqpdPibUXHSFR6I9eXXW/3qx62kNvHw3oJB0zY7JbZtslTAW
 8Bpp6wE4RGyKlydeuE5FFazXvkWAnLFYgEF4cfNITMwJSedZ901ZxYfCVRe5Yibrhdcx
 X6pRQWj4CVCZ3zxHeqpzeN6f418dH3mAWIgCvqn7igJBBxTwmr1+4khvAxSUPlLqcPGz
 aquw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654188; x=1799258988;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUjqfse0QpfKMc2iF6aRJpn8Wi5d9uR0W6ZQ5b5aVPw=;
 b=BfpXmlO1sma73YEcvuq9YyiCwwBBV3AOodC5ygSsw93c8xiRNANVb+SfVZShFMGMtQ
 p/gFzUy7i4OqDvWFxzxT1x6tPYIF9QNnjhPpdO270aHyVmCsvQDRsf8qwuHmju0nacV2
 miBoX/tWKrYG1vd5+r2xv2HbASu/tTFyCyZOXTPEAZ8/CV9IMiZuZ6PnPJLg5Aojo5t3
 G+batfGWXL73yisvJVdEb0bVDHGGo4sU2tAuTLt+j8VGAkYGlfkQTjoJsc1V1RBVecSX
 wjM9ync6MAvuC0dtquMHklS+TxsXo/sm7Edy9KZ69q66W267AZV7nBVZW5H6CgLPVB4x
 RtSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF7lEBVGzeXm5qTip8Kkk9atxkh+yRP1ZezDfZc9Stgt34AoyqbAa2Z2wPDcIIdZox8dM//DV6nuoV2@nongnu.org
X-Gm-Message-State: AB4q+uGYT014q7qoyvkADh+5A7NNGD0vMtn2YGi7BS+9trIfLZEWWOgj
 ssbdp6Pk0KeY+IKN7BnIVE1JvkLt5ruokJodMrgBfXk11niYtOmXACo2nFKXcyGahGlPTvlMUyG
 emvaM3KM6tMM3RpIuquAj6v4uOF6TkwLe5AEmmSE1x2NHtXao2XT0wfC+uw==
X-Gm-Gg: AZFdTZdQH+h1HeDHZ324I2OutjjJq1Np5n4SH45X6TgMfjKObxDJlyYUuxOMWcVIaMf
 KNJcoaNUcK7qcmAmrTtNK9yID6FF3p69QItm5+ugJoq2TE0ta0LiewAsgPTPKgAJdJce/WcOvbO
 dLMZ+fHhkZGwBG84ahI6pwZ/Y7l05S8gj9Fbpa8Qd8BCHufSFjQn8CgRtIt8G+KdJJZBC5zJgmK
 +wqZrXpo1Vgv5+z8F+P2xEFEdKUyRTq7EHaa8A6hfJhJHBy1lKHJEYN0AvbktFTdOqlqJLxUd8O
 yJK0vaRkXU56+AGYswcIwoJQoU9SboZIesovsPZEfI5GFHtYqn7pnV4LQ+RQgU1eVdLVrIKAnuT
 dmOK8vPO077ZKkU8KCfP1iRHK2PTMi735QAIXoivLNsOuIvEGA9AJi8TR5dnTMsktIM2Y/0/UHx
 gdHFkQ10XudpJLY2szPpn+
X-Received: by 2002:ac8:5f4d:0:b0:560:21ec:18f4 with SMTP id
 d75a77b69052e-5608f524bddmr427234911cf.57.1798654188274; 
 Wed, 30 Dec 2026 10:09:48 -0800 (PST)
X-Received: by 2002:ac8:5f4d:0:b0:560:21ec:18f4 with SMTP id
 d75a77b69052e-5608f524bddmr427234451cf.57.1798654187706; 
 Wed, 30 Dec 2026 10:09:47 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924842dca1dsm260683496d6.29.2026.12.30.10.09.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 10:09:47 -0800 (PST)
Message-ID: <c0ee1d2e-1b6c-4c24-b64a-cf1bc355c366@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:09:44 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: set GVA for address traps taken from V=1
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179865202597.3179887.1639362341806787850@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179865202597.3179887.1639362341806787850@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9Qx5Xev1m69pPNPy4bZ6m5ZAaDEXZGz4
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b3548ec cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=kXin4sVpyEQAV3eeEsAA:9
 a=4LiFEIWl2pnzhLcQ:21 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MCBTYWx0ZWRfX+Ha2oaLAbJdU
 +vupsS588MeXFFHP9bNLbewxDN2axGBWlzTDehlk/La6RzSnheZ6kEgR51CoGaWz54MdzX7Y7JV
 hrC4ggWP3s+RmarsKP8zK/ZysqEH1h34RCj37ujREY5VryCv88tLJE9HvNVpjxzPs2nhyOY/VDv
 VbEf2zAq+MSQqD7kTCMXyyUsVDFa8dSNOlPmCsi8lnRS9YFGxdg3afYgc7UpwMdylSm5CkGTt4c
 y7G+K4b5w/0/EtRvDn8fu6jUujihGmGm69gkFQ4/oxHyryHzAw8h4dhbZJMoEiqoCUZysETItbY
 KWaVDZ4do/0u1RoBVOHCkeGFfSYH5RJPfLRCZC6RHZcmHoCoEon4HQqzXcM3XSqw5ZLE15Z0YwD
 qNLJIc/Goz+2TQ7O3UD1/QO7ke14MYIPrXhkTtPG68/LQl6oL3nbDeP6gsXfODRWSi+j5JG+UDh
 QspE4fzbH0psyDtc5tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MCBTYWx0ZWRfX/SMUl+WwW4j4
 31bexLYzbfb25iaQmqu3HoRFsnK8msVLMVol71aEx+i1O33HAWuC3BkCM92cNRfb9+U5HV6YTNw
 b/RljbtQqsjLcothobmbChaaMOKv4vM=
X-Proofpoint-ORIG-GUID: 9Qx5Xev1m69pPNPy4bZ6m5ZAaDEXZGz4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300070
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 2:33 PM, BilalAli10x wrote:
> The hypervisor spec says that for any trap (breakpoint, address
> misaligned, access fault, page fault, or guest-page fault) that writes
> a guest virtual address to mtval or stval, GVA is set to 1.
> 
> For these causes, riscv_cpu_do_interrupt() sets GVA from
> env->two_stage_lookup only. That flag is set by riscv_cpu_tlb_fill(),
> riscv_cpu_do_transaction_failed() and riscv_cpu_do_unaligned_access(),
> but some faults are raised directly with badaddr set:
> 
> - instruction address misaligned on a jump (gen_exception_inst_addr_mis)
> - misaligned SC, and SC to an MMIO address (sc_probe_write)
> - cbo.clean/flush/inval to an MMIO address (check_zicbom_access)
> 
> Taken from VS-mode or VU-mode, these write a guest virtual address to
> mtval or stval, but leave mstatus.GVA or hstatus.GVA at 0.
> 
> Any address written to tval for a trap taken from V=1 is a guest
> virtual address, so also set GVA when V was 1. two_stage_lookup is
> still needed for HLV/HSV from V=0.
> 
> Add a test that takes each of these traps from VS-mode to M-mode and
> checks mcause, mtval and mstatus.GVA, plus a misaligned sc.w from
> M-mode that must leave GVA clear.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5270
> Fixes: ec352d0cab58 ("target/riscv: Add proper two-stage lookup exception detection")
> Fixes: a703a1fd9529 ("target/riscv/tcg: use 'write_gva' to write mstatus.GVA")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Hopefully this will be the last fix around write_gva and mstatus/hstatus.GVA
for awhile.  riscv_cpu_do_interrupt()  has been quite "popular" in Gitlab this
year, with every intervetion made to remediate a bug breaking something else
in the sidelines ...


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c                 |   4 +-
>   tests/tcg/riscv64/system/meson.build          |   6 +
>   tests/tcg/riscv64/test-mstatus-gva-vs-traps.S | 157 ++++++++++++++++++
>   3 files changed, 165 insertions(+), 2 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-mstatus-gva-vs-traps.S
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index fa891a9b..9e1ff18b 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2247,7 +2247,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>               if (always_storeamo) {
>                   cause = promote_load_fault(cause);
>               }
> -            write_gva = env->two_stage_lookup;
> +            write_gva = env->two_stage_lookup || env->virt_enabled;
>               tval = env->badaddr;
>               if (env->two_stage_indirect_lookup) {
>                   /*
> @@ -2271,7 +2271,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>           case RISCV_EXCP_INST_ADDR_MIS:
>           case RISCV_EXCP_INST_ACCESS_FAULT:
>           case RISCV_EXCP_INST_PAGE_FAULT:
> -            write_gva = env->two_stage_lookup;
> +            write_gva = env->two_stage_lookup || env->virt_enabled;
>               tval = env->badaddr;
>               if (env->two_stage_indirect_lookup) {
>                   /*
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index f3e3a90e..7865838c 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -212,6 +212,12 @@ tests += {
>       'qemu_args': ['-cpu', 'max', qemu_args],
>     },
>   
> +  'test-mstatus-gva-vs-traps.S': {
> +    'cflags': cflags + ['-march=rv64gcvh'],
> +    'qemu_args': ['-cpu', 'rv64,h=true,c=false,zca=false,zcd=false,zicbom=true',
> +                  qemu_args],
> +  },
> +
>     'test-hs-csrs-vs-trap.S': {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
> diff --git a/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S b/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S
> new file mode 100644
> index 00000000..6dfe4e03
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-mstatus-gva-vs-traps.S
> @@ -0,0 +1,157 @@
> +/*
> + * Test that traps from VS-mode which write a guest virtual address to
> + * mtval also set mstatus.GVA, and that the same traps from M-mode leave
> + * it clear.
> + *
> + * Covered: misaligned jump target, misaligned sc.w, sc.w and cbo.clean
> + * to an MMIO address. These faults are not raised through the TLB fill
> + * or unaligned access hooks.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define MSTATUS_MPP		(3 << 11)
> +#define MSTATUS_MPV		(1 << 39)
> +#define MSTATUS_GVA		(1 << 38)
> +#define ENVCFG_CBCFE		(1 << 6)
> +
> +#define CAUSE_INST_ADDR_MIS	0
> +#define CAUSE_STORE_ADDR_MIS	6
> +#define CAUSE_STORE_ACCESS	7
> +
> +#define MMIO_ADDR		0x10000000	/* virt UART */
> +
> +/* cbo.clean (a0) */
> +#define CBO_CLEAN_A0		.word 0x0015200f
> +
> +	.option	norvc
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, mtrap
> +	csrw	mtvec, t0
> +	csrw	medeleg, zero
> +
> +	li	t0, -1
> +	csrw	pmpaddr0, t0
> +	li	t0, 0x1f		/* NAPOT, RWX */
> +	csrw	pmpcfg0, t0
> +
> +	li	t0, ENVCFG_CBCFE
> +	csrs	menvcfg, t0
> +	csrs	henvcfg, t0
> +	csrw	hgatp, zero
> +	csrw	vsatp, zero
> +
> +	/*
> +	 * Each case sets:
> +	 *   s1 = expected mcause, s2 = expected mtval,
> +	 *   s3 = expected mstatus.GVA, s4 = where mtrap continues.
> +	 */
> +
> +	/* Misaligned jump target from VS-mode. */
> +	lla	s2, target
> +	addi	s2, s2, 2
> +	li	s1, CAUSE_INST_ADDR_MIS
> +	li	s3, MSTATUS_GVA
> +	lla	s4, 1f
> +	lla	a0, vs_jump
> +	j	enter_vs
> +1:
> +	/* Misaligned sc.w from VS-mode. */
> +	lla	s2, buf
> +	addi	s2, s2, 2
> +	li	s1, CAUSE_STORE_ADDR_MIS
> +	li	s3, MSTATUS_GVA
> +	lla	s4, 1f
> +	lla	a0, vs_sc
> +	j	enter_vs
> +1:
> +	/* The same from M-mode: GVA must be clear again. */
> +	lla	s2, buf
> +	addi	s2, s2, 2
> +	li	s1, CAUSE_STORE_ADDR_MIS
> +	li	s3, 0
> +	lla	s4, 1f
> +	mv	a0, s2
> +	sc.w	t0, zero, (a0)
> +	j	fail
> +1:
> +	/* sc.w to MMIO from VS-mode. */
> +	li	s2, MMIO_ADDR
> +	li	s1, CAUSE_STORE_ACCESS
> +	li	s3, MSTATUS_GVA
> +	lla	s4, 1f
> +	lla	a0, vs_sc
> +	j	enter_vs
> +1:
> +	/* cbo.clean to MMIO from VS-mode. */
> +	li	s2, MMIO_ADDR
> +	li	s1, CAUSE_STORE_ACCESS
> +	li	s3, MSTATUS_GVA
> +	lla	s4, 1f
> +	lla	a0, vs_cbo
> +	j	enter_vs
> +1:
> +	li	a0, 0
> +	j	_exit
> +
> +	/* mret to the VS-mode code at a0, passing s2 in a1. */
> +enter_vs:
> +	li	t0, MSTATUS_MPP
> +	csrc	mstatus, t0
> +	li	t0, (1 << 11) | MSTATUS_MPV	/* MPP = S, MPV = 1 */
> +	csrs	mstatus, t0
> +	csrw	mepc, a0
> +	mv	a1, s2
> +	mret
> +
> +vs_jump:
> +	jr	a1
> +vs_sc:
> +	sc.w	t0, zero, (a1)
> +	ecall
> +vs_cbo:
> +	mv	a0, a1
> +	CBO_CLEAN_A0
> +	ecall
> +
> +	.balign	8
> +target:
> +	nop
> +	nop
> +	ecall
> +
> +	.balign	4
> +mtrap:
> +	csrr	t0, mcause
> +	bne	t0, s1, fail
> +	csrr	t0, mtval
> +	bne	t0, s2, fail
> +	csrr	t0, mstatus
> +	li	t1, MSTATUS_GVA
> +	and	t0, t0, t1
> +	bne	t0, s3, fail
> +	jr	s4
> +
> +fail:
> +	li	a0, 1
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026		/* ADP_Stopped_ApplicationExit */
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20		/* TARGET_SYS_EXIT_EXTENDED */
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	16
> +semiargs:
> +	.space	16
> +	.balign	16
> +buf:
> +	.space	16


