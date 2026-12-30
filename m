Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082F9606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dD1+uGuF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCU+LtXk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xix8e-0003pl-W7; Wed, 30 Dec 2026 12:07:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix8F-0003ki-K4
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:06:35 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix8D-0004tG-6z
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:06:35 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGpt2H2554599
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:06:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cfnR/eSirNWB+voCxMaX8PsJYGaxADzdz5gArO8taKM=; b=dD1+uGuFYGZsQVN9
 IXlR99Hr7vdr3GpafMPF9aMV0qqUeTYyMxcw+kiAa3wm50dWwqVArDFpl34A0Ky7
 7bn+QuGOithk4KqnmTjMFh39tZfxdQ+8tBo/pBJ5in0ZxsnZW1/NhI/PnEkGTLzF
 oaHuHo0iuK6u0eU/9JY58NofvlDLVvvEWeH4sI1p7iMsHyNGKlZEEwFNmTEHODjP
 B7qlmFo6+zdSJrO3uAOvErJoDHdhuRq0IS7SAAmBliOlSjB7FXqFX2t332eZ5S1E
 Xyqvk1rS0XDSFPeyDSvTs3Lj/3TE1YtuHyX9wkKvh+vm+5TQikzXVGMnYnY62M6C
 bTVA2Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bfrt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:06:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95266775625so1451771885a.2
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650390; x=1799255190; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cfnR/eSirNWB+voCxMaX8PsJYGaxADzdz5gArO8taKM=;
 b=TCU+LtXkqzog4H/eVCKBVfiGmER1L8P/BhxtXN/oZdJpcIRqP0nmeBKtxZ53KGX5ur
 bNvyfWVo4tNn8DQ/7dDpjO9Yxbdeu2Gvg4QVT8fL92Ul/75p4oHigJqaKLMle/HxpEhl
 iRRPKmGu3mTs+5rp3A3yo+EGpPIYIN1y40zVttn2F3EB4LtPgpOqRrVCaDKl9qTsAM1a
 eFu0TM+CMK+pMHtqrVjmWEBUgPoT5hsq7joxofDfWqfKUItZZy+wUU3N4EMQ78WUREuH
 8Cg1uXEvBiidW9nhFKTJeSyqTaf4mxSVL2cX558DhXw0CR+KEjnKnQw2Cf/HwF2qSkZQ
 RoPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650390; x=1799255190;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cfnR/eSirNWB+voCxMaX8PsJYGaxADzdz5gArO8taKM=;
 b=qMlfeOi20Ee5fSgpSFTEEjNQu9mrFn/q1WfctTrbBF/sX5jr8/RvxRi4vqQB7tffD9
 faxZCjfuarTWYTWrj5dDjJaqAMGRdn75HOeAhfmkKkwWq2Nu9PgdFijRa8iKldmiYWFc
 YNv+vCPbExjyHDsvtuw3aaXxBlwuwEMGB8D5IIVBpIyM9njQVOKBZLckG8gda8iw9/4Y
 GUg/KmnPEFi9Fklvc2mz+ST2bLpALwEFhpbuIeoboSkypq4l21WY2Xju2N9y38StWM4Z
 caewz5r1UYtnxBigiux5MTF3ZrpPcsYH48pOeVd/l8bLxL1mcbmGt4udjrfvSUNhXYJf
 toXw==
X-Forwarded-Encrypted: i=1;
 AL+hErH8h8FZpFQX1/8fkXdg950ysDCa2WXlzW2rXSB7yi9gqHlDRai+Znaa7riKEASd/gwmKEzxrP7ihaA/@nongnu.org
X-Gm-Message-State: AB4q+uFywB5+A4m62XXji6SMB1Guac+daJbeqRmoodW7GV224RpgIJwN
 Lz2xxW+heyus0B85udHBItyyZPKwnRMmc0/GoSzec+ghJl/MJDE9QZhj4KlOqLutmt9mlvoBeub
 1pBDh6nAUsp6Wjs24hN/bky+U5z3P2B/EQRYillOsL3SsW8tPhKxskmWimVgLhPQw1A==
