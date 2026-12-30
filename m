Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B07606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8o38pPo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoGnR+B2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xirfO-0000uV-5z; Wed, 30 Dec 2026 06:16:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfN-0000ty-0P
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:16:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfK-0005fd-S0
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:16:24 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9m3e8249097
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=; b=k8o38pPoc4FXSfI5
 iVgABua0yGrIDcJhVUCc/gw0AcMbCZjOkXzQ96rk5jiykWkVqdaOsQcMHrg9p17L
 zrR4tS3+1dIg2O1CPNVIVRlBdAJngMKCFLLvpC4dctvESSgrWcvW75+PBOAiuFUX
 pRFBzszxFH9GOd8G7QVSzdPv08/FmNAWEeWKMYCFYgQOV0ViPsN0KbkSSus2x6sv
 jTwcAuETMDNbhPLeaYADNWl2XG9U+1mMOb7TRP02bx5Pose806n0IrFMcun2DeGx
 Uj+peqzFR0bb/oZ6M6zyC1RehFbU9mRr3xolc/i0tJk44x9/eInX+VpOPlB0hTAv
 3r3o8g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawj5fh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:16:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-952cd9b0194so1403651785a.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 03:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629381; x=1799234181; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=;
 b=MoGnR+B2eHW+UOnq2EGJBjk5OC9u9wQ8QGj4J6LAcY3zWVaufTkcM6c8vFma0kMkU1
 LZOk6U3ptPETXdRha6DJkCEQ8sQIyctRGVgppKDcPZJae1ZqjsIUVfKLCKkHkV65WH1A
 pm9EGSQbNVoc1Z80gmpWxyi6LUBVO/DWobfmqXlV2gQTFGX1bZSHSFVLReTJXctZkCDb
 FYBcV9VTnQw+ALNu8iumZAUEwZebNn7SQjQl/nRMhtbaNbbjoLum9xwtVixB+N6+hlI+
 oFWS3kqdwzmrmfirezzrEIovrShIRCR3BJwBXS6m9mB6gagFkokMzSyUxguxH2AkQRYp
 PfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629381; x=1799234181;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=;
 b=F8sjGDIf/79qNgMERlH7SuGhbUy9eMeQebag0WKqFq4K1nXpFYump/LUHVjEevkNcv
 8QEi/JeOsWQCdTfgB+zeppf2P9fnL2wFp12YvvnPlRQKie9Czhy9/aYifYG48uuHKbE5
 R/HOCFH/v3Kebr7SMES9czj4BqFnzvnf06BpH2XbhmDgGeuSJmqmtP8uD2/TJeOt+h+5
 +J6u9KotPn/0g14wfEk1+EVq6VfLdz5+4WW+Qd9vnjtvLKTlsrm9PWb03uswGwh/puxz
 1OAwST/X0mmpbuLRbjLlY9QnJXxL6zOB/uHErGXmNwzWacopSiVhTzVIu95s0QsujKsf
 sbzg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4HqoKd1qyNI7XxQS5hERY3LJ+eci8dDW231czobxdMH0h2xPe6qPO7HTH68mi95TVEU629VVBsJNj@nongnu.org
X-Gm-Message-State: AB4q+uH2YAz2HYhl2TA9qginYtPIsxnKOcngT4Y2p44N4U5LWtGWjrqz
 HgQnbiiGCtTCEkNq2vx7QEn3Bh/5LjoWocPQDHy2cpytOtI8GjIwPDURLQyDbUNMO8RHSqDWLQ9
 yvE+JvpRDyxhDWjRM0SfYw0XFbQGzQv5HzqjL4PQAfdlsqMyo6AkPBN98Ng==
