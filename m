Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D8D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dDn/OH64
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiNIS-0002gB-RM; Mon, 28 Dec 2026 21:50:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiNIR-0002g1-4c
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:50:43 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiNIP-0004tC-Db
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:50:42 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3bc6a363646so982540a91.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 18:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798512639; x=1799117439; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IIM4BfluWN2HwuzqBKHa7Fu8YJM2a7N7MT7Wh542aHc=;
 b=dDn/OH64qGAHqsgzukF6U1edTdTfNBZ/TvFOG/oyqTMFEdAKg8SxBgPq6bSJk2ak2T
 PgKInX3nIOhDQkqylW3ImUMvcPMd2cpt6xwcqhHWyRJWqLNuRXBsUhxWHYChvCaeDkAU
 Y9J/cCkrf56yjxUaZeDF2edQz3v0TMggrPq5chYCpfcBfNL4TvjEzAW4+ZLDMzeQ+9pc
 xhjnu3rXyTH39rCqynz1BsRK3Avoi3k4PjiRXus/0kP06n2BC0kwR7vMSwWu3Mt2J0Ux
 Y2kQEdgJwnkEqA/C/fGtSxf0KmbwdIrELxYhbr/7Gk5tUp5yh3VvgvHHZMDocgRbAbn6
 y/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798512639; x=1799117439;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IIM4BfluWN2HwuzqBKHa7Fu8YJM2a7N7MT7Wh542aHc=;
 b=QI7U8i2U4ZvN50MY0LCAIkXXajO5x/Fe/xUJ6SnUR8UZuPklZN3fTWM1+d5Eenivwc
 DaQV3ft52KUFQ3SS44M6L0vPWgaWl7rgMu/ixaLobKF/MOu6cKqrVIOuEG1MGLYn/zxs
 Tty3vckiiS7rDgE6MCjr0DaIKnR3o8XlajJoU8fpBh9K03mhqg7TRPpxptTlqrcPhVBV
 RrgN13yivsLrEN/7XyUzlsv/hjrHzCaew4BHJ4PXIIAPznFbFbfZSslXjZFj9ohHsWTJ
 sLgHAXkrDeKjxlau78y2mgcxEiVlG2LwK7zcJdyiPsSOJrVA7z1TaAJOB1ciBk3zibCh
 WsAg==
X-Forwarded-Encrypted: i=1;
 AL+hErHy9a7OvIiNPtrqIM9QGj8ZMfWpwo325IoUeIDfp620X4ygLK528wZN27bbC97ZVyAVDiPOSUJqCwC+@nongnu.org
X-Gm-Message-State: AB4q+uF6H5Bmf5mdcawcBPgekxNiNyKwCs+pdSsGx23JH8A48ibw9mVA
 V9/Uq2+xy4a4ZD4Dm3Nsu6sWtB2zYhrflNyvgoLxYsqkTRtJ2Q0Ej11i5QIiwF+DIsCO0v6pQv2
 Z3pemKEc=
X-Gm-Gg: AZFdTZcZUcX31naL+TZBiH1YJLThynR5DzVsySj01AqOALTQsW2r63FCbFsqrMGaEPv
 5npfup3zOSYk6MoMzcdfQwgBXZluBpfk09IrO6dwIbbi353IkwXBJ4jc3PtsT+EHosX6pLLjI2J
 RIaQJ3XCabeFP/adSEGhx+vdxI48fiNS/ntDLKv8GY+on9/85+wDFI9V0JEBl0D6jpbQoblpgRr
 s+WNowO17IPEsTaXV83LXnoXdp4kWoCm9bB1tGNmKhL67K/psqKKVYd4d8Lc2DY4WYIp4MYlOll
 u0rf3wk1i+tkAAG5O/BR4Bymju7FVAcfNEfxvR+C1lWXgFe4uX9VCNjzmYID9LBC5BS52d0Jk5x
 gbr3UaSW8ZdVyINQp+1wuQ2hllgk3+HGIirlMwsK1SB1xNlkHMqtqOY+FPmIArU5k9dH3lTne8g
 7buMpQKqOF24WjCchV4rJ61Ma+0Wfv7L2/N0Y7rkjDODL8wEYzm+UwPknlwNItbioFJ6KlxswgG
 o69tC6Hcow8tJiY0IHbMAyMbPnWhDV5Dsvr+DxdGFW71U0DqQN5attwDtyFDn00V5A2+MQn27hy
 TVqGDNTrW1ba9gvju754pf8wyyyzDgm5k2T+knTRhouDqxGLrK8ch8lFl27RlLMEFA==
X-Received: by 2002:a17:90b:4a89:b0:3b9:be45:8265 with SMTP id
 98e67ed59e1d1-3bbbb4a3bdamr17672907a91.35.1798512639152; 
 Mon, 28 Dec 2026 18:50:39 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc95d30c93sm7750708a91.12.2026.12.28.18.50.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 18:50:38 -0800 (PST)
Message-ID: <fa0c6ef3-9f2f-4ee4-b7f5-0eec66647888@linaro.org>
Date: Tue, 29 Dec 2026 13:50:33 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/24] pull-loongarch-20261228 queue
To: Bibo Mao <maobibo@loongson.cn>, qemu-devel@nongnu.org
References: <20261228081032.2627954-1-maobibo@loongson.cn>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261228081032.2627954-1-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1032.google.com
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 19:10, Bibo Mao wrote:
> The following changes since commit 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093:
> 
>    Merge tag 'target-misc-20261224' ofhttps://github.com/philmd/qemu into staging (2026-12-26 08:58:35 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/bibo-mao/qemu.git tags/pull-loongarch-20261228
> 
> for you to fetch changes up to 1185d225fb7c31516409be7785611421d04b42df:
> 
>    target/loongarch: Report the 3A6000 identity for LA664 (2026-12-28 16:06:34 +0800)
> 
> ----------------------------------------------------------------
> pull-loongarch-20261228 queue

Applied, thanks.

r~