X-Gm-Gg: AZFdTZfSWqnZ6znuEl2xW+k7SeC5xtqYdDSoAQql5uB83taDxFq5w/OvN3ZJaaNPwY0
 v2PByMzLqVYwv430TKFaBo7CEniZtZTGqUlAGynDMzWliUvMllqWGjYdDh0OuEBFWb3Xix4MA22
 HdPI7O5fDmGMpHf0bA/9DKAbO7lnkcNv94yxZniLTCkWNPBeswT4WVWKyvkkXZ8hq/zIvGJ6f++
 ZlpogDCiylwVmBkTfs1gEgZcMIinlDLvuK1XxuqRaqzLJN0QpqKzdPdAA119UmTmwEQekaJV29/
 9R2ybjOLXKkj1MkNii2SUC7z0miLfCBYSoiH0O6911dbLtLyOu4PgIaZxHUcBKCfAYyN78C2+uU
 KF3HNVRoWkSIc0Lc0jxubdnWozJFlR6amaiKWTbj/MaL9GhDg+3RbmBSVAXxAiiO9/pGWOVmX6c
 yeuHubqQ1zQSwqgA/MmedD
X-Received: by 2002:a05:620a:290d:b0:965:5c09:3e78 with SMTP id
 af79cd13be357-9655c093ec8mr1542904085a.70.1798650389477; 
 Wed, 30 Dec 2026 09:06:29 -0800 (PST)
X-Received: by 2002:a05:620a:290d:b0:965:5c09:3e78 with SMTP id
 af79cd13be357-9655c093ec8mr1542896985a.70.1798650388927; 
 Wed, 30 Dec 2026 09:06:28 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95387921531sm2428275685a.39.2026.12.30.09.06.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:06:28 -0800 (PST)
Message-ID: <0b7e103e-fc3a-4599-a9fa-87148c5993f8@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:06:25 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: test Zcmp push and pop in U-mode
 with UXL = 32
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179863545110.2173482.14206466289824852366@10xengineers.ai>
 <179863967229.2362783.17889445230236230659@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179863967229.2362783.17889445230236230659@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfXxM35AX3wVoXS
 V2/mDAfGRsll/tM5KWU+2EGusQJ2jH4Yr+dExe2wkPEMYkR7Us+rL+Vzt1V6RRool70XaKqHqf9
 JKSm3K+A6Mh/2VTKQeWI/S514oSmy4nkm1VTZVdRkIUQBmtr6V/61hQj4/USxgYz7BEOWROXkq8
 W2PEuSOmn4GNVDvMDbhoE7AsAE4XlJrLRTsLchBipZyY2gwYN3Zo3rJ4f20C8z5vE+SPvcXh2Bv
 wQZxYzT2G+0YupH9GAI/hKm84HIxTyT/FdHE9MccFuSRTK3aQwBwqRZYlUQa/NUJupDtzRGUbEy
 Il4GxJmT8mohWxjhIf+VsYhriGBdyfzzkhTVO/9uc89TD8VdMOnl+TEcB4m8rcIl2cOOyog9mUM
 MhXD6WrEvM0Lpu97i60k4b74DOJPYG6v6QL/PR4MATnIyrW/wQnEK+OnFOlOaIhYo8F97JLn1PL
 VBZ9qlLHujgk94MsBKQ==
