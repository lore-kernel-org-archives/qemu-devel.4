Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68A7606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1jgaNuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllZ/QVi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xid6J-0001PU-5D; Tue, 29 Dec 2026 14:43:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid6H-0001OQ-7D
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:43:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid6F-0003ft-0Y
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:43:12 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJaVjJ3730069
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:43:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=; b=S1jgaNucSsBiItA5
 o+CcJ4J/MGJIyMSYSWdKr3shxnjRwdqyTtqf0fGqLT+YByqXy8Hf4ng7uBbjN7s6
 c34yJ5i7H361j8O+73sr601aM176xDYds9VP8c1kpTkcdjXahUCmnJMpWQ3DCDp9
 HniIIsgjwSNX46Xh08TkT46K0KscbXXmdjv0IpVtdUmgzXsdoaMWPkpbbnFfiuqj
 T2KMKBZXE/WAgYxFfe0p8n8msaa9qTtw397U5qgY461WLotBNGCr6FEkR01Qrc0j
 PnPmrB51Cms5+ASQV1TloBEBOqD5hr/hV60tThDBvFNN+pNdXc6huC+qAnmvDlvd
 R3ZIJw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sc13u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:43:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55f803d850aso9285771cf.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798573388; x=1799178188; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=;
 b=dllZ/QViz9sPzi3d7Ro69q0MBaHYsCNxNqGldMNmTXZBFZ7y12CsNdmz85vY+EqhvP
 GFWsmgDu9T+uOxHoCm5VGxAAX5O4HPe+P8UtiZFwLDEkX5Mx/9RTo7N+F+L3ZPW5TEIQ
 NEDwIyoglkd6RI9qZHmb7wO9GuyfraFOUCxMdcNonAv3G7rqkBsuGY2dQ1MxxEKGO9NX
 J5NLHWdCrVhIuZLhBGtwGO3+bgLsTFD+tqo95mneGAEp+2rNc9nWmNZz1A3ofGAZ/wPa
 1LMH5sNWciqPm++3z+CxtxmFyBeJlgD2fXfclOd8YzgqgLCRkOgN90GUtF2VtJMDwsOJ
 AG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573388; x=1799178188;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G9+mEk7KN5ycK7dM+lx1N8mdflahPfM74T2Qog82RUo=;
 b=K4W/jcJU2zj82wfKYo/MQeJRcPZXA283yQhA+YHVwbmg9ppGR0Y093Bg8dbmDS4Bg1
 fbH11Lyn0UfuOIOPb4zKjxjknBg2JPCXQSnAUMb6e/IRqm3Mm2pl5A2GOhFP6VVASQh4
 qi/hAdQ6ZXA0T/NcYf6HkvNSPs6+Mofg+AgGVVhUxU41kq2M1cTjqkzOANlvw2Iix2Bz
 gtf36bMtTCLZHz4dnCYsCzGisbKQZY9yecO5H400CpnhAH4c6dIMWuPuefxWllfl4XDh
 NEtqz9LowHTlmbfimLAN29sxK/wjT8IfqtSjY38tIgNyD9Powub/gwOSyF7Q9DjL5Yrb
 0n/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE5vvmhwxFOIJ9v82sHlU2YTEiQVA/DBwhhWlcQBgV24hlqhcaplcDaJNNfPpGd48+kP97N/0JwEyhB@nongnu.org
X-Gm-Message-State: AB4q+uHkHPr0BZwPczEWkXrqXutLXH7AkjnP++zmrCDagsx+AgGg9s/D
 LNBHaw/prQ5cv2YrWitezb680YQSBFIx4kWSihqcd2uMRB7z/41FjC5x52t2DNZlAE9tw0c4BEo
 A5rXdKh8GAvvPQh+qlS0rFOV9zvPVel+rQNmc1F6vIaBmF0hjTWt+2YrpNg==
X-Gm-Gg: AZFdTZeOcvk4K04uA7mVns7nLfoXaL0em9foX/SR8cBnCe1sObluG5MWEHK93chMzN2
 wHtdVd9OVzuahG6hzB8Ijw4RGvUN5U6pWeJSLNYfZfZNsHs/gWuKGMzHnRVZKL2FJbTqVQ9KANl
 OcDC4CKGHGe7JE6ZhR8ULUbk2BlLW0S8HIYyQN8K8Bfa8YMxw6qHQJpdPPOfpOiWja7pLnA/Xer
 87wUrp/UEkQlVtCJRqyv/7ocbxoLZ/IeNfEMoHnP+HYtN6NGJKrz1EYhqW/YKwgSFpd4AfE1Ncj
 0C7dr7iik+doFO5JyTroMgoXB94gci2v1vYzzxO/85PXtN0khXP4fMp3zFxtu1fFZavlOUSHxX9
 eauK+Q+3Ee3qvrIkWfPinr5m+LlFMVyJr0CsQUJBs2VVfQG1n/9TBYwMXhSQH984XWQYazZBm7S
 AUoOSOiJNWLQDCIneoYe/1
