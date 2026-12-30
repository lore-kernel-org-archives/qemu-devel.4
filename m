Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A43C606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLcBmscU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSFHSaYh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xix85-0003ag-Fd; Wed, 30 Dec 2026 12:06:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix83-0003Zz-QP
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:06:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix81-0004qa-Bj
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:06:23 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGpvWk3646824
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=; b=kLcBmscU2u8JegY8
 Oh7LYYHpSgDKkrXXsf64RZPsaA466UvMfRVUxlR6Jnux0T3HwQ1czgsElZz+0OSq
 Hq7TEnHbxLGlRtcE60ToltIr79z8sB83gQ2cK2XGU0hHPJpHt1ml7C9CPEh1WVTu
 bNRB/H66lAoksFCyYD8WzeQQTOe/hnKuFD1HlItB1XtneNIm8ybHJx09ASDJgYah
 CVVZiRLnsHV04VzA+GXhEJu4kCrwVZgJR4/VhASWLxVxp4vzfJ1WrQ6HFRu/OPwy
 Gg9C2jFUWVWNSGRG7AEZXO+3f6VfTreLgBqyDRD1zGHURJrJf2HZvtPUhEbtXljw
 6wzw/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38eed-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:06:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9528b562a8eso1009635885a.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650379; x=1799255179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=;
 b=TSFHSaYh1hLxgie4Rv+Nfd4I4u04dfNFFI7qWDGmeNfEMmlKRVwcMc6WfsL0F1abuW
 bQBA9mlsy+jMvylAqbqweah5cU7BIGbd0QgFzrafn9Wp4UMz1nHG5/HiZtp5JdtARZLH
 1qEsc72MjWllUVLILDRBPtU1p2/wEaJnQmCe/KG78PKHPG7KEgzNPVhbQ7qHF5KRlc+u
 N4Tr9JoIzkVYmcMr7qBhydrjlSRwowV0R48rZOG71J+LSg7lZR5D4+EOZ8lnqEJ4eQg9
 +j8EdonZWpVFBirL7JCjBcKxJpcAZImvZ3AN3/WYHAXtlUsMCMX0scMEMuMEW7fTzA6T
 dSMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650379; x=1799255179;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OtKuEvSlP9pqvvcjF0TLQGeCjtBiZ8RXzMmLJD6c3YI=;
 b=13GI6wlQKTWXOiEpQQK2oBxIrV/5q8pxpQwUs9h6Rl1yrpzjcQgG6sdiEh08mPSBBP
 wmDyXGn9U/nyozE5ReekYuD1nb2zVYeHrTv4PqIG3B6oOht9szDqnHVatotaTtCiGjQb
 h9AjqgAKvteXRLkCQPP7j8YN0gm+MkBdBWa/skwdwY0ArNxAn/bDNHVpikJDK9zEwGog
 rxXspwR3lHJRukKjZQguzu2UhB1UcnysIFWX861X03ya032BMcF8JNVmef/00JUcEF6R
 DBNLBOx0mRnDWXs3+TeC5dJEsamqiPj3wUaH4to84ccRkKy0V9uBX2ukI3nXB0d749KG
 6aCg==
X-Forwarded-Encrypted: i=1;
 AL+hErEprCObZ8P5jtsUPRZdNvNVpRtQkccA6zJsKlmO4zKIqC+Es3RBwk1/XrmojHBc3fSPcSV4yHBEGPa3@nongnu.org
X-Gm-Message-State: AB4q+uGPZhO8FS7wdtTGYWkodYKN6ZnPEhK3d/gn9O/zWLhcw1JDCCGl
 6FKmqxey57nciPp8WjF5ukG7Wvl8SNGPbCJWJQAEFRd6LOabDb89E5X+zO/bzLC8eeDTopwgo/0
 vHBs0598RxgyMW9nATMUiywHsR1Y/4u2Ciw4qDAoLVQmzTOxfUF3iMcawJw==
X-Gm-Gg: AZFdTZdUUD7Gd83GdbWeA5ubGcvMA5jgm8KaBxvcyPrgxuvFycf7bHmBexxKG0Jfdkt
 ACMd94agn0aFI4e8vfBj0m16tGdzU+lhLDULuxItGo6h2IP0QU9BQupC16VKDRjKjBIUptm0mpr
 XeOXBLO+ebC1tLGmAIJHpRpmtg+8wU0170k4Stx2l05yvHrZ/54K+0GZDL7VnMd1EkL7yNSg5Fz
 9DYW4723VLZrB3w4P7Tzn9JhRUVoNmc3pB/JzBFxKX3pm5/qxrJhu8E1BvG19SPTlvlP058XqOz
 ZJ9PZ14sOCVs5oVVRjcJCiPlV+51LQsJDYYCzBVCqMlEqwM6CMS9/1gP2UWTcgWXCLmaQwqhuq6
 l64JAMtEQ+oCLPUjvB11MqJ+XPE/bJQLn0bZK2JgVpplRdUjlIDlNGKmjjPQ/50exkwZ0yYT6pG
 EPPHXeR4OSwoW8T2x5Tjjz