X-Gm-Gg: AZFdTZdjASPmWgsi5hAxEqvDzUpmzCPRTrSz8IdTmMB08AdmZkX3j5bk5oPx1e9Bsz3
 5bgAskWNtTKe+v+rQak5rAgEHYuZGmr6K7/sNIisJIGsUza244oPePM8ZOpW3vLNW+6UG+z8Ct8
 XcAY1lSO/5P/CistJWTdXOdTsAM/GW3cH8RLbSyQ1eL7d5+g2zKR7a09Ba1cLy2WebsyJgdlM+I
 ndOZZwfMb9RKoGPmYw8VSNzycf33MxSgEu46nSXQHBJX70dWUlPh8eJJEQ+hoAkpy+HsheMWh+J
 ZUx3RzHDEo9wqgEmzh8f+V/0TyB5hlbNvu5ic9374Ms012ukQHjwljUtBMAIu9ayb0KH/jFD+O/
 8ivFsyJCdjAMlkGWAHGAexFy996dlY1e6eTSnseiYzHtT5nDexe/j28rcAP00sTGSjULE6Op1/8
 8SEwFt+3vk0zR8+5XMJv5a
X-Received: by 2002:a05:620a:1a15:b0:945:c3b7:e704 with SMTP id
 af79cd13be357-9562c6ca6cemr4655745385a.39.1798629380644; 
 Wed, 30 Dec 2026 03:16:20 -0800 (PST)
X-Received: by 2002:a05:620a:1a15:b0:945:c3b7:e704 with SMTP id
 af79cd13be357-9562c6ca6cemr4655740785a.39.1798629380074; 
 Wed, 30 Dec 2026 03:16:20 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9545394e5dfsm2244446985a.4.2026.12.30.03.16.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:16:19 -0800 (PST)
Message-ID: <3f7ff22d-7f23-497f-9b42-9d39ee76a959@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:16:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] tests/tcg/riscv64: test misaligned Zalasr accesses
 with Zama16b
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
 <179862168554.931936.12448235090564617405@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179862168554.931936.12448235090564617405@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Lm-0a28aScu2ImcCb6XSBD3POYLuTyyb
X-Proofpoint-ORIG-GUID: Lm-0a28aScu2ImcCb6XSBD3POYLuTyyb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX55XVxHLokuBA
 qeh6wGATDtihUVQY+OGIUAMzSkLreiudJumZuh8oVMAcMftxq56RRcsm0GOhtD4QBHjr0MIqwR/
 tw3HAKxZlAAqjwgrFHYgXWgy0RZZJLo=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34e805 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rIaOdG3e__x_cDQkPRgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfXxWxr2NPPobgb
 jE7lVOHT858TIVWHQDwbP/DDrrRCt1RarYH2Cq3COuQzZimCd8SW9dfUoKNlbaBKHxhlEGIi5fY
 fYGjvZpjGEiv4WerzNM0tUya7ALHYCC3gxupsoN0WzQgn7WSzmdEwYWmUDA/XasYke52kzoy8CI
 c4ZrrYmv0ZlMQy+vPs4ryomwo1QcE20XyXntrXHl6Ts59/+aw7z5S8X8P6ZvO373cXBFy73vj4c
 tEW2p0EJHquujE/xPqrqShtvd5YCVPg+KKsVaRtHEb7nhzYPwMfL0B4tHQWGw8+vbJJfCi8FwZj
 4e8c27Y4UQkfTjtOgVRQGJttOuCAeAtIq5g6tgNurr1RPjqr6O2XHYXiNCbSQJTAOZRU1MapNjA
 oqO8kkXdM7NnTCN8UWH3xuqZ/XzJUeOMSiwKl6MxHiopnvwyaz79RdO4dl1YaXN1axrIY5KagLu
 9g0GQENABTFbx/+guPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300042
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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