X-Received: by 2002:a05:622a:8c09:b0:560:3a9e:a03 with SMTP id
 d75a77b69052e-5608f4a2d15mr376591781cf.71.1798573387795; 
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
X-Received: by 2002:a05:622a:8c09:b0:560:3a9e:a03 with SMTP id
 d75a77b69052e-5608f4a2d15mr376591481cf.71.1798573387327; 
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a6824a1sm249874371cf.23.2026.12.29.11.43.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:43:06 -0800 (PST)
Message-ID: <bbb73bc3-48fc-40d9-b3bb-f8739103e505@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:43:03 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: zero-extend rs1 for vclmul.vx and vclmulh.vx
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179846936839.1086697.10536346900533047019@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179846936839.1086697.10536346900533047019@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfXzc8r+jGBLXT8
 XGz2N3MDr3FMWuQmg1Vxrw4e7pNkbKTpTSpz9hSPUncE/trkS1n6fhgvPzNeNXEtaMMRvmDdO3Y
 rPLRi3Y52QPnMGKyVaj7aUpKxNItXjw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX/r6qP+uQ3ZVh
 LRKCD1ibj9dbI8tqSDHqd0+ja/iQZRa9LfoXaoVhzX4rBDN3M3UBz8FThHJJ4cSiSiMPwRQbW1M
 SL7X53mNxq4GhQlqxXKWVUp91ARylc7qePUEkDdLm6e9L/76+g8n2JOEFLaQxpHAUir3E2AlnxG
 8aGeKDct7q9kiOn9ArGdVnxM/J/tBiv+duWt6sYqbktLr3V8DmQclYjAtYaIHHcTeoVVH5PeB1F
 sxYn7kmWRPV6oFBDc6Jd3Oxe+ObTaY/2UBNgrZn2Dg4tCEBlwPkZh+PHcWtdMBAJCPmc4En5Ts+
 L0JUWPLqcpFHwmqY8AulvRyHz3uIueQ7nWQjfr4eubI3Ln8i24crA/6qsOQIPog8zKKer7DXzJM
 kqH269JE769qOFQLsEibpHBK/loDZaVvIUQwG/EhvxBjEIIMSyGzBgVyrWFyIff8iFY1bun+S0y
 Ia2cTJDWiLMyZt3hkKA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b340d4c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=NfWdyXRC_9tHwuUdE7MA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: mTdUYrg7VZAG8BYBQ7oXmXE3cKe-SAPq
X-Proofpoint-ORIG-GUID: mTdUYrg7VZAG8BYBQ7oXmXE3cKe-SAPq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290078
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



