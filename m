Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC80606A698
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oid6Oca4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQUzY+aO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi9Qj-0000rI-0x; Mon, 28 Dec 2026 07:02:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9Q4-0000mC-Lo
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:01:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9Pz-0001a4-TE
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:01:38 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBr7dl1911465
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 12:01:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=; b=oid6Oca4tbsBsZuK
 yd0r5YlEHn+RBs09hiLSq5u1tvDrPxblGZcy3WcskHm3b0aSy8B3KJBYQwMAFCRj
 cwIy2bWal3QCSZ95IgHqOG8693RpBBjhi+yk45WxnVGYwxOkQFaAdLJRIxpXe21H
 V7P2CyHQuL9Z8/wuww7xaX+35+9zLY6mi20DmDcqsuqIjhzDDFinwR+4HTZ2an1M
 TbVKxJLg9TeCjBYTVnqQKw5LeciV0w9hUpt6d+3jolxplBLAV2ef1NKOpBbSa0mH
 Iuu1Gf/d1IQzd2AUuRKbPOpG2PMjuPdsZ42J9S79fjMXHJuO5BeH1FTqb6rf3JCo
 JbxIDg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfn19k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 12:01:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602bc25cd4so54877451cf.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 04:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798459288; x=1799064088; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=;
 b=FQUzY+aOXQc+tTBUWp2j1An/YNwygKGR87C4a1IjCYFcUFLx1vOAQSY9Tl6ImDItq7
 gvKtFY+KkrwuWrJTACV7Gou2W71xbqXfboGtptanZKqi43pl/TlbwyqtRh4l4yW6Qmwy
 o0CSNq3og99DXVE1/z+cYVhCY1We1RAvPhkRMmWeY+QNaJcXlvjVhABMaiDG5hyQGjqB
 TjJ9Vt0c53x8+BHzuopnLy20QtOWBu8x27ID6ArDzxNsDJpPL2cijj3tUhqVjN2p+q8H
 oTR6mTfhvrd/aZB+TcXZzytJfcvNCz4kH2/V63ZvNjgJon1MSK1NjLuRws/6Wf3K/+yn
 WKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798459288; x=1799064088;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=;
 b=AR/fTgSWWujInAWbCDFkP+NyAt9QZ30n0Y6ggisIMPwJBQQkU3y0sx9rOhffJzIYxl
 er6I7MzCX9azULaiJPv3GwMYcDaKHBMdu5rF8zOK6DDoU4giqugYWCpQKsS0LymKeKxI
 HRLCBgUSnzz7eezYg/Mavk2JBv5yGVhnLfxaUcJWQWWQ+/JYd1LphcsRHiXbkgCxBPDx
 zFJ+zgmkRuSl4jYY5wVbCdOPrQSA0SBdiAo2fDIrj8MWka72ZYc1I8eKMBzdogp6MNDr
 CPzE3ql8H951Rsn47rfykLo101qoSHnYi1jwmT14ceUb5oMKqNhc2JgoKcz6BHbXOU9x
 R/4w==
X-Forwarded-Encrypted: i=1;
 AL+hErHrZfA1on1HThOdaskTTEUxttWQl6nN5XyWeopvAOsm2wXK0ykrUiavDYJ8ER/a0XrMT3WaUDX9kQ3B@nongnu.org
X-Gm-Message-State: AB4q+uEBYBg7eb4UfPxOME2d3BU7Sl7sTEfadiJMIFXIr9Iw3N5PVUYb
 7E37LbG6jK9tLKfhQBX53mlcIUFp/ZS2rz/Iw9KR5BjW3TC3h+rEiLUThV963HxmzuPPC63+lho
 L+osjdOgZVrPvoLT8nmutyIOKYQ0MBM8KKEkLfKL5d/hSyprEClJlXLPbWQ==
