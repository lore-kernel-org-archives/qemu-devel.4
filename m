Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A51606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A0Y5CaZ2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjmbq-00063P-Up; Fri, 01 Jan 2027 19:04:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjmbm-00062u-3w
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:04:31 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjmbj-0006bJ-Vk
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:04:29 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-33fb4680717so925700eec.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 16:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798848266; x=1799453066;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aUyHo5HtgGcsHqFwgttnd1csRNYec6bNUjoG+CXkPlI=;
 b=A0Y5CaZ2Fn8c59v5HKDA6AQiabDn2U0myfYTs3GQ21LO3AGRyNtaZuJlrDk/PKcH0A
 F8INCL0M9wB0f4nBAx8K8w81hF3sFDBLBF2TcPq0kLi2J6uRLIyWEU7FQ4Ex9WR73JDr
 vlVSthiVV+JKCUZgU4ghAuPt2/wdQUwsOZpuwkMGU+nQTWkJiyEEjbauyHVmOUIErMrX
 ofg1PeeqCBAEL59M7T/LTu0jtS4FngtVActJ8H5qvBtuVTZD1aBsFtRzIMOp9+e1HNb2
 5L9kJdAyGaQZYRCMQcahqe5q8+8RbemMGaea1qGjaxorNqF2YDOk8idsrgNhExkKJ9aG
 i4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848266; x=1799453066;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aUyHo5HtgGcsHqFwgttnd1csRNYec6bNUjoG+CXkPlI=;
 b=FA/3WWdJJefa270SLxOmyuN1XYsx47Nb0u5b+4bIu66xWIGh50yUy/edx/5ZTy7urz
 jcwOAnrSIaHj3am9AtRguWGBpfdIS96+EJp4wO/sacY9Ll29QcmSzDv2JzrrT7fd6TTD
 +R8vqkV87SFeScYN+wEzJGhh07slmq4LUPU9DVZaUkfqiKWAwrIbqyQHXQFO7JxKk9hw
 T4We1jJ61RaTOHNkP7HqKL1bUqclg9Mn+kW1226aokFdtoQ6KwgqRqmK18ZT87z0s9NB
 sAQcsfMZlz4LsVf0+g+KhTKYGZJuy/kSA0TMSATyTy9AT1Ja6gkq6g6R7qu1JGBqEz81
 vzpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG7Q6MU9/rrlEJBliq5+oD2LkFb7H9sAQKXiEor/qnKX6PKwm16isYglh/pFfcUEJBEadxzttPQ/2n/@nongnu.org
X-Gm-Message-State: AB4q+uFBwqCRA89hAZJncHjJjurnSb9QE3H8eEJbuXFFY46Uuz0atiXM
 6ul+KYFzovIW809iDyvvtPOg85XNiNc6XmWTL+BGIUjoattQg1cogYC1Em7rwz6r+PQ=
X-Gm-Gg: AZFdTZdV5YXfl+nstfoCjSMROC7t0AY6Mbe1bBOrXL7sbNC9xa2TSUyvMB1CumvU92u
 dawCRq7n/TfQpN0BlwIwpHWjaQscZIIeKPcwb9uU0BUNjgU4I4S+JKPAFaxkgkVGvmlRqOGP4jQ
 y8n1fGuBRcswBwTpm25YgIqrVj3vX/kq7hsTFmnenbHiakBMut8+IRRoViZ69QoCpwIPW6/ElbJ
 mRIwktrS+MOnO9Jbb85a1Bg81LiaMo7ByJiSEMwcpE+C7g1ha+fCLM4KlZ4QObWJxX2yeHPioiJ
 BzDKfN1/kpTGmNNL0fzA/S94YyaLwnVJXvSuz1wzUiOcnjN3EhcSeJVjcebXYa3+0jgA1u2vvt8
 4dnt5eEXEdgeUWtPxeWXnSNGwmvR+3R9YY6GnS4lQ5U0yXna6wQOgBWajyFBxz3ZYu5MGYqJfll
 xEF85lru01im28jG1w10dE2se6X93jR+6O99W2gtJs+0u7XOlgyiEhv+FChDQdEz4yIDOp84yCa
 CuMOetdYJW002Owu8NTWKokEvIUoqsZh8nbZuitg8Ff1CbAOBR9x39638RR6CihpqujfwQKQSQb
 UniMyPDuScDtJIGMiE+zpN5G3js7WBBsdax2mW3vg0za9H7+4+KGE/rLdu3bAAAEXx4p
X-Received: by 2002:a05:7300:434b:b0:386:ad3b:a48a with SMTP id
 5a478bee46e88-38b278cf54fmr54264904eec.5.1798848266235; 
 Fri, 01 Jan 2027 16:04:26 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm107651459eec.3.2027.01.01.16.04.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 16:04:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
X-Google-Original-From: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <955e6185-87e3-4d1e-9e38-ab05ad7f1145@linaro.org>
Date: Sat, 2 Jan 2027 11:04:21 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/29] Mostly i386 patches for 2027-01-01
To: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org
References: <20270101205514.2322866-1-pbonzini@redhat.com>
Content-Language: en-US
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 07:54, Paolo Bonzini wrote:
> The following changes since commit a8576ec53c3204c6335270e7b71270da272bf56a:
> 
>    Merge tag 'hw-misc-20261229' ofhttps://github.com/philmd/qemu into staging (2026-12-30 06:48:10 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/bonzini/qemu.git tags/for-upstream
> 
> for you to fetch changes up to 44082b10051836fba68a3c2cb6f14ce258ccfce7:
> 
>    i386/sev: Implement usable_phys_bits() for SEV guests (2027-01-01 21:39:47 +0100)
> 
> ----------------------------------------------------------------
> * docs/devel: fix the escaping in the llm-usage docs
> * .skills: fix broken links from .claude/.gemini dirs
> * tcg: add implementation of XXEVAL/VPTERNLOG in common code
> * target/i386: Add vmx-ept-sss feature for supervisor shadow-stack control
> * target/i386/cpu: Add back x-hv-synic-kvm-only property
> * target/i386: Do not switch to MMX mode for CVTPI2PS/CVTPI2PD with memory operand
> * target/i386: do not zero-extend BSR/BSF dest when source is zero
> * target/i386: Set aliased x87 exponent bits to all 1s for MMX register writes
> * target/i386/tcg: allow VEX to use b or w operand sizes for TARGET_I386
> * target/i386/tcg: avoid gen_compute_eflags for CLC/CMC/STC
> * target/i386/tcg: ensure cc_op_dirty is clear after assume_cc_op()
> * target/i386/tcg: move operand extensions to decoding
> * tests/tcg: i386: replace x86.csv with insn.json from x86-64.net
> * win32: use __USE_MINGW_SETJMP_NON_SEH instead of overriding setjmp/longjmp
> * hw/audio/sb16: validate restored mixer register index
> * linux-user/i386: Clear the direction flag for signal handlers
> * scripts: Convert make-config-poison, hxtool, qemu-version to Python
> * target/i386: Allow execution of INVD and WBINVD only when CPL==0
> * target/i386/tcg: flush the TLB on SMM entry and exit
> * target/i386/tcg: fix EIP truncation for wrapping near branches
> * drop ui/icons/Makefile
> * hw/i386/microvm: Keep PCIe MMIO64 below TDX/SEV attribute bits

Applied, thanks.

r~

