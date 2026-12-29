Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058DF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rbq4Ssc7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiRQC-000730-Qp; Tue, 29 Dec 2026 02:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiRQ7-00071U-59
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:14:55 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiRQ5-0006Mc-AX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:14:54 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso3829987b3a.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 23:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798528490; x=1799133290; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C2Z62p8Y6lnei3w6hyOO1TcPjL0icjgit76tY7aLRGk=;
 b=rbq4Ssc7LEYj8Zzn1poHbMaIMU+if+pecYC3udwC37K9+2zEbeW7vRY6nFXCWcSuw0
 eaRx3h8M1diaVayh5TaNVKXS572jdm5V9GB0xMsy80aQZGQ0i2apzs/v68I+ifjqulbK
 A7gbGeD6ulpTPtwz7CVcdH3BL1F3lFvOrlyLMdNgibIHJEPk1AZKt8aCKblgRyBD9oAz
 VhrkRE0aY0K8qUOiMZVMFth+JGFXnrU1z/4aFsLJBF2MJ0AnMmZk/f+hVrtv8Ts8pV3T
 IDgxyPRHmXsao5uZdd+EKVRScG6ofZ9Lr5DqyoGknO7/57e3g3xL11DzyzYz0kAh6QMX
 qzmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798528490; x=1799133290;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C2Z62p8Y6lnei3w6hyOO1TcPjL0icjgit76tY7aLRGk=;
 b=Q9gPZgVLB27PL2qQfpG3wiUZiGRKnvC1OFwxMbBICjQIvmCQ4NTFHx0zGzWmkcHpen
 COO7/cGRWm5x98WP+yVS2m32GtPOj5e9NKNcjdcos4jiJIwH+0nSak8sskEkYsgQjjTN
 u2JQE7aFoQ+e+CWY0wcVwrTgyFD6S7J0C0Hipw0AmuMU9Am08EDRGF9E+58G3AI42iqC
 hCP5oYeymFsOdG0MceaXD6q8xgDK/cXLxSq/BftvyjKJQ7O/xfHJmAOcLsTQAhTS5fB+
 gkfvL99/EEiMOMyvFsClzg9F7bfnzfMnytoTGQP/l/bPUV+w6OaBAxZRtzM0HAgj/i8C
 q4pw==
X-Forwarded-Encrypted: i=1;
 AL+hErGC1NIZIvZxLoPHZ0KmRIg6g8gpx5g96vpaRaDtRyZb5Ccogp2Nq0pM6t7SQGyDaM95snGVMVU4+wzx@nongnu.org
X-Gm-Message-State: AB4q+uHShleKaZL2mrgYB45XFrb2a52k4RY/O0Xx1w3ME0xCCHeX+979
 UmDzikng6B373ULywNe1b88Uj7MD4WcOC6Fa6/FFEOEzR9mb/H92WmwmKNsb8cZggyE=
X-Gm-Gg: AZFdTZdNGeu/HQ+xB8T5QmLLtM+rRoQqR7sRUrwFf3KGd/0fbPmtYv6wXK8RxDXYsRD
 7C+Zg608wS1KJvsduE6lbNoYXd36jrM8xFLxKryFEqbMk9S/nngW28+zudjUSxdy9V/XXoyXlb0
 4U5raNsig0mT/kPVdCgr7BbTjP60PxmcfL2mtrm4pweXdG7EyFlE5MOB1RqPoHpP+atgXdVgct7
 JELwoZhP6SrXPKG5/mt0LJDB897HhOwce+Td+gmUwrBxz6hRLHeRcSgxKB87V6CGP/8JN14ze46
 0fxO1uiQ0Qrpxnry+tRGW8EtARJKtrwNfvEZ87eaCotdwx/lQsVL3XOV1m8U/RHIOmPs7qzN+5Y
 abovNmB+Ipk5gfI3CHENzjQmqh7uKZE9yXBQUltgmyN+D+bXxNaaJw/laiW2MOSJSUfF0KXA9Bp
 SspUvxGh4Pm240Vxbq/ToAHSddss/8J+V4zToPQjCngVI7xYuiAEYhpFWvg6sDAAz7/eQXPPaw3
 zUQouNkJKA9s9LVSFYpRDhkSLH8zAftwRD2rTxGKfZma3i1TUMFgoiURORnmpq241vPVQtNuiOX
 eIGeJwwpMnsDld2xVDXvv6kCLC8SjxafwXSOD5D/ILOYLCDm/XjxbbtKFFtyCeaFUzk+biDNk4F
 oOJoeWvCCCXQ=
X-Received: by 2002:a05:6a00:94db:b0:8f2:2c60:983 with SMTP id
 d2e1a72fcca58-8f26fc37f0cmr14220850b3a.27.1798528490316; 
 Mon, 28 Dec 2026 23:14:50 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f245d9c3a2sm21761312b3a.0.2026.12.28.23.14.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 23:14:49 -0800 (PST)
Message-ID: <9f56a232-3bfa-4358-a0c1-fe0bb6cf4994@linaro.org>
Date: Tue, 29 Dec 2026 18:14:43 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tcg: report error instead of asserting on undersized
 tb-size
To: Taksh Patel <takshformal@gmail.com>, qemu-devel@nongnu.org
References: <20261221091442.47513-1-takshformal@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221091442.47513-1-takshformal@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42a.google.com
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

On 12/21/26 20:14, Taksh Patel wrote:
> Since each regions requires 2 pages, a smaller tb-size causes assert.
> But the user does not come to know about the error for it.
> So replaced the assert with an error report and exit instead of SIGABRT.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5136
> AI-used-for: analyze issue and understanding qemu specific coding style
> Signed-off-by: Taksh Patel <takshformal@gmail.com>
> ---
>   tcg/region.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/tcg/region.c b/tcg/region.c
> index 1145f35085..8a7d5f599c 100644
> --- a/tcg/region.c
> +++ b/tcg/region.c
> @@ -797,7 +797,13 @@ void tcg_region_init(size_t tb_size, int splitwx, unsigned max_threads)
>       region_size = QEMU_ALIGN_DOWN(region_size, page_size);
>   
>       /* A region must have at least 2 pages; one code, one guard */
> -    g_assert(region_size >= 2 * page_size);
> +    if (region_size < 2 * page_size) {
> +        error_report("tb-size %zu MiB is too small: "
> +                     "%u vCPUs need at least %zu MiB",
> +                     (size_t)(tb_size / MiB), max_threads,
> +                     (size_t)DIV_ROUND_UP(region.n * 2 * page_size, MiB));
> +        exit(1);
> +    }
>       region.stride = region_size;
>   
>       /* Reserve space for guard pages. */

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

Queued, thanks.


r~

