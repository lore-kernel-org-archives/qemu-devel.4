Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B389606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ao6XT5Qc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7lb-0005ec-AE; Tue, 22 Dec 2026 16:51:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7lM-0005ak-0F
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:51:20 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7lJ-0004lh-U9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:51:15 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-33fb4680717so2953641eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 13:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797976272; x=1798581072; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wy+Dv1YH0apr84Az6EioGtuI9hEg2HtoImTleLQEiHk=;
 b=ao6XT5Qc53Ska5w0ZF5UYVnAMxWjowN6JHSsNDJaErXYflxJ0hm66J9/MA+dpFTD9M
 NzhyCcKt0GesUHChWmNf8YeSgobSB1sGhFpDZA/xUYGQeLJpQ1JuH2AaFM3dysgrhcN/
 FAQdMKS/fY3y9HCfVPH6SbU+OdNWZjBW7tM8Bne9vPYtyJQdPB9h+fXcOQufoAPcIqPm
 3noSaN5PPPn9sCKFCaXflyDv1BoUpVen4TBVEIVbQXV33sg9SlVBepEkre6FR18+UrVR
 DZfIDHmsfQVp+SaGGRqf8Eo3sJzGfmPH7cPUKXb249M+8IqyM7UIV7I69Nvv1g8t6lC2
 IveQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976272; x=1798581072;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Wy+Dv1YH0apr84Az6EioGtuI9hEg2HtoImTleLQEiHk=;
 b=2wCKrVdLh/tvtWQxMaQylyLcc0Bri2W5bWmbV2f95XfGMxMVnfBcNpX/9MLGKJP5tG
 sVdTG9P12SuNY8L7nOyptA1gXkPVMEW1Rrymj1kJFyIh5qLlc0v5WeO0colPS46Cg7/g
 ReFIMBs18k3fn+VARZYg9mhuCgcZEAGdCovAMXGyQuckcSgeD8B5jt0Y6PczT3XYgdAb
 hovgJvf03KxpAT9Q/Ws3m9SQr5Zc5+oEdwaZp+EUliOAhSn2oW6OKddlhVDqFKtnNpfQ
 8ZJehych+UmbUpaMWi9Lk+wZ60iXqkheTdxAHCDvREJzfH9DGM6kLfT9Bggd6/mTXomh
 Dc+w==
X-Gm-Message-State: AB4q+uFbQDq9pj233iEx9XJMQ+8aMSjP8Q6hzY7xzjiG0cR4JKovNSrS
 qb+89rVzS/O9yr6Qjh+9plSdv+xn2gf2g1oIT7mtaSaaAxHKpazqgEMNYi/0Az03NSP1UTou7Qq
 i/oZQ31g=
X-Gm-Gg: AZFdTZfYBRnC89BBBvNsMg0dWNnx7HEKxs+Pwat2ocbjPCwjtF/8zF0IJJzoRTUrwsl
 X9+MPduc36fyJrMfGBctzQw4gvc/5/tlrkCAUZqDfYuKXkMqo5fwbGPOxE3EEJtnbH3zVS0SfQW
 9sJbdICWwucI3POpqlOYGlb00GGsTXpf3We7RkQ3+uzvzsmTr+rV6zHR0suOhHw0U/qHp5suJDe
 XGmSGUUy8llJOgEjx7D5zcQzqhejj9zpQw0w9ofGym6SySkhCTrFYpN5E+29dSLazJ+WJaAgQXM
 szEBwfd6WOvZkdcU6pbg7QRnysWfBFPIWzYq1z/tyEV+r6rlAJgxu6ZETZGA/H6A3ReJo4XID+v
 6AeJEHJ/8JoghfSKmyq8RY9QZxTqsjFX8B7IdUyWmUfqtLcxqfnQwfO/0To3o9dwfkQa2/DTyRe
 BVH6tO4HBui5bOeveJZTiZsLEUzlfokp7A9iWUGPnGdQa0FVqFBnFaY2gTlrSTtzrHRdYNaTmrL
 Jn3/4N5jTNpsHBMcYyu7qSYQKDQV9C5RROAQv2YQ0/wkIhR7ZDNb7BnFHIFsMjXEwrXcb1Cavp1
 lHHm3xyDq1CDk2dxxvJi9PDkA4nFhleVGEkSbsht9KSKFbfQgcZwO973GiiG4XGKPsXA3Q==
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id
 5a478bee46e88-38b27aa668cmr4761376eec.26.1797976272178; 
 Tue, 22 Dec 2026 13:51:12 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337b35sm38927988eec.12.2026.12.22.13.51.10
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:51:11 -0800 (PST)
Message-ID: <a5480371-2427-4550-8ba3-d1cbc655e250@linaro.org>
Date: Wed, 23 Dec 2026 08:51:07 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/sparc: Fix directed rounding in FNADD and
 FNHADD