On 12/30/2026 6:08 AM, BilalAli10x wrote:
> Add a system test for load-acquire and store-release accesses that are
> misaligned. With Zama16b, an access that stays within a 16-byte granule
> must complete, and one that crosses a granule boundary must trap. Without
> Zama16b, every misaligned access must trap.
> 
> The test is built twice, once for each case. A trap may be either an
> address-misaligned or an access-fault exception, so both are accepted.
> 
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build    |  14 ++
>   tests/tcg/riscv64/test-zalasr-zama16b.S | 259 ++++++++++++++++++++++++
>   2 files changed, 273 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index f3e3a90e..46f5a330 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -75,6 +75,20 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-zalasr-zama16b.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=true', qemu_args],
> +  }
> +}
> +tests += {
> +  'test-zalasr-zama16b.S': {
> +    'exe_name': 'test-zalasr-zama16b-off',
> +    'cflags': cflags + ['-DZAMA16B_DISABLED'],
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=false', qemu_args],
> +  }
> +}
> +
>   tests += {
>     'test-sdext-sigill.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
> diff --git a/tests/tcg/riscv64/test-zalasr-zama16b.S b/tests/tcg/riscv64/test-zalasr-zama16b.S
> new file mode 100644
> index 00000000..a4a0f64c
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zalasr-zama16b.S
> @@ -0,0 +1,259 @@
> +/*
> + * Test misaligned Zalasr load-acquire / store-release with Zama16b.
> + *
> + * The misaligned atomicity granule PMA applies to the Zalasr
> + * instructions: if all accessed bytes lie within the same granule, the
> + * access does not raise an exception for reasons of address alignment.
> + * Zama16b makes the granule 16 bytes.
> + *
> + * This source is assembled twice:
> + *   - test-zalasr-zama16b     : run with zama16b=true. A misaligned
> + *                               access within a 16-byte granule must
> + *                               complete; one that crosses a granule
> + *                               boundary must trap.
> + *   - test-zalasr-zama16b-off : built with -DZAMA16B_DISABLED and run
> + *                               with zama16b=false. Every misaligned
> + *                               access must trap.
> + *
> + * A trapping access may raise either an address-misaligned or an
> + * access-fault exception, so the trap handler accepts both.
> + *
> + * The instructions are emitted with .word so that the test does not
> + * depend on assembler support for Zalasr.
> + *
> + * Register conventions (the trap handler only clobbers t0-t4):
> + *   s1 = expected misaligned mcause for the next access
> + *   s2 = expected mtval
> + *   s3 = trap counter
> + *   s4 = base of the load buffer
> + *   s5 = trap counter before the access
> + *   s6 = base of the store buffer
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +	.option	norelax
> +	.option	norvc
> +
> +#define CAUSE_LOAD_MISALIGNED	0x4
> +#define CAUSE_STORE_MISALIGNED	0x6
> +
> +#define A2	12
> +#define S4	20
> +#define S6	22
> +#define T6	31
> +
> +/* l{b,h,w,d}.aq rd, (rs1) */
> +#define LAQ(w, rd, rs1)	.word (0x6 << 27) | (1 << 26) | ((rs1) << 15) | \
> +				((w) << 12) | ((rd) << 7) | 0x2f
> +/* s{b,h,w,d}.rl rs2, (rs1) */
> +#define SRL(w, rs2, rs1) .word (0x7 << 27) | (1 << 25) | ((rs2) << 20) | \
> +				((rs1) << 15) | ((w) << 12) | 0x2f
> +
> +#define LH_AQ(rs1)	LAQ(1, A2, rs1)
> +#define LW_AQ(rs1)	LAQ(2, A2, rs1)
> +#define LD_AQ(rs1)	LAQ(3, A2, rs1)
> +#define SH_RL(rs1)	SRL(1, T6, rs1)
> +#define SW_RL(rs1)	SRL(2, T6, rs1)
> +#define SD_RL(rs1)	SRL(3, T6, rs1)
> +
> +	/* Point s4 (or s6) at buf + off and set up the expectation. */
> +	.macro	EXPECT cause, base, off
> +	li	s1, \cause
> +	addi	\base, \base, \off
> +	mv	s2, \base
> +	mv	s5, s3
> +	.endm
> +
> +	.macro	RESTORE base, off
> +	addi	\base, \base, -\off
> +	.endm
> +
> +	/* The access must trap exactly once. */
> +	.macro	CHECK_TRAP
> +	addi	s5, s5, 1
> +	bne	s3, s5, fail
> +	.endm
> +
> +	/* The access stays within a 16-byte granule. */
> +	.macro	CHECK_WITHIN
> +#ifdef ZAMA16B_DISABLED
> +	CHECK_TRAP
> +#else
> +	bne	s3, s5, fail
> +#endif
> +	.endm
> +
> +	.macro	CHECK_VALUE value
> +#ifndef ZAMA16B_DISABLED
> +	li	t0, \value
> +	bne	a2, t0, fail
> +#endif
> +	.endm
> +
> +	.macro	CHECK_STORED off, value
> +#ifndef ZAMA16B_DISABLED
> +	ld	t0, \off(s6)
> +	li	t1, \value
> +	bne	t0, t1, fail
> +#endif
> +	sd	zero, 0(s6)
> +	sd	zero, 8(s6)
> +	sd	zero, 16(s6)
> +	.endm
> +
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, trap
> +	csrw	mtvec, t0
> +
> +	li	s3, 0
> +	lla	s4, buf
> +	lla	s6, sbuf
> +
> +	/* ---- Loads within a granule ---- */
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
> +	LH_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0201
> +	RESTORE	s4, 1
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
> +	LW_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x04030201
> +	RESTORE	s4, 1
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 10
> +	LW_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0d0c0b0a
> +	RESTORE	s4, 10
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 4
> +	LD_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0b0a090807060504
> +	RESTORE	s4, 4
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 17
> +	LD_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x1817161514131211
> +	RESTORE	s4, 17
> +
> +	/* ---- Loads crossing a granule boundary ---- */
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 15
> +	LH_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 15
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 13
> +	LW_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 13
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 9
> +	LD_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 9
> +
> +	/* ---- Stores within a granule ---- */
> +	li	t6, 0x1122334455667788
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 3
> +	SH_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 3
> +	CHECK_STORED 0, 0x0000007788000000
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 5
> +	SW_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 5
> +	CHECK_STORED 8, 0x0000000000000055
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 4
> +	SD_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 4
> +	CHECK_STORED 8, 0x0000000011223344
> +
> +	/* ---- Stores crossing a granule boundary ---- */
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 15
> +	SH_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 15
> +	CHECK_STORED 8, 0
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 14
> +	SW_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 14
> +	CHECK_STORED 8, 0
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 12
> +	SD_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 12
> +	CHECK_STORED 8, 0
> +
> +	/* An aligned access never traps. */
> +	mv	s5, s3
> +	addi	s4, s4, 8
> +	LD_AQ(S4)
> +	addi	s4, s4, -8
> +	bne	s3, s5, fail
> +	li	t0, 0x0f0e0d0c0b0a0908
> +	bne	a2, t0, fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +	/*
> +	 * Check mcause (misaligned, or the matching access fault) and
> +	 * mtval, count the trap and skip the 4-byte instruction.
> +	 */
> +	.balign	4
> +trap:
> +	csrr	t0, mcause
> +	beq	t0, s1, 1f
> +	addi	t1, s1, 1
> +	bne	t0, t1, fail
> +1:
> +	csrr	t1, mtval
> +	bne	t1, s2, fail
> +	addi	s3, s3, 1
> +	csrr	t0, mepc
> +	addi	t0, t0, 4
> +	csrw	mepc, t0
> +	mret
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
> +	.balign	64
> +buf:
> +	.byte	0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07
> +	.byte	0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f
> +	.byte	0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17
> +	.byte	0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f
> +	.balign	64
> +sbuf:
> +	.space	32


