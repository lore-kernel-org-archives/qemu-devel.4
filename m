Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C22606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GhC5+wWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TW+5b5C1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xirhW-0002Hn-MB; Wed, 30 Dec 2026 06:18:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirhU-0002Gv-QV
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:18:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirhT-0000bb-8u
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:18:36 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9mUjN1405972
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=; b=GhC5+wWZ5YH6VMXg
 WAfGvkIOV73mL26SzxJjl1O4NfznewuKyildNIv1c5FcdMRWVlqu7jklkMy7gOHf
 SyVvq15iO0NHATpu62tkL/DJDiyMkGsjrHhHWWE67Ezz0+PCxXJJK/KbdriDIN6K
 fOglW+iRP/Pyx2AFxzwBRf33QsDozvR0EygCuLLZNyD7oTH2FZgRu876QpsgLFhz
 5J+smAE+kI5Uwo27IJYbB7BMsKLrokqfa6Npc5UazkKhU2l1ZMxGSWSTd7fCSTTR
 IsKGvejkJw20SuHklYbXlT0HgSFj9N7UpNWKw2JF88Rsiw0yoBkHaNsEiBgVI/fZ
 9wzOjA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuays4uj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:18:33 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9249fed06dbso134458746d6.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 03:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629513; x=1799234313; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=;
 b=TW+5b5C1LFuPsSgW11XF0KNronuOwgctCZRoSjgf8eq1K+mevxIBYcB1HcqmQfldyY
 f2c4PC5+TDNv0i1b11n7Hn+nPm8zz5NcUOqC1dw09oszipHNNs3/rQivlVsYK0d6V6A5
 r6BIFk+mGNWeEvINLJ5qFd/tIyNBSAM4U441tKgw0vejcurZH6Oe29T9hRyF5JW5TmG7
 L0jb7XpWbwUvCpXIYMLameOsTxcVCvjfhEFignWYN00X6v//Jf5CwPud7unDGCTc8LKj
 Aij+5RXRou7n25f6xOr93OIBwhuHghL0AyBCQqKLvtPo5rmSErniirAbGcty9CDZ6dzP
 g+Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629513; x=1799234313;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=;
 b=KS8xvwJo2zpxLxAnl4bz4P0mutOvW6R8HaHsTM+tZ14BqQ9smq3jzH+WPXXhaaqBwG
 Rp4tAeLgw1XRzTGMeuxDafxf5drpGDkExPMyM79LQYM5rp48YB7q96C1fQpjRFUy+LhJ
 pmgtlK7MwckD6V6Ca7a559gDZnFVUt/0vm/EhsGtinzULSmz8RNAZpROT2eupEnWTPgY
 AxwqLVMNI2H9XsBtL7TBvEX9wkW1mHASY8OGfTK1iJkxwM0KU18eWO2JBq7UX2Bq2RhR
 isfPOxZr8PABdb7K9Jxn77iF1YugKW+RjHeIe/Xl9748dffzctgGCMJHl/goZtLvNoFG
 9JFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLEsT8rbAziylV8mWv0Hd2vylmvskBM4H29w9sKqBnu6KxFLP++tU9abUobQwsXP/vinmSeJvMA9ZH@nongnu.org
X-Gm-Message-State: AB4q+uEINQ6J/36OhK614tCqfJa1zxQMhiOsDn6Xzo8dPKL8spwCOlyH
 GtksBW/DA/3U4iLHHLBCpun8NUAO0bDVjAdBirwNAgzujsPHTs7Obmwd18xhLo1Ul2x8HlLAK9R
 GPnvTGYxqOerXvXhLTfZOUnrSV4ItxRSyBNmJNS45VZmJlgzqKyhVTB446w==
X-Gm-Gg: AZFdTZeaSjfTxhx2pD/KGr3aTR1VbKoIn3u197/XRFzaXC63vldHAB9OOW7pmEksCtO
 oKQ/KirXl2OXO6lCUlMSGny1UhS2mrBhuFecXM9E06gcVeQ9zWFmyrJondIx2efM9ByGm2E83An
 8M4TGvoqhBB31OHP1wqeJTf6oATZT/IpaX59tXNJgf7jFY8lPaIvTxbNkRBmQGA5c3RQBuqL2kZ
 FFv1jYYZ3XsXTUPjWvf+tfxCwtOSGDWC4eCUCYmTzZriBOas2pop8qFp1/97e1g0sSjgNRrlKlD
 d1k5HtFWPQQGMrAQ5Vtzv/pjyrUO4ped9GsbxH1aQGX7Pp6Ky10Xu0pZPtdjl96TF5a+ZpcucqN
 uxyL7D4GLisaY5cWnmfCApfyY1RjanUPRQp6WmaifbrjIjWBsoNQLzN7L2zDhudHOPLh+pXzdhH
 3sHYWzx14zKzQ/+RAUohQE
