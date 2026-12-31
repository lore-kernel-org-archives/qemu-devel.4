Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28F5606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KqlrimXP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj8q2-0008AW-MJ; Thu, 31 Dec 2026 00:36:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xj8q0-0008AD-Rk
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 00:36:32 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xj8py-0005xW-Tq
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 00:36:32 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8e9fb9ca464so3505781b3a.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 21:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798695388; x=1799300188; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vuvWIF/qGvDosuTPJw/7JSKT0LspTCCa2d3G2NYbfkY=;
 b=KqlrimXPEVV5iZdzWxJ0J04dBR4OhHnvm/kcvysuxlt7seqrtLgjGSigk1ypxfOzWc
 MULj40nkGZXFJXMc27AOoSNjV0BAvW4tRTbDl04Zimer2XbdSuKjyQpjAcQyeglsHnNe
 bptd4AHDc4AIMZ9WUL0bOghgXE2gX2UdzNdUL2bY2U2sAQMAw26z8SywcSyRpphRf7EF
 XhAAK3DI+mLnvcL7nGsizJdCLQXD6sFkynnJoTgnKvGmK98ibX0htYvqH2nktyqYaoeJ
 2vJAiUqXwze79N1T65KvKxgJnQKzsgCUMy+7GyVTjjC1WhaR52C+cUzl3pY+37YKpvMF
 7qeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798695388; x=1799300188;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vuvWIF/qGvDosuTPJw/7JSKT0LspTCCa2d3G2NYbfkY=;
 b=HFfADGfOwo48asoYu2ObMPSO0AkRwYA+vOgqoklpJ8hLtM9UDpQUU7fA6TiDGoq2bg
 D6ATTUK8nhE7ziCFzWNZqc6SbaSYg7Bu+CNLA4UR3LlFUGNic5+os030j5QtnsTgyZjY
 eHbSt+ewdeMMnvRgts7WlyIScGRAt+YE3SN4SU0EWWOH/IdhQyp8atsF2r/Pk0b6JRjq
 zT2Ozil/8vhg6Xl71/7U4Ogvz5wFdS087wyMotRkDlQv+N0Uk4ORM5+MAhxdBK/VuQd6
 4Hu4jl0k5dd82IwXkhLP+pOuPdfKotYPvwoOaHYU4/CTvsTrJ7HXUmHc/ebS/66gYLXj
 mR/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEjZzf7QQWmiglpml8DX4ENzPLyEfIMELje8Asv9ZZxhM1gesqHRMG7Q33HEbcczy+vOq6P/x4bIw+B@nongnu.org
X-Gm-Message-State: AB4q+uFW/DLFkRky+VoQGRrtieyzLGDD7VaqxyN86vgLmyaJ+3M9e2Vg
 ToPUkTF+J4Yulro5U5WD4lZ/9odrIy4OXqo9lHjWsPAaAgeKG06Pn5GJ5vrNGR0ACh0=
X-Gm-Gg: AZFdTZf3d2BeSyARbKMLZdPNj/H1guICTSyWw01xhOxBl2b0/D1nxXPWcA6Iif2hx9Q
 K+9CactML8EgkkL4YPZ8uGUHGG3pfb3IaWSEyn35WtCzSfLI7FnQEhlcCo/+5uJ8Yjw52Zni+JO
 TpD4yy18ti5+vh006ymsB631wYJwc+HSY+kEq7Sfffny0JctenWe6FUavbwUZJewNhi+7gonPQq
 b3YdQHy+DIVaYPdqMorRMRKEA8xlJaA0ROr6BIqOxaGJhdoSjBDwcgiFNAZ0SYUbdDceLO9rput
 l++flDA6xbiH6TilRgxdzHGXyJJLpH97v/VMRjwRkzprlttK6SdxT8D6Id/mVVGlokU3NVqga26
 pOmVikWQTSoSgA7eZzo+mbzeb34JYgtZ90/E7zi7JJm4X1wn4OQJBEs2jQGd5XVca60rOxihaFE
 vixFS7uuiwS7dN6wy0F5KmKL0QYbxiFSzjBo3BLed/G0jjsPb1+BfOwnDEHjhC68wV2b1E2gBuY
 NjeYST0iaDm8P7rUSXktFsXDM1n5nGK+4OR0djhZ1WJY94nzHVl7MMzI+bXbiheRkM7pIl7OGYl
 iYMWH7tMj4j+nNsA1WQyIs8ytr6fDdyU3NSRVSqYHfT6N/Ul0YjL8uv13HYIA0UPJsbl5A==
X-Received: by 2002:a05:6a00:218c:b0:8e0:4cad:4928 with SMTP id
 d2e1a72fcca58-8f274dfc6d5mr22890850b3a.53.1798695387736; 
 Wed, 30 Dec 2026 21:36:27 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623a8aasm25714008b3a.19.2026.12.30.21.36.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 21:36:27 -0800 (PST)
Message-ID: <d4dfd957-7a0f-421b-bd0e-b3090388d9b2@linaro.org>
Date: Thu, 31 Dec 2026 16:36:22 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] accel/tcg: Skip clean MMU modes when resetting TLB
 dirty flags
To: Murat Seker <m.seker@aol.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>
References: <20261124234329.20579-1-m.seker.ref@aol.com>
 <20261124234329.20579-1-m.seker@aol.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261124234329.20579-1-m.seker@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x434.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 10:43, Murat Seker wrote:
> tlb_reset_dirty() is called for every vCPU from
> tlb_reset_dirty_range_all() whenever a RAM dirty range is cleared
> (e.g. for migration, display updates and code page tracking). It
> walks the main and victim TLBs of all NB_MMU_MODES, even modes that
> are known to be empty, and does so while holding the TLB lock.
> 
> cpu->neg.tlb.c.dirty already tracks which MMU modes may hold entries:
> the bit for a mode is set in tlb_set_page_full() before an entry is
> installed, and is only cleared in tlb_flush_by_mmuidx_async_work()
> when that mode is flushed. A clear bit therefore guarantees that the
> mode's TLBs contain no valid entries, so there is nothing to reset.
> 
> Skip MMU modes whose bit is clear in c.dirty. A plain bit test is
> used rather than iterating with ctz32(), so hosts without a native
> count-trailing-zeros instruction do not pay for it; the per-mode
> check is negligible next to the TLB walk it avoids.
> 
> Signed-off-by: Murat Seker <m.seker@aol.com>
> ---
> v2:
> - Use a plain bit test on c.dirty instead of iterating the set bits
>    with ctz32(), which avoids the cost on hosts without a ctz
>    instruction (e.g. riscv without Zbb) (Richard)
> - Expand the commit message to explain why a clean bit implies an
>    empty TLB
> - Timing, edk2 boot on aarch64 virt -cpu max (TCG), total time in
>    tlb_reset_dirty() per boot, base -> v2: 10.2 ms -> 0.53 ms at
>    -smp 4, 261 ms -> 1.6 ms at -smp 100, 1.56 s -> 6.6 ms at -smp 512
>    (parked secondaries, so best case; details in reply to v1)
> 
> v1: https://lore.kernel.org/qemu-devel/20261102022732.2418106-1-muratseker@meta.com/

I went ahead and queued v1, FYI.
I applied the same to set_dirty, flush_page, and flush_range.


r~

