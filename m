Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C861606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsUMRmo0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7od-0006iZ-AU; Tue, 22 Dec 2026 16:54:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7ob-0006hq-5h
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:54:37 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7oZ-0005pL-Db
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:54:36 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso1319929eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797976473; x=1798581273; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OztSLwLIiHQ9bxHwQbQzONgAvpzUFEuBBDfW8coZoXQ=;
 b=rsUMRmo0iI3h6ud9Jf8oKChC+oTDaa6deEbK1AyaMpfEVkgiWRAnj6OgMMQOZW9HIA
 oI42s+ZFI9tH/wDMn1PnN1AbQan8POsb6RylWPI7kz5bOP0X9a4woN60LreYomtTQCsz
 neicYb3lYcJ2+u0LN3TgjDAHFQtYr/EJ9qR35SbHaRJZUXZd2LpJG3WHXa0E+x3U7BJz
 G97QPK5CWLmAhGmquqpvJc6KFpIRnpWZ1a1JByvqntNVpLr0ggEtJbMcqprFVPDfmdGp
 W89auYlO7gefR0uI2ShDQxR9LfHKUO65NftrImIASoQLLgf4WeDFMEfM7+tvsLqrJyMM
 5eDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976473; x=1798581273;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OztSLwLIiHQ9bxHwQbQzONgAvpzUFEuBBDfW8coZoXQ=;
 b=rLT5ln+vNKOhOWi+NAAipzcoGUzmY6R975Cp9BBv8PnyWfoOGagRAlatARLrTnrjlh
 rAW4ps08CEXmPCf/jpt74IteI/a4lQnCwtmjTfC7LCZ18yVSmQCzCpqlMtu5T/XxQxHW
 Q9rKK8yvFESCA/igYPNTfwvHnpTkL1qI/9WYe5jmTdp83fizyA8alJTmjBaC+6sapo5r
 g/egZQFo3fj4uiA2ZlpdqF0G4BD4+cHwnI4Ost1iiHfpz/R/3Sql77P41dOEzlZjOhPS
 5QfN7MSyJPWCaz9l/fbZ3rVuliOT8GYud7DCHmXVFkRcGprNs5ToUGOT1SMppks+pq1N
 98yg==
X-Forwarded-Encrypted: i=1;
 AL+hErE2WCl7n3W+BD0gXySsLbS3Ws+vKEu+v+Yx2I+fq6m7jykjEVx985zqBy6GPQIKGkIxZ235SQo+ieb7@nongnu.org
X-Gm-Message-State: AB4q+uEZIfIAE1IFOaU5wnW4FUrGyh3JCFGBcEZhKWbzUB2SRQqRJI7u
 4Tsf40H1sIMhk8PWcF8Jg382ktRMkNqBgTHaIjtxIiGwi7SpcklX9hhuHVjJgYLlXJA=
X-Gm-Gg: AZFdTZdpHSWUtwqLjbLFOfk2i8Jt1XQmxs0KE7z+GMxINB7Sjr6h5eT/m3U1yvXkZcb
 UpFS0bJ61Y92bK5e+N/DQOQvgxGFmSlJPQPIBJj2/6p8mB4qLOnvRer4BAlW3Jqdyg3wZrgR2Tk
 0weTduwEUMXz4vaKI4okbgXzgn0LdpP2ZRBJdTYMnEt/DoMqrZKqAiYhx8ese+1UbkKFrB0l+Kl
 6k0MxKzaGgjiF2HrQy+ywRoBSyVEJXrs5E8e3S0gU/tgwPOlGAdnkz0vzsGYAYuxgurgiSf7MA4
 +UW/ZU5ziX3sAVEL99olyh3a5henz4dGfr43WTo0xyVsXMir0C0wJCmMpKEmdFAE2q7/1KG1rFj
 3xMuJTtpCy6itgkPGvQkK/OwDmf7p0oaSMRKV9Hpiuj6qJjSRDoej+r9TwQobd7wPJQGKi6p3/G
 UPT1VCI2+ts6f50xR5PPSuUtUL9SRMxX9+C+0H4GqDoXqzxVrDJX9fVpOnFMl5chY27i0bqAMH8
 mH9QzVzdt4xjmNcVet0wrKKJqxlTSG9Wh3S3EAb5YqddIxdR4Wm8yZVJkIFv9jM5G3fdaJmuZFV
 yGI4G/px+5/kdTf8Z/IoC8qnPbOCjgIm5zcmeYpzKULo9/Wz+jG3t6ewlM3jlvq/YmOmU98=
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id
 5a478bee46e88-38b1822e6d3mr5178365eec.11.1797976473451; 
 Tue, 22 Dec 2026 13:54:33 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm9102615eec.3.2026.12.22.13.54.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:54:33 -0800 (PST)
Message-ID: <6d3e60e5-026b-40cf-92cc-daabf62f440b@linaro.org>
Date: Wed, 23 Dec 2026 08:54:27 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: cpu: purge HCR_EL2.MIOCNCE from QEMU
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261221095915.92719-1-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221095915.92719-1-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 20:59, Mohamed Mediouni wrote:
> HCR_EL2.MIOCNCE is a broken feature described as:
> 
> Mismatched Inner/Outer Cacheable Non-Coherency Enable,
> for the Non-secure EL1 and EL0 translation regime.
> 
> It's known for data corruption potential and has been
> retrospectively removed from the Arm architecture.
> The field has been re-defined as RES0.
> 
> As such, remove it from QEMU.
> 
> Signed-off-by: Mohamed Mediouni<mohamed.mediouni@linaro.org>
> ---
>   target/arm/cpu.h    | 2 +-
>   target/arm/helper.c | 4 ++--
>   2 files changed, 3 insertions(+), 3 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