X-Received: by 2002:a05:620a:a802:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-9562d371625mr3656252085a.77.1798650378670; 
 Wed, 30 Dec 2026 09:06:18 -0800 (PST)
X-Received: by 2002:a05:620a:a802:b0:94c:9729:98e8 with SMTP id
 af79cd13be357-9562d371625mr3656245185a.77.1798650378155; 
 Wed, 30 Dec 2026 09:06:18 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95316516c2dsm2437508885a.10.2026.12.30.09.06.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:06:17 -0800 (PST)
Message-ID: <07ed72a3-596a-40a8-9246-8f35d40ae2cc@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:06:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: read sp with get_gpr() in cm.push and
 cm.pop
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179863545110.2173482.14206466289824852366@10xengineers.ai>
 <179863756839.2253480.13948169520580941934@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179863756839.2253480.13948169520580941934@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b353a0b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=TvOH_9qfAPfNRlD6NakA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2xnl7xy99GdU
 zDnHrtoyCZcgLPTvMPi7tlVCzPl8uM5gAKtbXQk4v4lMxfLUhudQBXaW/Lp7zTglVqLJmGHU5mn
 DZSfPscdnbAWU6YzgsAq4qoiYya+jbI=
X-Proofpoint-ORIG-GUID: bA2AkFiDqDa8qzEDZ4QFW4ezWMv40EFd
X-Proofpoint-GUID: bA2AkFiDqDa8qzEDZ4QFW4ezWMv40EFd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX0B3/Bv6sZopm
 PqXhAiKlqDbtvagTrxWI/VCTxvDb4blkDIglDMHlNB2lLhtpCoQ7tR2ACFaaM3by8lC2tpIpGjY
 He+zuD9lRLA1jutOA9u4hoG9yhnTMppYQzgSAebM72jPgzIVzt7PRwMLIvI8smfgN30zRrft+M0
 BoVUoIslGItRVOPs7gtUPWxbD+04ffXU8TkAQSMlxAeqZC47rdCVQPRkBE8ouCTMC0bdCarUIci
 CCf8EY6SbUz3WPgkqeE0MqZBJEj5ccekm4YBFKqZleAUPJEtgCl14eOIT8OAQ7fWiADkPSAKtvN
 mvmv/9JQ55HwdYYPlxtTnFIeU5GOahkIydRMpZMckeOFWP2mxQW3N+nEEaHEOOU60sSUVuw/wfQ
 g7ZytLjWEhQfr1NWCCN4+JTUD1XEYEVz2k00R/S6bdbEz6xe976RdSc7/6D0da2+Mb9tg/b0XFG
 +rbTD4md8BkDLRWBlRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 10:32 AM, BilalAli10x wrote:
> cm.push and cm.pop get sp with dest_gpr() and then read from it.
> dest_gpr() is for the destination of an instruction: when the
> effective XLEN is smaller than TARGET_LONG_BITS, for example an RV32
> CPU on qemu-system-riscv64 or U-mode with UXL = 32, it returns a new
> temporary instead of cpu_gpr[xSP]. The value read is then undefined
> and TCG aborts with "temp_load: code should not be reached".
> 
> Read the old sp with get_gpr() and keep dest_gpr() for the new value.
> 
> Sebastian Hesselbarth reported this in the issue and suggested reading
> sp with get_gpr().
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3979
> Fixes: 193eb522e408 ("target/riscv: add support for Zcmp extension")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 10 ++++++----
>   1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> index 71b4ca54..5270b071 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> @@ -179,11 +179,12 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>       int reg_size = memop_size(memop);
>       target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
>                                a->spimm;
> +    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
>       TCGv sp = dest_gpr(ctx, xSP);
>       TCGv addr = tcg_temp_new();
>       int i;
>   
> -    tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
> +    tcg_gen_addi_tl(addr, old_sp, stack_adj - reg_size);
>   
>       memop |= ctx->mo_endianness;
>       for (i = X_Sn + 11; i >= 0; i--) {
> @@ -195,7 +196,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>           }
>       }
>   
> -    tcg_gen_addi_tl(sp, sp, stack_adj);
> +    tcg_gen_addi_tl(sp, old_sp, stack_adj);
>       gen_set_gpr(ctx, xSP, sp);
>   
>       if (ret_val) {
> @@ -233,11 +234,12 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
>       int reg_size = memop_size(memop);
>       target_ulong stack_adj = ROUND_UP(ctpop32(reg_bitmap) * reg_size, 16) +
>                                a->spimm;
> +    TCGv old_sp = get_gpr(ctx, xSP, EXT_NONE);
>       TCGv sp = dest_gpr(ctx, xSP);
>       TCGv addr = tcg_temp_new();
>       int i;
>   
> -    tcg_gen_subi_tl(addr, sp, reg_size);
> +    tcg_gen_subi_tl(addr, old_sp, reg_size);
>   
>       memop |= ctx->mo_endianness;
>       for (i = X_Sn + 11; i >= 0; i--) {
> @@ -248,7 +250,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
>           }
>       }
>   
> -    tcg_gen_subi_tl(sp, sp, stack_adj);
> +    tcg_gen_subi_tl(sp, old_sp, stack_adj);
>       gen_set_gpr(ctx, xSP, sp);
>   
>       return true;


