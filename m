Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F976606A686
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZrrpJLhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=almzYtzY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xid1w-0008Ip-2P; Tue, 29 Dec 2026 14:38:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid1u-0008HI-W7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:38:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xid1s-0002eG-LE
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:38:42 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTJb6tH633174
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=; b=ZrrpJLhBZSjCc9KU
 ciucTtTwcl5y4F2NaVmXr7Bu6F5CmCXDbpxo0Fm903BXxntSvKDSEzN0qN3PyF6j
 aHja6bAvxeST2BsXwsQf2VKC3GBnyoYZjgCi0K2TENAtLqSQ1w9bc+liX9WdDp0f
 wcHM+G4gKHmI+G8YHtDfdYLeXfIFoyPTsYYDUNqWrrOhtc+h0M4X0kggYJMpQgF4
 52padKLwqGnPQ7td4B8Z3XvwVBTBUKYA/RArDeE6yOi+jY0aDK6Iv15wJFqFWW1l
 VAfsPphvhICBX36SQ5UCAFiPXj0WLEpDMoF70+HK2KBZ4RgeFDBq82qeePUeIHw2
 R8/+tA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpa3k0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:38:38 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso100042226d6.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 11:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798573118; x=1799177918; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=;
 b=almzYtzYVsuxTsm6uPjarDhlVV8+tKSYX8bR/W0xGG75/43OpqnGO3DPc/W28+QXv5
 f6Igqqq/mpgSHgOvw+zZdfs20SlMqJbBhJcWu4nS7N5zZi9Y1xIn5XPHJ/y0YXSspsKF
 sylqHLo91842qKqC7S0b0akoTFI7KDqqFSD8naF65UN/DXLJ1FfU2UQ6cOdCK8hk1gDB
 7llxnvboTxPDGuzQjNA38OlWUpJyQft+MPhfVYayzK6Nbi4vnLGSRS7EFGfbExl7pTK7
 9rQSH3HZFxUj1mX1ukaIRT118EuM0cpdPEQNyoikIPNa2Fq/aV5ilN9GQsNieVrLOSp0
 42tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573118; x=1799177918;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UqsG56RUnFovC1xBzLQ3mZw6D3HAeMYfNXLeYXElG1E=;
 b=oi3LcsG0xPcd1SvyJVY9uCHWLSLm/H3pk5fcuvgE4ffRG2cU2olfn6IhbFLyBMPeMd
 IIggs+Hqq7vjz+kKWWwiYdKw1IqZ/mdM4WO18r6DZJEVwW399iwMsOJTmWc4U6nkt5fG
 mlcaHRByXjfL7CQR2XsO1t8fnYWuZuvmUTyZM5kXaqe+ikwzWTfMdQF8+ZjkUZC1sCsw
 s5PhZfA0oEskVlTPUytgYZfYeDI8j/IP/xyph+fPlHCVFYVaHNjXjzB3pDAWxtqf62dz
 y/LuieCjKXoQBzasinEuKr+DaxiXss2Iiq/aeeGW+ugdOz5ul1ilfxHLYDWcIV9KeJj2
 JrQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHpGY8ARmbRPio9DAgvIDJAjD8/L5nY8eAOiZiJzA9zU8ZIdGGQVLWHCX6mQIFpwXztORbbCr5wBHeq@nongnu.org
X-Gm-Message-State: AB4q+uE/zNSj61crrdb34kmuN+DKxqrZ3FkEq8g3BZ/MMKUk05/Xfxaw
 WKgLcIXW85krUlqoP5RnpeUs4L7WAGq6Z5XyBXzvFvgNBvyIKYZRLyV30CPZwJ3DsLoEL2vYw+1
 svnqlL8y4wfaG7NDsVlWUMVnpV384Zd1S/T9mPqL/6rmq8b6i3lgWyWfpXg==