X-Received: by 2002:a05:6214:62d:b0:922:4632:114f with SMTP id
 6a1803df08f44-9249fd93b67mr470127436d6.47.1798629512769; 
 Wed, 30 Dec 2026 03:18:32 -0800 (PST)
X-Received: by 2002:a05:6214:62d:b0:922:4632:114f with SMTP id
 6a1803df08f44-9249fd93b67mr470127216d6.47.1798629512376; 
 Wed, 30 Dec 2026 03:18:32 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-926608ba563sm150093386d6.11.2026.12.30.03.18.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:18:31 -0800 (PST)
Message-ID: <a5617700-ecaa-4516-9741-26556d140195@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:18:29 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv32: Test VS timer interrupts when
 toggling STCE
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX12gO/TtXjZeO
 9tuEe2thOS5oh7jfQK1RykraD2Bu4zxeU8kHHequRxnXFeWr/L0cTXlmiT5ctCg1s9bH6W7+/Ma
 CiqBCGOhii5zxzzFZ9UWvgPSPZhnRXI=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34e889 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=jweOamKI70Yv1TbffVoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: kAyJQALWGVjZwgbuu80edVwJwRQGdRbS
X-Proofpoint-ORIG-GUID: kAyJQALWGVjZwgbuu80edVwJwRQGdRbS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX/DZ55pWSP/1j
 /rJAG49n6kbhfEtmTcOPsgO9SChWPjgwZqyg1U4iB83ScCJkXHg2Q2/Rsl1FWXEeftrrnrr23kp
 ulr/Xpi9tvgQJefpG94odC9PBxygAyA40aCu1wqt2Z4Yhz+WKl0pA+C/4l8RQVYU+CTkYvnHW3q
 kPclqaPWvxy/AFs3RanwCHb8Dx43w01iSV9fphWx1dhftL5BMKn6DuWQPE8u1r7xb/mDK/7Za5Y
 JCn7itznWy3aC28MRMm8ySFhP8448AneHfoDDGTPLz/SbS31Y9XSrN6AxEEOq7P8D87VE5bMtBM
 ltvGS2FEdlmAPS8NjCNBJpd5ITC0XTP82efBpkQ/cizoIiBOp9R/frfRQ5AjI5Oo7i87sHVS7Vz
 1B9+J+haozROn2evqBGt8JlYz4NayKMBlvlZ3diqWuWGlMhpYSEQGqIkXi1uy0W95MgYN0Rr1pz
 yirdfieFYcEVnXkL6Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300042
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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



On 12/29/2026 8:37 PM, Xiuyuan Zheng wrote:
> Add an RV32 regression test for GitLab issue 5146.
> 
> Set vstimecmp to zero while henvcfgh.STCE is clear, then verify
> that mip.VSTIP is initially clear, becomes set when STCE is
> enabled, and clears again when STCE is disabled.
> 
> Avoid rewriting vstimecmp between checks, since doing so would
> trigger a timer update and mask the original bug.
> 
> AI-used-for: tests
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv32/system/meson.build   |  5 +++
>   tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
>   2 files changed, 50 insertions(+)
>   create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S
> 
> diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
> index 44388af..400a93b 100644
> --- a/tests/tcg/riscv32/system/meson.build
> +++ b/tests/tcg/riscv32/system/meson.build
> @@ -23,6 +23,11 @@ tests += {
>   }
>   
>   tests += {
> +  'test-henvcfgh-stce.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
> +
>     'test-mstatush-mpelp.S': {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
> diff --git a/tests/tcg/riscv32/test-henvcfgh-stce.S b/tests/tcg/riscv32/test-henvcfgh-stce.S
> new file mode 100644
> index 0000000..5eacfe8
> --- /dev/null
> +++ b/tests/tcg/riscv32/test-henvcfgh-stce.S
> @@ -0,0 +1,45 @@
> +/*
> + * Check that toggling henvcfgh.STCE updates mip.VSTIP without another
> + * write to vstimecmp (GitLab #5146).
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define ENVCFGH_STCE (1 << 31)
> +#define MIP_VSTIP    (1 << 6)
> +
> +	.option	norvc
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, fail
> +	csrw	mtvec, t0
> +
> +	/* Set an expired compare value while the VS timer is disabled. */
> +	li	t0, ENVCFGH_STCE
> +	csrs	menvcfgh, t0
> +	csrc	henvcfgh, t0
> +	csrw	vstimecmph, zero
> +	csrw	vstimecmp, zero
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	csrs	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	beqz	t1, fail
> +
> +	csrc	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	li	t1, 0x5555	/* FINISHER_PASS */
> +	j	finish
> +fail:
> +	li	t1, 0x13333	/* FINISHER_FAIL, code 1 */
> +finish:
> +	li	t0, 0x100000
> +	sw	t1, 0(t0)
> +	j	.


