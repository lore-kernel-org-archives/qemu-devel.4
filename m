Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4528D606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BttHFQhC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EPGjrd36
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xirfD-0000sz-HL; Wed, 30 Dec 2026 06:16:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfC-0000sT-9f
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:16:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirf9-0004ah-TK
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:16:14 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9lvhT1405343
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=; b=BttHFQhCSiOCKITe
 1WciddvqaK/0o4j21pXSTVzIObZ/fT9hI6fusxsoyhHyLzNXgpOtTI+AhfiyOAmf
 D8pU4KnGmRUAX8AvpZJl2v2PAN1A77rsBwB7MACUqj7ITKAzfeLmQhaJL2fDUtyj
 CkyQZHEI4fyfsTCcChg/heR9gEwcGPHTRa6dHQAXFom6Sb6jstrnBFXa0vFA9yjy
 ocquVOyChffP57DCF6UEcmAHqkxuOx+oiQ/JCoULMwZB3aC5HUKJrtgwCwaTrjUr
 APUNs+NQdbaTLeUktNmBZlsAUtPYmbDru7tD9kf9u8mqkQlLF0bkvheSWWgiaafE
 cQYQNQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuays4mv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:16:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602c9d9e1aso86261031cf.2
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629368; x=1799234168; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=;
 b=EPGjrd36Pi3gL+BJFal6Hya64QoRrH/feIdy4Nf9/5yrfLgciHtnfYFktdE7a3ty2C
 Z9XCdsuETAzZ31ZAkf8V/w0RaedmNPslxY+sfFPYENthuLffbuHuJjh6eTgK0ZFz8kL9
 BxOuaOYLr4POlMorJQyvndMdb1Md1Ng5v+kdGlN5uoZa8DSlzEbJnDMtTkcyB4LPNEcq
 VGer/oaF0fI7T83er10uJC4/X6s/I4Qr7cF/MIYdUG7Fahcy0yPGnAVQNhGVvvB13gg9
 tPU03SgW+VM2JtIxx7GyJYUZkOqd6onRc5HbYvbwVjRGio5q26Rh8iOYquXrKsjBqsFM
 3/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629369; x=1799234169;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zJV6D7xm0MbJYTwH03H0G4tuG0FwqZpsrFSdocAth6c=;
 b=ixpqr3IoR2Uwkn8JIPJVbOwXzhQ9Eqp92pY9hGS0x/iPLlFA96Aq8FC6tsbfqdmINB
 R3xMcz8HW1+IQ2w85ZcdDEviM2Vue5pZMYMKfE/Ohskv+hnchSXPZoGl9MuuO+UAZeMY
 UjlvgyoPaNaPpzi0UFeyxVtd85FNt3iH9P+fBBe7ejq0wk13XQyEjZd1dOZNp+E1VLYV
 3dnTMQR8VO/zzm3CE10/8l5+fCUKy3BFNMkNZ7Mk0/QAJ+3sP1BjhjH5jnjhHS0ibQ1Z
 glICaXycXZrdO3PIXYPQ0QGHt38CWu7XtNAHUMALM2sIJSAN8IUCQowHdWDsUNu895S7
 mtEg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnYSuk211H2e+Frkz4zo2/PrGjZe6b1ZDfXszCeflg0oy7EAs+S4qisKotQM/wvGLefVQAv5SglsDD@nongnu.org
X-Gm-Message-State: AB4q+uGJoPAA8xfafCvFCxu6Fhl4JRxN11OtWI4VXGsD7ZEH5D84PJ62
 pyCTB+LwvmnghO+YJZjC8NE0gsFF8UGcOGFfrpwtzfVVzOBMfpck1v30yzf6oDkmZVYcQf/VYy9
 fE+C8X4pJ1oojDyeOlPtN6xLbP6jufSyTuQ6J4iSsTrR/JeOEfIgVZsFXgA==
X-Gm-Gg: AZFdTZcZ37v78CEwSdqvNEEEQHZHk+mUHp6AwbFwsGpaFT69+QKEk6mBkjK10KyyKH8
 4SmAxmLfLfrGtK2NVtxpggy3Pfuaey1C/G4x22fMxXx6A5HuUNsiVMAFbTu3eB5zAK3nV50OIve
 MZ1Mh1XAN4rqVzrXyHZptqkvARhIV5DGReKIeJhorf/D2hPoMyEHuy3EkWfOzIxNj4pbWztRR9u
 inbApOV3yuVzHFWVbh4GIDU9dL12RvNMs5IfJtxINKk6guneloKFDyAnOcR5WwDV3gbMJnIjGyc
 pjTnDIBLgCDR6o1mPl2N8Df2l87wEX1yz0NLPTu85TIOegdKdx6bh8Yvs+TncFkqf0YisrDYSPP
 bpfr7JpeLkhYeigRv2yFPSB8HgQ+RB6QC5ugHmWowcOC9Dqp92ltnli0R246v2zWB4frA3nIvFK
 4Yhg7Iy1nndy1PNZ08oDEe
X-Received: by 2002:ac8:5fca:0:b0:560:6dba:453d with SMTP id
 d75a77b69052e-5608f3be0d6mr433863341cf.5.1798629368424; 
 Wed, 30 Dec 2026 03:16:08 -0800 (PST)
X-Received: by 2002:ac8:5fca:0:b0:560:6dba:453d with SMTP id
 d75a77b69052e-5608f3be0d6mr433863031cf.5.1798629367962; 
 Wed, 30 Dec 2026 03:16:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246edc58a6sm278124206d6.5.2026.12.30.03.16.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:16:07 -0800 (PST)