X-Gm-Gg: AZFdTZcLrHLeaQifQBV1KOXtPrCMISik7D1/Usslplvqj32h3Ft35isJDPappvxsIpH
 5w+tQBQFy5o31Eg7bHEwk/kwbTQdpL/1FwtWpUPzE7n9v+RN80CMGZy4q7S0igKy33qDz3QOu77
 rUd+E5oLzzjV2c6UB3dKJFnFL2IHpWhbMCqkU/bqRfVNWcbd2JE5uk987GywS6EArMv+wNGbA2M
 7U1AGatt0lC2mkrBATkY4aFowopjxwou0yiMMSN33XyS2JHypXGwdxNTrzyTU0V5yzcAxFzqtao
 jrsY11MYr22FIPaA4aVeY1b5WhY+i8msOJPSC8jrz9Ei6hvM4Y6E3eelXTaYUF5gk1rVPkg5USh
 b1Ar1gEaXD5ZI0voz2ley+5HZZyRiFOWm6LH/lv/86ArQ20PVqsLWX9yFrj6ZvJqzSxl0uIg5UO
 q3Qovz0L42SgYH/MlqmZhK
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr306076406d6.53.1798573117699; 
 Tue, 29 Dec 2026 11:38:37 -0800 (PST)
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr306076056d6.53.1798573117220; 
 Tue, 29 Dec 2026 11:38:37 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247e60325dsm251794806d6.28.2026.12.29.11.38.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:38:36 -0800 (PST)
Message-ID: <a791bd26-1969-4d42-950b-c0e8de40a409@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:38:33 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: allow misaligned Zalasr accesses within a
 Zama16b granule
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179847538467.1475985.10657379173124544441@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179847538467.1475985.10657379173124544441@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tIC4xIK60lSGyCzCxRdBdFkLo07qfTZB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX/rZU7roT0rIg
 JTZGAUuWBcrckLFwe4OfqmqDIVkBXARtmyNKK0yUsgLnOOLEHxYZ0vaGphkEZVf56/aY0Mtj98W
 1w+Uw/7KvaYs8v+X8OMbrSwTl2R3f3I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX04hgA68fKyRE
 8tUewDrJ/gWR22z6Uq4YlI1vBAi51z7vVcApq1llsksX6HnNGjjmT62iXwXs+DORwQtG55cgqko
 4dXPw2hosH2+Mq7QJ27xGX99gioHYvH269PsW2VNxTHPUr5BJ8q0HLqG8VrAK8eS3D1MnMVw0RR
 MGRQCBZnnN/KMdcySa8ZrwlYwKEAcKLU+2G/dZmNRQWr/PfbXB4ZI/0gnOiRWyKELRZImFVUO+W
 g3guS3V4ejgJJi7AsIT5yQ0I+C4WupAvPitZDI6Vex5SkA/+lh3sfqyMQ1EgvveywKOHj4cjRTc
 i2AjWQndxjNlVVuuNeEoSHQwI5xwOOVil29haeTNcEE74zkKItKervwmBfhkqxkj/QO9AOb5xxg
 IhvacrBRS73lUu0NB/KUUep4ZDAUP//s9WNkUCX3MrBRjei5rbiHM/hrD0yvH/WOXR8dcyj53gJ
 uOiQZZcrODQ1VVzHYYg==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b340c3e cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=ML881srlRBnSO4Xy7r0A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: tIC4xIK60lSGyCzCxRdBdFkLo07qfTZB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290078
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 1:29 PM, BilalAli10x wrote:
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

The patch LGTM but, for this particular change, I think a TCG unit test
would be nice to have.  I see the gitlab bug already has a .S testcase.
I believe it's worth porting that .S into a TCG riscv64/system test.


Thanks,
Daniel

> This touches the same lines as WX Chen's "target/riscv: Fix memory
> ordering for Ztso and Zalasr" v2. The changes are independent; I can
> rebase on top of that series if it goes in first.
> 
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


