Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CA5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q7q0Bfic
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7wa-0008Ag-CM; Tue, 22 Dec 2026 17:02:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7wV-0008AI-Dg
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 17:02:47 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7wT-0001Lr-MM
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 17:02:47 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso831285b3a.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 14:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797976964; x=1798581764; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aeDtJrn9MaRX+y4CO0+yG+9paJkh5gFxDsdEl8OrlfQ=;
 b=q7q0BficeE4h/gqMqjLcQqvliZiNGFHSXScdtHlXSH2xDPvX+rHlhv60wYyQ2b9q1I
 iVxIR2D/19jry//IlCQOPcLSj1/axhk18aTZiJvVw+jmvzsajk4JgHOjKle2TYgNP7Ck
 37ZEABh1hOOYoRX9R5FGXsy/WsgN8bz6LsmaKfcyn6qqQg/SvezYgRcb+SUD/YhxVA2l
 tzUtmfUBrdrBF8bKMSFgazk1hgWJZmIoiuWv2WI78h0W7ppCqPma3NDKDlrAeziJAsRA
 xw6ogB99yZESvGfcsURGx/0PGljQmD/TqD0bysOxZh105pxi6hHiVmVcKdJP+B3mOAOF
 7mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976964; x=1798581764;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aeDtJrn9MaRX+y4CO0+yG+9paJkh5gFxDsdEl8OrlfQ=;
 b=KRE8P8FZgmk2CLtuCEDOcy4BDYFNygkssYFD1InRM7FCKUCKgmIz/QvW8D20bp7udn
 vgloyjiJ/fuB8zL6dDEY2a0XYcE3bl4wviTmkSjTn0IKf5CQmd+EAJ9jxgT/9bwMU9Tz
 nCznoLs8r8T5DNF4orrXxi3MygOCfq/3eDc5t0EQCCaaoFXEgRwzCq0NuzYwcYN/b3TY
 bMJhUEqLC4FqQmiItsl663oaX/BliqGRZABEE3mqQ8kRBXAxopVtIlUjOjQjY+LGlhQj
 veNJoMen0YbZtBCYVW4gcChreTGVlr0Y7fY0A8mrtKeXT4lE6ADTTc2HkL+HvUmyeLGq
 uJxA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvZoFL/nOgosxoFic0Gx9P62uV/g5xZVkxIgEv0EuPeFSHsVMyukU2Xxl7ATLu/VbmqhPdcgYyyhZC@nongnu.org
X-Gm-Message-State: AB4q+uG4nrHOVoKQdSdXeGzyWFaxwHLUtdfWWCnjzlLioQBq/J/zFvfS
 vWLvXFUOdRlKx0+OxSUOySuP076LOrMMN7ueFNAKOGixx0/GpeJVd2UaY1Q6tde9jFo=
X-Gm-Gg: AZFdTZeB5hzywiLn2kDf06ZUA8JnrCviqMhBwK1PWx8Qcl+tD04/FkrFletwIjW8jQd
 s1DX9p7VYXWbY47rcAdAFWXTk3Mwd5EfYhkQUjl93zJM6mqtTkWch683udusUuLAKrgUPmx8Ihj
 yXxYGZADo3z99fZImnOC+ZLKiMwOfEBMOSfhkckaE8UGF7jD9ijAuVBZaOcX/H79L6XJdD7jocX
 W3YIt+QKW/mlosxkJC3O8wroheSGtbWxoxEVHHPyzTFt3gDv2hR0QsKr+5uGajHxbHDZUGpCoZu
 RL0a/pm1O3Eg0TzWWL5w/KK1VC32XCAfKQ/UDVyoLLwoU2bq11zK6SSrvER72njia3I9yoE1ccM
 YZHV9M9XIZJvTCn9TwlB8lLjcRbUneZCPLs6vn47zPywKEgo3SqgKCAEjEr+NyCO66FBOTLs7ap
 eaAtpIvdhwDRvGz2T8GseCpQqgfZoJnz9rXa6i7XgmtCqwLcCB/GCGNxILzwYyGGGDRhcXn+Op1
 kNMg7BTUef4f72XUCvQHHQibr1p0YGRoc9eseeNwJfIf/rUq0iSHDLcsxBPXFYiR3K+c5r2NsjN
 X2NulWl6IvwR06bX7rgBKD6BuS8ZN8lwPAl+dh+IrnDw91cymBGsSXJzn6P4eUD1hs98xQ==
X-Received: by 2002:a05:6a00:b704:b0:89e:37b1:b820 with SMTP id
 d2e1a72fcca58-8f274c06c82mr2120714b3a.2.1797976963959; 
 Tue, 22 Dec 2026 14:02:43 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246098690sm9259055b3a.2.2026.12.22.14.02.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 14:02:43 -0800 (PST)
Message-ID: <c6c941ff-f178-4ed1-9e74-53755ff1b2d3@linaro.org>
Date: Wed, 23 Dec 2026 09:02:36 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fixed byte order in unit-stride vector
 accesses
To: Chandragupt Sharma <chandragupt.jsr@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42c.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 06:29, Chandragupt Sharma wrote:
> -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)        \
> +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE *cur = ((ETYPE *)vd + H(idx));                    \
> -    *cur = (ETYPE)LDSUF##_p(host);                          \
> +    ETYPE *cur = (ETYPE *)vd + H(idx);                      \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    *cur = ldm_p(host, mop);                                \
...
> -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)        \
> +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE data = *((ETYPE *)vd + H(idx));                   \
> -    STSUF##_p(host, data);                                  \
> +    ETYPE data = ((ETYPE *)vd)[H(idx)];                     \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    stm_p(host, mop, data);                                 \


This construction is being done at the wrong place, being repeated for 
every single vector element.  This should be done before the vector 
operation even starts.  Preferrably at translation time.

Compare Arm, where we have two separate helper functions for each 
operation, based on endianness.  We choose the BE or LE helper at 
translation time.


r~

