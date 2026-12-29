Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF3A606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vn46p3xc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiOVD-0002IM-Mf; Mon, 28 Dec 2026 23:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVB-0002I1-SX
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 23:07:57 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiOVA-0004t3-4B
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 23:07:57 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b9c0600071so3780502a91.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 20:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798517274; x=1799122074; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mig3lukE6PmWgCfHkacBFNti14gYX0G0dI9UKtcJ/SQ=;
 b=vn46p3xcLqGXgYxtQ9HbVCb4sAmfVwFmi4VmzQRj2J8ZztAxow66DWXBrrDsWuvypo
 diN/arxKz4oxKoJU+YZbl/8dM6UX1hsmipp8f9xm2snVOLyHrgCF5EYXpior3y+VMBp/
 mzx/svFqAOsoy7Rc/5hY1/6H6izpN0QM730dtvVDmecSAk/67O+/SPWBufxtdBN/STXs
 alvk3sslRLf8sUEvs2gHJe8uOHuZUz95CEwJZXqdMCLIn+dxJllzVKGMTuLwDe9dSdEb
 IADKJj6c5E0TWIvwJKgMHdo57gVKJ8h2ifBLIYD3THy8CImcSLLRZb5P08fmNZwpKyid
 O98A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517274; x=1799122074;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mig3lukE6PmWgCfHkacBFNti14gYX0G0dI9UKtcJ/SQ=;
 b=Pkv2IwU2uBEfi2OI8PoB8eJ6CAzy1SCSFSB03ByMw//RZCDloE2urtEr5eQbEyy4il
 RMF7FrE66EuTr/xiBlC9vPqUmHLVPBERS6EonE+0dkduiXIV+dFak1zIugpxSVvMthiB
 M2pGBTkBWnIB0/jkEOfDUMaN/4K4MEawMLrNvuT4NrcwGo3PPpH2wmPiqGbW8OuG8j0G
 7YIDC0H51th3uUlFPW3Ft/WVz/ZypkuWxy7g5HiM6QWONhQv6gEfWYbxz35o7QPJxif3
 h/fh5a5Dgy67gbHAvLU7oD6hO59wpg+5F6v6mKI7E8KV1L39VRpw2zHDHTC0M8YdeN26
 nN7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF2I+IqDPpZRPgybUHsRUBS3tNfBpIoSt+7AlZCt8NRhf8bYn6wGUSntwrPtfV7ISqyayLqCWdhpDCo@nongnu.org
X-Gm-Message-State: AB4q+uElFjgbsf8MUkPTmISxdgGLuw1MzOTklXdX7GoXaPbzzKlMm6AO
 KYuooBIEgmIH20yRfdqGZry3qDuTZZuYgCRgzLyy4pMkbCMoZ/YDJWG3bBL7OObKTpw=
X-Gm-Gg: AZFdTZcjOGostg8A6tuDGTg2bxl4xZAUXsGvgKD63AV1wLjNqfLKl/z0aHQYHQu+VPZ
 Q2NlgebqnD61sRollpaDHSs0IGI0UUmV5yqfV6yrZ/ySbd6wRZ6K3qfsDzpVY/wLeC3+5pNoB1f
 sKbm/PLTbHX1VDe/jqR88F1iTBKgthMQRJDx8+hdNUa3YDntWbsnR9sDSV5HzTmK+g67rKCU3+S
 rQ+Y32IMKHoVqptfWeM92k9BsgSIF+qQK45alkQr28lXWgTWrWqcF7PnZUK09Pbi04VUw235zjw
 QUoabJ9UJ3kJDhi73BrlhQ34snZMb0L0R8WfKjTXYRxLsGz2GrzIYrE/H4AnBuKKlHRkYTq+qOI
 1QbuN87oLbXS9jKzZhyKxhyq80SCUGVI1dE+dvAlQDCZ51r1hxM9oP2uHsuh695EC7xSNPU0MwY
 nymnIeobEqr+jPOVzrnUINF5XYYDnDV3f/jUCO1Cwy1kPuApc9WKtrcoOU6dhIeVLoFpgNuxd11
 IocwP09H2UJaKolKivV+24HbH33dv2RZLzNx0fDkVy3dpgZnSPBK+mWFNBjpzSxPqJ57Kh2w9vd
 r7+UOKvhMYJvFbo/b4kqykK2aXxtl26bfOAkElU8E0LeTuS1/M2UTjJh4XjB0r+ZfQ==
X-Received: by 2002:a17:90b:3f0d:b0:3bb:ae46:1294 with SMTP id
 98e67ed59e1d1-3bbbb7c6b6cmr18328088a91.39.1798517274303; 
 Mon, 28 Dec 2026 20:07:54 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm45816560a91.5.2026.12.28.20.07.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 20:07:53 -0800 (PST)
Message-ID: <db1c6f75-f979-44cd-9f05-37ee3253a0b3@linaro.org>
Date: Tue, 29 Dec 2026 15:07:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] tcg: move gvec min/max opcode lists to file scope
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
 <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1033.google.com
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

On 12/25/26 20:04, WX Chen wrote:
> Move the opcode lists for vector-vector min/max operations to file
> scope for reuse by the vector-scalar forms.
> 
> AI-used-for: code
> Signed-off-by: WX Chen<wxchen0913@gmail.com>
> ---
>   tcg/tcg-op-gvec.c | 44 ++++++++++++++++++++++++--------------------
>   1 file changed, 24 insertions(+), 20 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