X-Gm-Gg: AZFdTZeZgmcwg/lzHFQmkypaWNfkD6T8C5We1SzCuJpnhWoY4EhDhwMacT7EW4DD/ca
 c22o1R9KU84pzryoT2zEif0KQ03PZ6HFrRb8xSYMOS4clQ19Oi+hFdjGzJ+g6nOQWCzLt5Kgt4Q
 VlLzOQkM2Fy0ZaBeiO61BY1A2mMz4hp7QMapN245FQIwTqqZeyx7Zw6QwRG/+jl2Hmj6A6SKaw7
 TZOhC4njKQAryNwZqGeoxhdu/jbk63BXR/xF1jOr4WOi7jWzmOQjE5O0S2oQvhsAak9CYyjmzlV
 JcJYeD3ILhY6oI81aBrIPEaYvibUxluNhBL5p2Ym90Pq0vyuJ2Re84Tgw3UGfbdPlGM9HgRfHxa
 dDcIzqIFW08ohgMD6HjUecVwGlvWQY0I9bB4U3OoWFDy2rBHMnXOkW+w7iPHAu6tw3ExXbkhKAj
 F4IlhSI+Q0VemNAtKhGt/q
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id
 d75a77b69052e-5608f46b2d3mr316744351cf.32.1798459288047; 
 Mon, 28 Dec 2026 04:01:28 -0800 (PST)
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id
 d75a77b69052e-5608f46b2d3mr316743651cf.32.1798459287432; 
 Mon, 28 Dec 2026 04:01:27 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607be11020sm192788371cf.10.2026.12.28.04.01.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 04:01:26 -0800 (PST)
Message-ID: <455ba160-6ac9-4ad4-84bc-b9f6f1e06b25@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 09:01:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: gate ziccamoa on A or zaamo
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
 <20261222-ziccamoc-v1-1-bbdd8cb24e8e@baylibre.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261222-ziccamoc-v1-1-bbdd8cb24e8e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX3mlGOaQNrflI
 vI7PM2wLWdKM0zCyKZ80QU0yi6rmQRFrMIc3vdG0mnrC0acjF23MKV6bPGczA8EN3sLOH0caY1V
 NbBGHs6pfKGHrZPIcOOjontGVLdkxqm+XuFg1qusXm0c1m0ia9LUXjPJO2Y2ynrz2/4dClOTHpB
 bkWInAkoUabu0JQXlBYEEW9C1aroMzfo9PPNtXUZbgvk5PXgcN9RPkmF7i7PIgpECYMdSDNJI9o
 NUimfalFtSztXLLZcilC3N7epV3SCIwXz9WbngPTZXiHOTWIaLXihkSgW8SV5ZYnh1Ethz0tRFq
 HpF8d/isTU/fjU+vk3MbVOnTN7HrESsAcYkz67W5BwndVj+CsvHp8ydBlj+m/DUGlnZ8TEGI8tk
 aLM4dj+MgfPh4wpUVT6f9XZYzHOr2GDtLJq/hg4Cq1kLWRYbAW/dWYUuygK8lllcOz308vXI4Sq
 4p6gHr07Wy9xncX19LA==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b324f9a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=xvfqbYfxAAAA:20 a=HwFc7jivAAAA:8 a=IpJZQVW2AAAA:8 a=wSg65gezt0APhKGw5bEA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=kr7TZk85JJIQSqC0cl8G:22
 a=IawgGOuG5U0WyFbmm1f5:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: ucPFWLpORu_JkZAEdXivZL6PbNNcPIZv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfXwvGyPhLzSQlX
 pFKIAB6UPVlNw9w6jSBQjVPyVbmLNzm4oGwUXBTN3d1YD9OcatkyNNowMgc5+V80CRxnfyIvIMH
 IQRdntnLwTIJfRQy4HT6dhleGXPdI9s=
X-Proofpoint-ORIG-GUID: ucPFWLpORu_JkZAEdXivZL6PbNNcPIZv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280045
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 6:13 PM, Trevor Gamblin wrote:
> QEMU advertises ziccamoa on any TCG CPU with priv 1.11+, even when
> atomics are turned off. The ziccamoa extension requires zaamo[1], which
> along with zalrsc comprise A in newer versions of the spec[2].
> Advertisement of ziccamoa should therefore be gated on zaamo. However,
> QEMU's minimum for zaamo is priv 1.12, so gating ziccamoa on it alone
> would mean existing CPUs like thead-c906 (1.11, with A extension) would
> lose ziccamoa in their riscv,isa string.
> 
> With this change, CPUs without A or zaamo no longer advertise ziccamoa.

