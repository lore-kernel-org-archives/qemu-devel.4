Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BF7606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5hD/iza
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhBfY-00064t-8K; Fri, 25 Dec 2026 15:13:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhBfW-00064a-PZ
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 15:13:38 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhBfU-0004H1-CC
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 15:13:38 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f154008758so876274f8f.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 12:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798229614; x=1798834414; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=85guq3yYOoYQeIXB1b777IvYdgctET9u1yp1JVycFT8=;
 b=C5hD/izaM7zXjKZoGr2T9whlfUyIfQBAsqZWQYhmMUDOvc1rrfgOcrE4sj+orvnsAO
 cINLWefECfKsyc+GGkCEaBW3o03INSwO7g/toT8iPvxMgte3n6JSpJhdTQFx7pF68kum
 TWbAddlBAkBLrKTqwiBRTfnE9p7qKxWfy7Bojt6DiRk5m/WGG3MOKNhrR+NYv20jK82V
 cCumf5naaxr3cjpw4KqH9CswXnHy5wamYvW4nUGtg469/YTuP4gIg/X23uFY4CjHxLaZ
 PJK51w7FPryzLNKRjlCjarluwsBGUBCQQjUirZiUN5IMzN6+YGUgrp+C8Gn4ClugsQzf
 yTNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798229614; x=1798834414;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=85guq3yYOoYQeIXB1b777IvYdgctET9u1yp1JVycFT8=;
 b=ozQ1/FqHndfN0Z6MZXRdokuI1OlE5D/WzvMZ+FVyiEJouL3GPkr5oUH5GBZUQSbC+H
 I3QSlLmuq1BjY1z54qljdA3jp5DxPUgi8YlKffvbRUA4HmU9kmpBhENILHIQZvgiZ5++
 l5oF/EQVydxgLdoKPIVzgcAi/5reupRehxhbm9Jgcpp/LY3IVVU6V5Pitpt/D9rb7tcq
 LNv8sHZ9oeajTsUMgylf5igrZfChK1L0UU9BKixGx0VNu3vFCaaxfMqC34ZfbKxXep5y
 RpRzrpGzJz+wKT6X8f7KRMWCYCobPGj/555QjfrnLqMozV7A2DAIuSHiCq+LkiKDTMCL
 g6aQ==
X-Gm-Message-State: AB4q+uHJfSSLltGycf1jZyISSElFHj1KTQQrxGh2wJbhnQk7aQb/ka1q
 M5on/9024A9KBGQwJ1vPfVTAxvvQjdU7oelg5vS6iamYeSYKtid6rtdr2wlp3JMfSxM=
X-Gm-Gg: AZFdTZdEm0eQY8GrlajzMg2skYo55x1erpenl8RtQq9AGRgFK6bhy81JaGXfuDmTB3L
 FnHyUVxFHHnyZyaPD3WsUZqZVSn3vs4IOO/px663Ke10Shh3RkL5dx9HzHj3rB3D1STvZ/QPSlk
 KbC2lCK/zgolceVVQXA4kt0ecyt2TbIfBHTuSgkW9yAn/1EQsXW04QWF+7tJJvmkzhb9+BndoJa
 85NPzwizBgW/N3bj4qeojHND/7n60nG66MplBe4fUEH7Ye2i++XCOWXXQKRO9yd5QVWoaF0B19i
 0WsZ9NTTm+jiyUe6DEoWi2kLrMf4aiBNa/IFfqoeDA6C1Y68F1xY7QYHSF7QF2f6dh1rdzZT3dD
 iicv1s1+kzzC9fZQBbhVe6c29X8aHHyERs0SUmv9yzQEkQCn07fawBfPWrAUlnFS0X7rccvkMDn
 MchoU1Ci9iC4o6opMk3hXeYDjmrzOz0I6335sWVPZ6A/RbhKFaMy06TLf+UJgMV/lO9ZKiM9NL5
 8sBmBm1+PgGKQmabzR2aF3xskm5VGdezrx2V18dC3SR+k2oQOGtGB05X0ln5Q6d89GB/vReSYmz
 2fCFsaAZp3z5UhNOVHzKEeNqYOLnVj/YaJki4FKEbDrrK2wwoU8zcaSD/K0h7yW9B1/xCMY=
X-Received: by 2002:a05:6000:420e:b0:4f1:5058:e5c5 with SMTP id
 ffacd0b85a97d-4f15058e873mr9465844f8f.50.1798229613898; 
 Fri, 25 Dec 2026 12:13:33 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm38401349f8f.24.2026.12.25.12.13.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 12:13:32 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 05BE75F7C1;
 Fri, 25 Dec 2026 20:13:31 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Alex Ivanov <alexivanov@google.com>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, pbonzini@redhat.com
Subject: Re: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
In-Reply-To: <20261225163135.3822200-1-alexivanov@google.com> (Alex Ivanov's
 message of "Fri, 25 Dec 2026 16:31:35 +0000")
References: <20261225163135.3822200-1-alexivanov@google.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 25 Dec 2026 20:13:30 +0000
Message-ID: <875wwhktjp.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x429.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alex Ivanov <alexivanov@google.com> writes:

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

Can you share the workload you were running?

>
> A microbenchmark on the ARM MPS2 AN500 (Cortex-M7) shows a reduction in
> median host CPU time from 1305.86 ms to 24.22 ms (53.9x speedup) when
> instruction and MPU register accesses conflict in the primary TLB.
>
> Fixes: 86e1eff8bc31 ("tcg: introduce dynamic TLB sizing")
> AI-used-for: code
> Signed-off-by: Alex Ivanov <alexivanov@google.com>
> ---
>  accel/tcg/cputlb.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index 8f5f834a87..10e846b673 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -460,9 +460,7 @@ static void tlb_flush_vtlb_page_mask_locked(CPUState =
*cpu, int mmu_idx,
>=20=20
>      assert_cpu_is_self_or_stopped(cpu);
>      for (k =3D 0; k < CPU_VTLB_SIZE; k++) {
> -        if (tlb_flush_entry_mask_locked(&d->vtable[k], page, mask)) {
> -            tlb_n_used_entries_dec(cpu, mmu_idx);
> -        }
> +        tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
>      }
>  }

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

