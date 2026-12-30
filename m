Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A63606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dqpd0rOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F/EjQllD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiw2U-0007RD-0r; Wed, 30 Dec 2026 10:56:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiw2N-0007Pg-W9
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:56:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiw2K-0007zj-Le
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:56:27 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUDBYWA696290
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 15:56:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FaS+h7/dCNPEyV5AxxVCHqCuqiYxD7w0BtIr2r58//Y=; b=Dqpd0rObBwNnBWdd
 2tClzB0p23N/vcYsNLgAVXbYd0J6jMRsMerkTEDisct2Mjea7zwjgVSI9o9H4PiF
 0lFG1tx8Q6VXwdvYygLoh/Nk1SPhPy1ojDOnHoiwdPsh+thbiQAsrTQf+xcQuShU
 qJN0apUEWq/FFARWZlwb0km52WPRSkQnq2jZC7G4KFYIp6h1FXot0euY7g88gznr
 F/bSAlMv1AhTmvdBnFkGZdxRt7piRF4iyg6VI6L338UZ5Z5THWHyCkInu89nsYMQ
 T2lq7m+uXKwLRL4p1BPXMkSGrSTHk959fSkuXpVmtMc9PiUm25ZaYfQqXAWj5L2L
 WCo7FQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawjv17-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 15:56:20 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b7d9ca16f8so93091437b3.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 07:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798646179; x=1799250979; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FaS+h7/dCNPEyV5AxxVCHqCuqiYxD7w0BtIr2r58//Y=;
 b=F/EjQllDtZM0iCbanNFA0ie0ZBnicNWN07oayRYKGxK0ftji/bSp5auTpLUY8hO7NQ
 q5fjZrvo3g7IM+CH6lhdkrkaRptHByfPun95AILVZiz3halF4Ic2ihYCjeKLr7UnzB4h
 0j1zCkU+0UWbAkA8uvENtvr9XJXQEPDn5/8ZngEBbqI6JiWAdQ4rasPBTCjLET2qTqhe
 MxBNKlP8NjRbHfknlZQLh99+6rRI6lR6TjaYyysWj0g0GgcSlnhoV5iUZRfIPfWfQEkl
 AZI9b5no18vZzUu2kfMXc4HCgeSQn36/pCXV7yNEROZLZKxslu8hVqaGR/4XRjm/fA+3
 OoJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646179; x=1799250979;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FaS+h7/dCNPEyV5AxxVCHqCuqiYxD7w0BtIr2r58//Y=;
 b=zNsQ3iOlad0ToT8hRFpO8Z6lFNg/h5MlwbJbAWJQ4JgpJZF0na6VnpTO8lcYvtQawO
 Z1lTGqQSiP5gxFN4l7/sO99X/cao6ihDS1VraW2IF8oZDcxGsLzpU5BqWvMDCDyfyKo8
 WzSJOqshxoVAV/js+W1q2vXKdWcFZP270HN63Vid16VvquPEMfzBKj7A/1mGiSIREsB8
 Q7y2VEbcbjCTEHR2s+/bhzgHBBzCHbmjngSWU6LXuK/nY1jf9yBNt/Di5tD+2U4XGeR0
 Wm3xPCq9dBC5up8FCXddC//jurs5vcd5GCWMCZFhkAdmVH2moO1Teu4zc9Ifu84mSJB5
 4tDg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsmvJ6mLthXjZGjJcxd4cIAjZJX0iCqOnzdO3MMofRQBCd2Sy6PCnOU4JbL4Plw8binqcuowglvKDf@nongnu.org
X-Gm-Message-State: AB4q+uETqu+DyTRVzEPEiv2TY5IePUK9OCGq4aMg1TzHn6gXKKdf7PsM
 QkDEQ3XSEr1rYaQMF76gIGKj1R7crznzoo69eaVmCIqnv7efdnzgsAQc+xoPjSAJFga/RbT4lL4
 3IJNqG3OrQ+iKJXZFRcsxTyaiQchqCwqJJvmYMuz+ML8P4A3tLv5z7ZuhEQ==
X-Gm-Gg: AZFdTZcf+FsHCsGa4uqWuoWZt5/67YyO6/rvZMm/TUBvIWYqTPY9A2bX7USfxnkH3oO
 /p79Cn/rNZVwoqmTJmq4bwzs3hTYjrwWzgsisdi7i/IAst2j9szw2Bf0WrYQymwKsyaAI6kKS3b
 Iz+vGwMUkgN9xia5HIFEo4MiLD/mDwkM3iTjtlEMaVPuXAm7yCHyTNUBegw+Ha6cCT9EmDzWOd7
 baloTIqV8JiXH4cX+VMUgNuY72lGwLlE+yan7yz3xmJCInjA4YQA1Cvs0UBxZkDvcg1xurUVydx
 S5o7jZNF45sE7LOEcRCtkfx5hrdgHzDTzQdwmDSAIJC7ENmuHh53PxpLcb0LrHihELjgbDH+K+T
 N+179OVvA3F1bNYS+Ure0UqEhs3xxWnOjNeUonuidkxXfssO3i7odP2bo5zNfb9C5XQI6C1VJ3g
 duxClWn8uqasW9rJaNv4b+
