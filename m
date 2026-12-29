Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7615C606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KsMHNgV0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiOR3-0001gY-94; Mon, 28 Dec 2026 23:03:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOR1-0001gN-FT
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 23:03:39 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOQz-0001gG-GT
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 23:03:39 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce14d974ca7so1560113a12.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 20:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798517015; x=1799121815; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TefwVQR4WkrysqBtd+1ZZ/FeywKceJmOnX4zjN4Sxec=;
 b=KsMHNgV0XJ7vC5V96J28O2siZldXpKDXhv0+LOo4ZidO5B1OEx43PLtVQ6YWBODwDO
 xpJdLZGHa3H75XoqkHDBM5PpflrIefB101rn9wHr/vMdaCtkr5l/hstDCLUE9a2UlJvi
 vaBB+ZDWoTNTzv9/W1xjwmIfDBeBw0paCI+HKe+5Y/kL/F7jXywCKt36OgQ1mmfRbV3t
 c7oB71PQn+/CFAubfc6dJf+mkbK+eHJsFpHRONBRvHUBKNOMm7JqBSxiARnbISz3TcqY
 SWvaOQ7G3ubpKoPQFz0Ax7f1hg4e4f5NJmw2VnFbvsaluNOzGusKBCQHyB0QTDdXzq2f
 X+9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517015; x=1799121815;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TefwVQR4WkrysqBtd+1ZZ/FeywKceJmOnX4zjN4Sxec=;
 b=W/PspiiY6yd8xbIbeiM+p9hLJXuS8gAwFtGEDFbxJ4Kx+S/YXTsYezBXhQP82dEVrP
 QEWSfOGn6d/V7jBZqb1bbUul8gfYRH+P87yTyGFgA77+UL8sNooolzAqy3FKc5CyrpNX
 M3vZewrFDzsg3stao/S/fWRzRU9OFSn5ol270i6Jam203GRHf/qksob3/H1Xm4I4utS5
 oEJsE1ZeZz78sC81sCQupKxrZ4vcdS71o7yIHc3FMVoQhm0D6y+dJOlBKVtuSUiw5f4E
 owT5RFkdznmBG38YmgQHbbMB6Bjr6fZvHV+JhmRh9UaGyyyg9C6bu3TlmYUnJIbznnjH
 hpZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHORA7K4YbuBmI25+nQThEQg8FCjor+5hkl2rmzIgKXZHd7qfoLyUoPjtaG5CBZQm7u6oO9iLVQLK7f@nongnu.org
X-Gm-Message-State: AB4q+uHWpHgTEGQEFyFkpcp63fjLEjLpYWSkWF8wqsX5TiZ2Dtt7wOgW
 xEGuJkVciu6HGllQyg6BcFThq7PzkIlaD0NhrN1eZE9El2pX1qRp+fiELYPolRZ1iqc=
X-Gm-Gg: AZFdTZcBwyKYVefEl+6HXdisv1ZJjG4LtRN+UQvayIA8bHhjz50R2w/L/fTKF5Cr/3V
 q8w0Ix6qOGMvO4MQKbqjtWCkveoVRODW2FuBw/+Clu57E4o8xcmn1vxU2RIw88Xwu1GmtZUWVm4
 2sPIwlBC9cBsvWPcAcJyD6ObXVhN2tHO2jrBHg3rCz/7YT2J87m/PxTsW0IV/XvUdLi6BWJWCc1
 Futst0iYPyCjIXrzsJfighTSK3o7m8uFS3WXdjmQb27g6jVieg3bTih2avawQx07JSHOIMujCG4
 Eoz9M69JPV8a083p0zfEghC/SaG8pJ2MFYEt0ewfNhJsyGlOy4RCqVceg0S0YGWJdhigwBQRmLd
 GCFVEZRPbQfa04t9w+x7FwOQLlYgwPps7fuPsCiOQMuZEIa1omKB/Jz9lz3aVrI25MyqKp2xdZI
 UAkhJvuAayOJBJe+pT5gcvr3kVZR1ZKEHPlGQaj216IM9mSJ1HzoHmfPp5V4CHZQMsAq8bNQdcN
 XnJUT/3vsaNrJkgh+gahDIuk89yt/2q4w0E4zgUBHfpsVgsq3tfJNjWns7KFDWVNS8KMkzYmlQx
 Ehq9cExYj0W6VrqzZ4NzihqTBrLwakUDdyPQyKK5T0f1qC41OAeKq/OLyVNctKBHlA==
X-Received: by 2002:a17:90b:4c92:b0:3bb:a42b:15a7 with SMTP id
 98e67ed59e1d1-3bbbb0e7ea6mr15831107a91.13.1798517015380; 
 Mon, 28 Dec 2026 20:03:35 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcb190f8c1sm2517270a91.1.2026.12.28.20.03.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 20:03:34 -0800 (PST)
Message-ID: <6229cb28-322d-4b5f-9da2-3946a2c7ff85@linaro.org>
Date: Tue, 29 Dec 2026 15:03:28 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
To: Alex Ivanov <alexivanov@google.com>, qemu-devel@nongnu.org
Cc: pbonzini@redhat.com
References: <20261225163135.3822200-1-alexivanov@google.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225163135.3822200-1-alexivanov@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x532.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 03:31, Alex Ivanov wrote:
> Fix wrapping of the primary TLB occupancy counter "n_used_entries".
> When an entry is evicted, its removal from the primary TLB is already
> accounted for. Invalidating that victim entry later incorrectly
> decrements the counter a second time.
> 
> Under repeated address collisions, this causes an unsigned counter
> underflow, making QEMU believe the TLB is heavily utilized and
> triggering unnecessary exponential growth. On Cortex-M7, we observed the
> TLB growing from 256 to 2,097,152 entries, increasing the memory cleared
> per MPU-triggered flush from 8 KiB to 64 MiB.
> 
> This patch removes the redundant decrement while preserving the actual
> invalidation, preventing pathological TLB growth without changing
> guest-visible behavior.
> 
> A microbenchmark on the ARM MPS2 AN500 (Cortex-M7) shows a reduction in
> median host CPU time from 1305.86 ms to 24.22 ms (53.9x speedup) when
> instruction and MPU register accesses conflict in the primary TLB.
> 
> Fixes: 86e1eff8bc31 ("tcg: introduce dynamic TLB sizing")
> AI-used-for: code
> Signed-off-by: Alex Ivanov <alexivanov@google.com>
> ---
>   accel/tcg/cputlb.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index 8f5f834a87..10e846b673 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -460,9 +460,7 @@ static void tlb_flush_vtlb_page_mask_locked(CPUState *cpu, int mmu_idx,
>   
>       assert_cpu_is_self_or_stopped(cpu);
>       for (k = 0; k < CPU_VTLB_SIZE; k++) {
> -        if (tlb_flush_entry_mask_locked(&d->vtable[k], page, mask)) {
> -            tlb_n_used_entries_dec(cpu, mmu_idx);
> -        }
> +        tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
>       }
>   }
>   

Cc: qemu-stable@nongnu.org
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

Thanks. I'm going to queue this so that it gets applied to stable branches.


r~