To: qemu-devel@nongnu.org
References: <20261221094816.2005534-1-iush.wrk@gmail.com>
 <20261221094816.2005534-2-iush.wrk@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221094816.2005534-2-iush.wrk@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

On 12/21/26 20:48, ahhyoushh wrote:
> FNADD negates the result after addition and rounding. FNHADD
> exhibits the same behaviour following a change to SoftFloat's
> float_muladd_negate_result semantics.
> 
> Negate both operands before addition in FNADD, preserving NaN
> propagation. For FNHADD, negate the product and addend before
> the final rounding step.
> 
> This follows section 8.5.2, Table 8-3 of the Oracle SPARC
> Architecture 2015 specification:
> https://www.oracle.com/technetwork/server-storage/sun-sparc-enterprise/documentation/sparc-architecture-2015-2868130.pdf#page=412

I find it annoying that this table does not correspond to the 
instruction description at #page=207 :

    -(FS[rs1] +FS[rs2])


> 
> The issue was discovered when i was testing SPARC instruction in Rizin:
> https://github.com/rizinorg/rizin/pull/7507
> 
> Fixes: 3d50b7287e3c ("target/sparc: Implement FHADD, FHSUB, FNHADD, FNADD, FNMUL")
> Fixes: abbeb42c1762 ("fpu: Process float_muladd_negate_result after rounding")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5232
> 
> Signed-off-by: ahhyoushh <iush.wrk@gmail.com>
> ---
>   target/sparc/fop_helper.c | 28 ++++++++++++++++++----------
>   target/sparc/translate.c  |  6 +++---
>   2 files changed, 21 insertions(+), 13 deletions(-)
> 
> diff --git a/target/sparc/fop_helper.c b/target/sparc/fop_helper.c
> index 90aa93f2..f2e54da0 100644
> --- a/target/sparc/fop_helper.c
> +++ b/target/sparc/fop_helper.c
> @@ -360,15 +360,19 @@ float64 HELPER(fmaddd)(CPUSPARCState *env, float64 s1,
>   
>   float32 HELPER(fnadds)(CPUSPARCState *env, float32 src1, float32 src2)
>   {
> -    float32 ret = float32_add(src1, src2, &env->fp_status);
> +    float32 ret;
>   
>       /*
> -     * NaN inputs or result do not get a sign change.
> -     * Nor, apparently, does zero: on hardware, -(x + -x) yields +0.
> +     * Negate both operands before addition so rounding uses the final
> +     * result sign. Preserve NaN operands for normal propagation.
> +     * Exact cancellation produces +0, except when rounding toward
> +     * negative infinity.
>        */
> -    if (!float32_is_any_nan(ret) && !float32_is_zero(ret)) {
> -        ret = float32_chs(ret);
> +    if (!float32_is_any_nan(src1) && !float32_is_any_nan(src2)) {
> +        src1 = float32_chs(src1);
> +        src2 = float32_chs(src2);
>       }
> +    ret = float32_add(src1, src2, &env->fp_status);
>       check_ieee_exceptions(env, GETPC());
>       return ret;
>   }

It sounds like the hardware is re-using the fma logic.
Perhaps we should as well.

     gen_helper_fmaddd(d, tcg_env, fone, s1, s2, zero, op);

etc.

> diff --git a/target/sparc/translate.c b/target/sparc/translate.c
> index 416625c6..a5ac8822 100644
> --- a/target/sparc/translate.c
> +++ b/target/sparc/translate.c
> @@ -1460,12 +1460,12 @@ static void gen_op_fhsubd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
>       gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
>   }
>   
> -/* Use muladd to compute -((1 * src1) + src2 / 2) with one rounding. */
> +/* Use muladd to compute -((1 * src1) + src2) / 2 with one rounding. */
>   static void gen_op_fnhadds(TCGv_i32 d, TCGv_i32 s1, TCGv_i32 s2)
>   {
>       TCGv_i32 fone = tcg_constant_i32(float32_one);
>       TCGv_i32 mone = tcg_constant_i32(-1);
> -    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
> +    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product | float_muladd_negate_c);
>       gen_helper_fmadds(d, tcg_env, fone, s1, s2, mone, op);
>   }
>   
> @@ -1473,7 +1473,7 @@ static void gen_op_fnhaddd(TCGv_i64 d, TCGv_i64 s1, TCGv_i64 s2)
>   {
>       TCGv_i64 fone = tcg_constant_i64(float64_one);
>       TCGv_i32 mone = tcg_constant_i32(-1);
> -    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_result);
> +    TCGv_i32 op = tcg_constant_i32(float_muladd_negate_product | float_muladd_negate_c);
>       gen_helper_fmaddd(d, tcg_env, fone, s1, s2, mone, op);
>   }
>   

This will very much want a comment, as the float_muladd_* constants do 
not match the formula.


r~