I appreciate the intention here - we shouldn't break existing CPUs if we can
help it. In this case though I don't think it can be helped.

What we're doing here: ziccamoa is now "RVA || zaamo" in an attempt to not break
CPUs that uses priv spec < 1.12.  But now we're adding "ziccamoa" to all existing
CPUs that declares RVA, like sifive-e and sifive-u, priv 1.10 CPUs that predates
ziccamoa itself.  In an attempt to not change the riscv,isa of thread-c9067 we're
now changing the riscv,isa of at least other 2 CPUs.  I am not sure if this is
better than what we currently have.

Even if we amend the logic to something like "RVA && priv_1_11 || zaamo", avoiding
changing 1.10 priv CPUs, we're still wrong spec wise - if ziccamoa depends on zaamo
this means that ziccamoa itself is a priv_1_12 extension.  Its current priv spec
version (1.11) is wrong.

If the absence of 'ziccamoa' from thead-c906 riscv,isa exposes problems, that's good.
This means that software was doing something it shouldn't and it was counting on a
QEMU bug to make it work.  We have conceded on certain cases (e.g. wrong DT names
for interrupt controllers) and added deprecation notices and kept the wrong code
along with the correct one and so on, but that's an exception.  Unless proven
catastrophic the priority is to always fix the bug.

My suggestion here is changing ziccamoa declaration to:

 > +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_12_0, ext_zaamo),


I.e. fix its priv version to 1.12 and enabled it every time ext_zaamo is enabled.


Thanks,
Daniel





> 
> [1]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoa.yaml
> [2]: https://docs.riscv.org/reference/isa/v20260120/unpriv/a-st-ext.html
> 
> Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> ---
>   target/riscv/cpu.c                | 2 +-
>   target/riscv/cpu_cfg_fields.h.inc | 1 +
>   target/riscv/tcg/tcg-cpu.c        | 8 ++++++++
>   3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 68ccd67acd..57526ae118 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -167,7 +167,7 @@ const RISCVIsaExtData isa_edata_arr[] = {
>       ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
>       ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
>       ISA_EXT_DATA_ENTRY(zicboz, PRIV_VERSION_1_12_0, ext_zicboz),
> -    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, has_priv_1_11),
> +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, ext_ziccamoa),
>       ISA_INTERNAL_EXT_DATA_ENTRY(ziccif, PRIV_VERSION_1_11_0, has_priv_1_11),
>       ISA_EXT_DATA_ENTRY(zicclsm, PRIV_VERSION_1_11_0, ext_zicclsm),
>       ISA_EXT_DATA_ENTRY(ziccrse, PRIV_VERSION_1_11_0, ext_ziccrse),
> diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
> index 85fc3ad8bb..ebd7694ecf 100644
> --- a/target/riscv/cpu_cfg_fields.h.inc
> +++ b/target/riscv/cpu_cfg_fields.h.inc
> @@ -127,6 +127,7 @@ BOOL_FIELD(rvv_vsetvl_x0_vill)
>   /* Named features  */
>   BOOL_FIELD(ext_svade)
>   BOOL_FIELD(ext_zic64b)
> +BOOL_FIELD(ext_ziccamoa)
>   BOOL_FIELD(ext_ssstateen)
>   BOOL_FIELD(ext_sha)
>   
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524..561371294d 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -513,6 +513,14 @@ static void riscv_cpu_update_cfg(RISCVCPU *cpu)
>                          cpu->cfg.ext_ssstateen;
>   
>       cpu->cfg.ext_ziccrse = cpu->cfg.has_priv_1_11;
> +
> +    /*
> +     * ziccamoa guarantees that main memory with cacheability and coherence PMAs
> +     * actually support arithmetic atomic operations for the A extension, which
> +     * are implemented by zaamo, so gate ziccamoa on it or on A, which
> +     * implemented those operations before being split into zaamo and zalrsc.
> +     */
> +    cpu->cfg.ext_ziccamoa = riscv_has_ext(&cpu->env, RVA) || cpu->cfg.ext_zaamo;
>   }
>   
>   static void riscv_cpu_validate_g(RISCVCPU *cpu)
> 