Message-ID: <f43b7dbd-9844-46cb-b0f4-4929a1b5ea19@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:16:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/riscv: allow misaligned Zalasr accesses
 within a Zama16b granule
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
 <179862108180.913017.7478931422772045300@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179862108180.913017.7478931422772045300@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX9oPwCNXK3XRo
 ib96iACe3TlUNDjauYiTcr1yYPL/byl8WmzalH9T6wydxvumAlfOOK6pPXAMeRmVEQi4DuBuFnH
 izFlfZcIIUCJBUPQTtWJuceOxTv8nV4=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34e7f9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=ML881srlRBnSO4Xy7r0A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: TGAeXEbEKmmvaUT69Cmxb0iIeMhCDc0W
X-Proofpoint-ORIG-GUID: TGAeXEbEKmmvaUT69Cmxb0iIeMhCDc0W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX4nOBRytLlANp
 82wnrCTTx/GH6DBq01rxW1dNXcslUCL1nbbuC1UkHckAHiTIvEVeU5ktYdojTcC59qab/3Oeead
 JukaufPG+XLsbbfsNU/ocs/SyYgPk9dsN3k41a6Ng3GdDOLi7DaE3VfI1f0Q6AIUOfP6fFk7I+p
 7fT3jnRQGpQCeSmkh7F7rTGi3Yi7LIbH3pmXwHgConAU7ZjZZ8G2I01FPA0baVZsIlJVSSqC+Mu
 zU21ROxaEkwdCkNw5tNRFmWLgsrS1UbDqd5pXgVvz33EJcHRpURFfg2NtQDne5obWup8emM3FYY
 FRXV696VvbOCag9H+9XFcYPdCXicjAdC7ED9mNbacDHYIsRQ7wMYnBo0vrejwBZkYnAJdkci1oQ
 7aD2yXURH/6igFZqseWI8BX8wlMgsn1xOFlCwHSD5/PNcIyT8/k0evaKovYaAq818UtMH51BuXP
 oebjCiHMsgVaRWWmUGQ==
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



On 12/30/2026 5:58 AM, BilalAli10x wrote:
> The misaligned atomicity granule PMA applies to the load-acquire and
> store-release instructions of Zalasr: if all accessed bytes lie within
> the same granule, the instruction does not raise an exception for
> reasons of address alignment. Zama16b makes the granule 16 bytes.
> 
> gen_load_acquire() and gen_store_release() always set MO_ALIGN, so for
> example lw.aq at a 16-byte aligned address + 2 raises an
> address-misaligned exception even with Zama16b.
> 
> With Zama16b, check at run time whether the access stays within its
> 16-byte granule. If it does, do it without MO_ALIGN. If it does not,
> the access is misaligned and must still raise an exception, so keep
> MO_ALIGN on that path.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5276
> Fixes: 26154585c69c ("Add RISCV ZALASR extension")
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   .../riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 57 ++++++++++++++++---
>   1 file changed, 49 insertions(+), 8 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> index 28d9b13c..2b950651 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> @@ -16,6 +16,53 @@
>       }                                \
>   } while (0)
>   
> +/*
> + * Zalasr accesses must be naturally aligned, but with Zama16b an access
> + * whose bytes all lie in one 16-byte granule does not raise an exception
> + * for reasons of alignment.  An access that crosses the granule is never
> + * naturally aligned, so doing it with MO_ALIGN raises the usual
> + * address-misaligned exception.
> + */
> +static void gen_zalasr_access(DisasContext *ctx, TCGv val, TCGv addr,
> +                              MemOp memop, bool is_store)
> +{
> +    TCGLabel *cross, *done;
> +    TCGv off;
> +
> +    memop |= ctx->mo_endianness;
> +
> +    if (!ctx->cfg_ptr->ext_zama16b || (memop & MO_SIZE) == MO_8) {
> +        memop |= MO_ALIGN;
> +        if (is_store) {
> +            tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
> +        } else {
> +            tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop);
> +        }
> +        return;
> +    }
> +
> +    cross = gen_new_label();
> +    done = gen_new_label();
> +    off = tcg_temp_new();
> +    tcg_gen_andi_tl(off, addr, 15);
> +    tcg_gen_brcondi_tl(TCG_COND_GTU, off, 16 - memop_size(memop), cross);
> +
> +    if (is_store) {
> +        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
> +    } else {
> +        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
> +    }
> +    tcg_gen_br(done);
> +
> +    gen_set_label(cross);
> +    if (is_store) {
> +        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
> +    } else {
> +        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
> +    }
> +    gen_set_label(done);
> +}
> +
>   static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>   {
>       decode_save_opc(ctx, 0);
> @@ -29,10 +76,7 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>           return false;
>       }
>   
> -    memop |= MO_ALIGN | ctx->mo_endianness;
> -    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
> -
> -    tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
> +    gen_zalasr_access(ctx, dest, addr, memop, false);
>       gen_set_gpr(ctx, a->rd, dest);
>   
>       /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
> @@ -79,13 +123,10 @@ static bool gen_store_release(DisasContext *ctx, arg_sb_aqrl *a, MemOp memop)
>           return false;
>       }
>   
> -    memop |= MO_ALIGN | ctx->mo_endianness;
> -    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
> -
>       /* Add a memory barrier implied by RL (mandatory) and AQ (optional) */
>       tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL | bar);
>   
> -    tcg_gen_qemu_st_tl(data, addr, ctx->mem_idx, memop);
> +    gen_zalasr_access(ctx, data, addr, memop, true);
>   
>       /*
>        * Zalasr annotations are always RCsc: per RVWMO Rule 7, the store