X-Proofpoint-ORIG-GUID: bFgzuV2aXUqWfuz-lzUnYvRVRdSWhblh
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b353a16 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CNqxtbRZNEzEeUGbK90A:9 a=9ER-MTmK9DKr22Iv:21
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: bFgzuV2aXUqWfuz-lzUnYvRVRdSWhblh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfXwGMXL1xZ5LML
 bAt9hfJOx2GIRdAipU4ulOSFuP7NFf/pGLglPyoohJsIGP8Fm8pEd6KySG5gcFtR2n9oT8Lf8Sc
 +ut3S20uDFcQdS+hJvytpCbnFs2qxIM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300066
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 11:07 AM, BilalAli10x wrote:
> Run cm.push, cm.pop and cm.popretz in U-mode with UXL = 32, so that the
> effective XLEN is smaller than the target's. Check the new sp, the
> stored and the restored registers, and that cm.popretz returns with
> a0 = 0.
> 
> The Zcmp instructions are emitted with .half, so the test does not
> depend on assembler support for Zcmp.
> 
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build |   7 ++
>   tests/tcg/riscv64/test-zcmp-uxl32.S  | 132 +++++++++++++++++++++++++++
>   2 files changed, 139 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-zcmp-uxl32.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index f3e3a90e..848effbe 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -75,6 +75,13 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-zcmp-uxl32.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'rv64,zcmp=true,d=false,zcd=false', qemu_args],
> +  }
> +}
> +
>   tests += {
>     'test-sdext-sigill.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
> diff --git a/tests/tcg/riscv64/test-zcmp-uxl32.S b/tests/tcg/riscv64/test-zcmp-uxl32.S
> new file mode 100644
> index 00000000..6c57c3c0
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zcmp-uxl32.S
> @@ -0,0 +1,132 @@
> +/*
> + * Test Zcmp cm.push / cm.pop / cm.popretz in U-mode with UXL = 32.
> + *
> + * With an effective XLEN of 32 on a 64-bit target, the stack pointer
> + * used by cm.push and cm.pop must still be read from sp. Before the fix,
> + * translating these instructions hit "temp_load: code should not be
> + * reached" (gitlab issue 3979).
> + *
> + * The code below is assembled for RV64, but runs with XLEN = 32, so the
> + * stack adjustment of each instruction follows the RV32 rules: 16 bytes
> + * for {ra, s0-s1} with an spimm of 0. The constants need only lui, so
> + * that no RV64-only instruction such as addiw is emitted for U-mode.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +	.option	norelax
> +	.option	norvc
> +
> +/*
> + * Emitted with .half so that the test does not depend on assembler
> + * support for Zcmp. Encoded for RV64, as the assembler sees it.
> + */
> +#define CM_PUSH_RA_S0_S1_M32	.half 0xb862	/* cm.push {ra, s0-s1}, -32 */
> +#define CM_POP_RA_S0_S1_32	.half 0xba62	/* cm.pop {ra, s0-s1}, 32 */
> +#define CM_POPRETZ_RA_S0_S1_32	.half 0xbc62	/* cm.popretz {ra, s0-s1}, 32 */
> +
> +#define MSTATUS_MPP	(3 << 11)
> +#define MSTATUS_UXL	(3 << 32)
> +#define UXL_32		(1 << 32)
> +
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, mtrap
> +	csrw	mtvec, t0
> +
> +	/* Let U-mode access all of memory. */
> +	li	t0, -1
> +	csrw	pmpaddr0, t0
> +	li	t0, 0x1f		/* NAPOT, RWX */
> +	csrw	pmpcfg0, t0
> +
> +	/* MPP = U, UXL = 32, in a single write. */
> +	csrr	t1, mstatus
> +	li	t0, MSTATUS_MPP | MSTATUS_UXL
> +	not	t0, t0
> +	and	t1, t1, t0
> +	li	t0, UXL_32
> +	or	t1, t1, t0
> +	csrw	mstatus, t1
> +	csrr	t1, mstatus
> +	li	t0, MSTATUS_UXL
> +	and	t1, t1, t0
> +	li	t0, UXL_32
> +	bne	t1, t0, fail		/* UXL = 32 not supported */
> +
> +	lla	t0, user
> +	csrw	mepc, t0
> +	lla	sp, stack_top
> +	mret
> +
> +	/* U-mode, XLEN = 32. a0 = 0 on success. */
> +user:
> +	li	a0, 1
> +	mv	s2, sp
> +	li	ra, 0x0a0a0000
> +	li	s0, 0x10101000
> +	li	s1, 0x11111000
> +	CM_PUSH_RA_S0_S1_M32
> +	addi	t0, s2, -16
> +	bne	sp, t0, 1f
> +	lw	t0, 12(sp)
> +	li	t1, 0x11111000
> +	bne	t0, t1, 1f
> +	lw	t0, 8(sp)
> +	li	t1, 0x10101000
> +	bne	t0, t1, 1f
> +	lw	t0, 4(sp)
> +	li	t1, 0x0a0a0000
> +	bne	t0, t1, 1f
> +
> +	li	ra, 0
> +	li	s0, 0
> +	li	s1, 0
> +	CM_POP_RA_S0_S1_32
> +	bne	sp, s2, 1f
> +	li	t0, 0x0a0a0000
> +	bne	ra, t0, 1f
> +	li	t0, 0x10101000
> +	bne	s0, t0, 1f
> +	li	t0, 0x11111000
> +	bne	s1, t0, 1f
> +
> +	/* cm.popretz returns to the popped ra with a0 = 0. */
> +	lla	ra, 2f
> +	CM_PUSH_RA_S0_S1_M32
> +	lla	ra, 1f
> +	CM_POPRETZ_RA_S0_S1_32
> +1:
> +	ecall				/* a0 != 0: fail */
> +2:
> +	bne	sp, s2, 1b
> +	ecall				/* a0 = 0: pass */
> +
> +	/* Any trap other than the ecall from U-mode is a fail. */
> +	.balign	4
> +mtrap:
> +	csrr	t0, mcause
> +	li	t1, 8			/* ecall from U-mode */
> +	beq	t0, t1, _exit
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
> +	.space	256
> +stack_top:


