Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C913606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xjRZlGvq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidRL-0000xc-LO; Tue, 29 Dec 2026 15:04:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidRJ-0000xB-TI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:04:58 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidRH-0004uZ-Vk
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:04:57 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f7607efdb3so57508085ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 12:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798574694; x=1799179494; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gztyatIdC8sRYrDY5j508d3Uv7D5LvaCpesFxdPb/4k=;
 b=xjRZlGvqQR82ao0aE60bZsIjjAyxL9DBb9xGD4Q1t/x46Dzp2IPWqOG/7ruZK8V4P+
 tPSCr1YzmLFFC0Xx9y/EgVW0G71JV0kysscdurrVdn7CzTpeZma76/Ee65qLPavRfXnH
 II56wVFLSemV54aV/5OcqXFdE8skOLuD0paUV8HYKijf2vUqwlOpZn5DN4pBkQMTqpL5
 BvcYLlSxucPC11Z+4JX0g2JppDm2Awl6PXStQPs5rA8Wan+XbtrFnczcupwwVKx7iUbs
 hHp6aigIcjip0WnR9z15w2VkwYFdrIPpigG4PrFlZjKl3v+CwpZxi89BgjM6hn5RcQBX
 LYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574694; x=1799179494;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gztyatIdC8sRYrDY5j508d3Uv7D5LvaCpesFxdPb/4k=;
 b=Ipqu6XdWHtN+YgiMWr7SNbzIaRsHJ89TvgIo6SeZL8gDKeV2RF8w+BmhIgnltEXayW
 6jwpqTNuEYWlwNa9JEgaJ1rxWWu1AgfecrbOAGxtM3IGaZWsBwgZqql2JA2vf1uj4as7
 rRqX5IYnG6jUb26WuD2or2gbriTKqtHHGde9h7Houylya1l5e5pEL8RbIF+f56jZtQTq
 jXK6fiNHnUK7fVtBp8cq0Wk9+hNtIzZ2klGi9/jQhL386atXMS7UDDPmKABtqcx+yK9Y
 KlNt5uhNpBivyQjMF6OeYfIH3GKq4QpXC9JSqH8ga5uYF1Zbf9Gq9Y1abesbXo2PxLfD
 vqkA==
X-Forwarded-Encrypted: i=1;
 AL+hErF1GetbGX0r7KiyJii3lpq13xrNq5hT7bUk/sWbEGYBTZ+87mkujYiAT80t3N7COpLEgbnmUBQSiubQ@nongnu.org
X-Gm-Message-State: AB4q+uEfTPSf1QSxTwhR3sdhqTHQca17wkAhNNHUFKb7seL+CpOectTk
 +EUFJKChKCEwU5YLKWdJo/Qn5kvLN6o8RjmivkxeEmqzrTIRhnN52dEIJvkvip0KER4=
X-Gm-Gg: AZFdTZc36s/C+KC66zPJtwoSkO5Q7dqzQIQskxiKIiq/sRwmLg+BJrGRokNH/4LgNfq
 S4JewZgUuUAPKJcXCIKfEuRS/2vfCaBOVukCvpjASmLCUjzxwWG8eucPl6VEy3cRqH09ORP1XLO
 iIDWexRN9xB6/Oy5z08drjK9uLOHngZqYmSq7p6B+lFADsegbj5ng4pVWfLkw4JPPICn9lM3oWh
 VIUSPxtnYCivNn7gZgc5nUdnbKhrR14L5Xb1esfdW4LsZYGFuTXHhV3qvPvjpUbrINbMVUCedya
 8ISCbmxtAq9wQkEXXWtW/tyJURv9i6zBR5GUgdQpFs8MxL517XKOBu2Uj6hRp5sCb5buw54ObiZ
 i82qKI6drsfupXh2WwPdRqB8GvEG0o356k59nqZsPc8EQO3y3fLLz5UP28WxuRnIX0BbOqWlVHw
 EpjjzkfLydP9s9JXvkQ/RmmN9LGP9aQopNhgQraOfx2A7KQ2tkBvvMqLsAUC4v+XqqkjR7Fwwla
 8tCSHVopSc8YdmOYUaV4RYLiT0RhTuIVveMo7gvP9GwBgagyoAIMF82S0jYb8RZgJBWlS+soHbo
 F6mCTyhAMa8zVUQ6N7FZfUymqiLjPiaIgQZV9lg5ZpO/OzhxMYmfiNxRs0a2avh3N90=
X-Received: by 2002:a17:903:943:b0:2f7:2f2e:4286 with SMTP id
 d9443c01a7336-2f772325eecmr189483145ad.24.1798574694331; 
 Tue, 29 Dec 2026 12:04:54 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58d8ad16esm213009965ad.60.2026.12.29.12.04.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 12:04:53 -0800 (PST)
Message-ID: <226f1649-5fbf-4d8f-a3d4-00df76018775@linaro.org>
Date: Wed, 30 Dec 2026 07:04:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] target/sparc: Fix directed rounding in FNADD and
 FNHADD
To: ahhyoushh <iush.wrk@gmail.com>, qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com, pbonzini@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org
References: <20261224085907.3257824-1-iush.wrk@gmail.com>
 <20261224085907.3257824-2-iush.wrk@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261224085907.3257824-2-iush.wrk@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x635.google.com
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

On 12/24/26 19:59, ahhyoushh wrote:
> FNADD rounds the sum before negating it. FNHADD does the same
> since SoftFloat changed float_muladd_negate_result to negate
> after rounding. This gives the wrong result when rounding toward
> positive or negative infinity.
> 
> Reuse the FMA helpers for FNADD with a multiplier of one. For both
> FNADD and FNHADD, use float_muladd_negate_product and
> float_muladd_negate_c to negate the product and addend before
> rounding. FNHADD also halves the exact sum before rounding.
> 
> Negating the rounded result would also flip the sign of zero on
> exact cancellation. Table 8-3 specifies +0 except when rounding
> toward negative infinity, when the result is -0. Table 8-8 for
> FNMADD specifies the same cancellation behaviour.
> 
> Oracle SPARC Architecture 2015, section 8.5.2, Table 8-3:
> https://www.oracle.com/technetwork/server-storage/sun-sparc-enterprise/ 
> documentation/sparc-architecture-2015-2868130.pdf#page=412
> 
> I discovered the issue while testing SPARC instructions in Rizin:
> https://github.com/rizinorg/rizin/pull/7507
> 
> Fixes: 3d50b7287e3c ("target/sparc: Implement FHADD, FHSUB, FNHADD, FNADD, FNMUL")
> Fixes: abbeb42c1762 ("fpu: Process float_muladd_negate_result after rounding")
> Resolves:https://gitlab.com/qemu-project/qemu/-/work_items/5232
> 
> Signed-off-by: ahhyoushh<iush.wrk@gmail.com>
> ---
>   target/sparc/fop_helper.c | 30 ------------------------------
>   target/sparc/helper.h     |  2 --
>   target/sparc/translate.c  | 35 ++++++++++++++++++++++++++++++-----
>   3 files changed, 30 insertions(+), 37 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