On 12/28/2026 11:49 AM, BilalAli10x wrote:
> The Zvbc spec says for vclmul.vx and vclmulh.vx: "If XLEN < SEW, the
> value in rs1 is zero-extended to SEW bits." This is different from
> the other .vx instructions, which sign-extend rs1.
> 
> QEMU sign-extends it in two places: opivx_trans() reads rs1 with
> EXT_SIGN, and the OPIVX2 helper casts the target_long value to
> uint64_t. So on RV32 with SEW=64, rs1 = 0x80000000 is used as
> 0xffffffff80000000 instead of 0x0000000080000000.
> 
> Add opivx_trans_ext() so the extension can be chosen, use EXT_ZERO
> for vclmul.vx and vclmulh.vx, and read the scalar as target_ulong in
> their helpers. Nothing changes for RV64, where XLEN = SEW.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5283
> Fixes: e13c7d3b5bfd ("target/riscv: Add Zvbc ISA extension support")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvv.c.inc  | 13 ++++++++++---
>   target/riscv/tcg/insn_trans/trans_rvvk.c.inc | 16 ++++++++++++++--
>   target/riscv/tcg/vcrypto_helper.c            |  7 +++++--
>   3 files changed, 29 insertions(+), 7 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 98573492..a02bca09 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -1377,8 +1377,9 @@ GEN_OPIVV_GVEC_TRANS(vsub_vv, sub)
>   typedef void gen_helper_opivx(TCGv_ptr, TCGv_ptr, TCGv, TCGv_ptr,
>                                 TCGv_env, TCGv_i32);
>   
> -static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
> -                        gen_helper_opivx *fn, DisasContext *s)
> +static bool opivx_trans_ext(uint32_t vd, uint32_t rs1, uint32_t vs2,
> +                            uint32_t vm, gen_helper_opivx *fn,
> +                            DisasContext *s, DisasExtend ext)
>   {
>       TCGv_ptr dest, src2, mask;
>       TCGv src1;
> @@ -1388,7 +1389,7 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
>       dest = tcg_temp_new_ptr();
>       mask = tcg_temp_new_ptr();
>       src2 = tcg_temp_new_ptr();
> -    src1 = get_gpr(s, rs1, EXT_SIGN);
> +    src1 = get_gpr(s, rs1, ext);
>   
>       data = FIELD_DP32(data, VDATA, VM, vm);
>       data = FIELD_DP32(data, VDATA, LMUL, s->lmul);
> @@ -1408,6 +1409,12 @@ static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
>       return true;
>   }
>   
> +static bool opivx_trans(uint32_t vd, uint32_t rs1, uint32_t vs2, uint32_t vm,
> +                        gen_helper_opivx *fn, DisasContext *s)
> +{
> +    return opivx_trans_ext(vd, rs1, vs2, vm, fn, s, EXT_SIGN);
> +}
> +
>   static bool opivx_check(DisasContext *s, arg_rmrr *a)
>   {
>       return require_rvv(s) &&
> diff --git a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> index 32255d3a..d86ddda8 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvvk.c.inc
> @@ -58,8 +58,20 @@ static bool vclmul_vx_check(DisasContext *s, arg_rmrr *a)
>              s->sew == MO_64;
>   }
>   
> -GEN_VX_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
> -GEN_VX_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
> +/* If XLEN < SEW, the value in rs1 is zero-extended to SEW bits. */
> +#define GEN_VX_ZEXT_MASKED_TRANS(NAME, CHECK)                    \
> +    static bool trans_##NAME(DisasContext *s, arg_rmrr *a)       \
> +    {                                                            \
> +        if (CHECK(s, a)) {                                       \
> +            return opivx_trans_ext(a->rd, a->rs1, a->rs2, a->vm, \
> +                                   gen_helper_##NAME, s,         \
> +                                   EXT_ZERO);                    \
> +        }                                                        \
> +        return false;                                            \
> +    }
> +
> +GEN_VX_ZEXT_MASKED_TRANS(vclmul_vx, vclmul_vx_check)
> +GEN_VX_ZEXT_MASKED_TRANS(vclmulh_vx, vclmul_vx_check)
>   
>   /*
>    * Zvbb
> diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
> index 9a0d9b4f..967a1e7f 100644
> --- a/target/riscv/tcg/vcrypto_helper.c
> +++ b/target/riscv/tcg/vcrypto_helper.c
> @@ -52,13 +52,16 @@ static uint64_t clmulh64(uint64_t y, uint64_t x)
>       return result;
>   }
>   
> +/* rs1 is zero-extended to SEW, so read it as target_ulong. */
> +#define OP_UZU_D uint64_t, target_ulong, uint64_t, uint64_t, uint64_t
> +
>   RVVCALL(OPIVV2, vclmul_vv, OP_UUU_D, H8, H8, H8, clmul64)
>   GEN_VEXT_VV(vclmul_vv, 8)
> -RVVCALL(OPIVX2, vclmul_vx, OP_UUU_D, H8, H8, clmul64)
> +RVVCALL(OPIVX2, vclmul_vx, OP_UZU_D, H8, H8, clmul64)
>   GEN_VEXT_VX(vclmul_vx, 8)
>   RVVCALL(OPIVV2, vclmulh_vv, OP_UUU_D, H8, H8, H8, clmulh64)
>   GEN_VEXT_VV(vclmulh_vv, 8)
> -RVVCALL(OPIVX2, vclmulh_vx, OP_UUU_D, H8, H8, clmulh64)
> +RVVCALL(OPIVX2, vclmulh_vx, OP_UZU_D, H8, H8, clmulh64)
>   GEN_VEXT_VX(vclmulh_vx, 8)
>   
>   RVVCALL(OPIVV2, vror_vv_b, OP_UUU_B, H1, H1, H1, ror8)