X-Received: by 2002:a05:690c:e189:10b0:8b9:2744:3cd8 with SMTP id
 00721157ae682-8b927444252mr50890887b3.24.1798646178995; 
 Wed, 30 Dec 2026 07:56:18 -0800 (PST)
X-Received: by 2002:a05:690c:e189:10b0:8b9:2744:3cd8 with SMTP id
 00721157ae682-8b927444252mr50890777b3.24.1798646178319; 
 Wed, 30 Dec 2026 07:56:18 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2efcbc0sm150185487b3.37.2026.12.30.07.56.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 07:56:17 -0800 (PST)
Message-ID: <68a123b7-ee65-4651-9abb-6e7ec88b08ea@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:56:14 -0300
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
X-Proofpoint-GUID: PhK--YNkCJUiwLlyBhd9RglahckYnwIv
X-Proofpoint-ORIG-GUID: PhK--YNkCJUiwLlyBhd9RglahckYnwIv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2MSBTYWx0ZWRfXwailOOxBT8yP
 R/1VtmmNGWI/Ow3z3YZJZ49MkKWe9A6RaRrmIDdwvYqMtP1A+oHWlTJdSW9N1WLyLje/055iNNu
 +tkoxrGnUS/ae2xVU0GBRpNusTi5V+k=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b3529a4 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EykgFHVGcwLCqxLvaxQA:9 a=Wm6hXMHQbkfgcqtk:21 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2MSBTYWx0ZWRfX9bgBolTZflzt
 SLG2h2Af4vj5cHV/MQqZgmyEpDuBQj/2XUzYPHL/+npSFxR7Er1xkSxcJya1S/fAdwHMBWeRzQk
 TeuXqanNhT2GffUpz1z+1z2gc9z4rtLRdAjY9I1qv5uLn7dUMcaB7o66fttV9je9V1m53ZzNjVh
 xi3HwOHT+vVeQxlitn9Q6h6+hOkvmNb4udBNiE0T58nHHRQZW7NFTY66P1VlBZAD7ChJ3vAth15
 14WYGMOXW139ZvwfkAwx/8if/iCha5OTnBHHZb/yIOrYu2HaCjoGRB/6ten51btvn3Z/LVYrKOW
 DfwuUPuwO6LUzgefdTEe52vO8FjFP07G93uZjbHo2OcuSMJP0LuOPs46y0WfHwqIWocYxCA1Xg2
 r+53EeZGMdXPvZKOpCh162ai0T4vfjF2mpsLzU1hnXvnFQDxEgGpCqijXReQ8F8ctvc2a60b6qO
 naErMBQaooXEfHHsHhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_03,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300061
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


The new test is failing when running with "check" and "check-tcg":


376/494 tcg+tcg-riscv64-softmmu - qemu:riscv64-softmmu-test-zcmp-uxl32     FAIL  0.13s   exit status 1


You can run it manually using:

./build/qemu-system-riscv64 -cpu rv64,zcmp=true,d=false,zcd=false -M virt \
     -display none -serial stdio -semihosting \
     -bios ./build/tests/tcg/riscv64-softmmu-test-zcmp-uxl32.test


It errors out with exit code 1.  With "-d in_asm":


----------------
IN:
0x800000ee:  00000093          mv                      ra,zero
0x800000f2:  00000413          mv                      s0,zero
0x800000f6:  00000493          mv                      s1,zero
0x800000fa:  ba62              cm.pop                  {ra, s0-s1},16
0x800000fc:  03211863          bne                     sp,s2,48                # 0x8000012c

----------------
IN:
0x80000138:  342022f3          csrrs                   t0,mcause,zero

----------------
IN:
0x8000013c:  00800313          addi                    t1,zero,8
0x80000140:  00628463          beq                     t0,t1,8                 # 0x80000148

----------------
IN:
0x80000144:  00100513          addi                    a0,zero,1
0x80000148:  00200597          auipc                   a1,512                  # 0x80200148
(...)


Seems like it is failing at this point:

 > +mtrap:
 > +	csrr	t0, mcause
 > +	li	t1, 8			/* ecall from U-mode */
 > +	beq	t0, t1, _exit  <=======
 > +fail:
 > +	li	a0, 1
 > +_exit:
 > +	lla	a1, semiargs
 > +	li	t0, 0x20026		/* ADP_Stopped_ApplicationExit */


I.e. 'mcause' is not '8' during one of the traps.


Thanks,
Daniel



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
> +>   tests += {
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


