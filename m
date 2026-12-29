Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C88F606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I+qDdmcR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiSH5-0005sD-Na; Tue, 29 Dec 2026 03:09:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiSH4-0005rp-H8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:09:38 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiSH3-0004nO-14
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 03:09:38 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso2073386a12.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 00:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798531775; x=1799136575; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dDHonIOGgBeNAYpDiAZX7eedCHlss6g6AgoqqaaGUic=;
 b=I+qDdmcRlq9h5vaAXAD1grDfaJFw8GeHQNHNIjWKonxID3Rd943Q4b1MGgV+J+6rgp
 WYm0MpoyM58Jlm5ERMwGq3M2OgXsIOsPUTyorKWQvNaNBj2aW7pUP95zHF8NaQmzEn5B
 tRAH3Heg/Stli4v3JObhW7RWTfc4/d2g/lXdH0SizS/9LhDiRf9WZmLytSWiosYZSmbZ
 WSDwsgbezHTvYsGRczaGP31lyFaRt5I3HA4pUzHMXczUuppSy+O759tgtQ8GI9HfoouY
 zpU1yx6hT9xkGR3T3nBh7ia3/7ddKXdCerHdcBStJoCuL/zcSulnuqSb52My1bHQPqA3
 ZMhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798531775; x=1799136575;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dDHonIOGgBeNAYpDiAZX7eedCHlss6g6AgoqqaaGUic=;
 b=dApgPWv73uty0Sz7RHF/tCgfjKXEWD1Wh8HFBn+2ZGfGhuKCrJqJTu+Q0q1lEYkofR
 FGIWbCa0UOUOt1iSZPvVP2kiySWiUKcm/rUxwQTxp7CmKJNnzi/NLQ6X0ygCgbtRY9zQ
 Sw0iBfFjo9SHSh4z5UNZVwXfm5QsNFHBZZJvAK7H1iBIZmX/DieJqU7qeUpyXMIG0paw
 8/DHSZMP0bpXDHrbw/2pQymKkrSSaLeghKtolI+sG8+zRKSBP/opiGCYrj6xZ39ZtjS2
 0OEFVFqSXNFeKHsaBWNUKuFLrYtNRo43B7WE3YbixW7EaPZyJP0klBo3hFDHeh0MXOib
 Gyqw==
X-Forwarded-Encrypted: i=1;
 AL+hErE4SrUyjWt9+DQ3ZnPVOVI/IzQSkZD8tibmIwz1f+mTgrpxQZzRFAD+3VoWqzX5MLN6Wg6d288t6iDz@nongnu.org
X-Gm-Message-State: AB4q+uENdeQjl1qLevw6WC4a9OtSe4kpGd0tgIcqykXglfWvSiomZ0gh
 Q4538XKZNAdaQsxaQ73RcGRdf8POWpjfQyzcas78zQj7/g4ET+O+ClmEnu+tPwM669I=
X-Gm-Gg: AZFdTZcWEjm9ZqQiMXW06kwwaJ3LXyNJ2FH00Tmu1JF2DMV/y1YwHlyQVzAUzdPvAX2
 OGWnsw69b1s2xdZBukZvBzT0y6cKtt7hW8tcHaYejUT1E/T7Y+MTtbLOs/M+HEYrkJDcDLGcN3r
 3/fQ8Iir5bRAAD2qpCq3GHXQTFcBNZIA43/ZDInwb+kStgx1RulMnImnluBGD/ZbS0ptelRiSvQ
 gRWoAwdPnuDYIJqbnxQe4K3YXy5Poku0TM2zK1pNPoA+UVuXOGNbucqlLl1tfNHVN74LS9IZ8aT
 SD/qOTMxBkUkxgX2xfnYKxIAGcHbFDwhPnS2Fi3NqjfAL5JKRTCmL6II0CwuEwWqXOJewItFxCS
 MQG65ncUZxvk1n6ajE/5QjQQjbEy06IIx6Hupk9ZFXV8HN3HuaXo5ODYkaTe8xddVfyqb2JZS1n
 nt14Wy8YsD24az1hX0IsIIkPHLdZiu5402Dr2hYTs4AgkExUJ/OyYA/MbdoaG9dYv9kvxT7dTcl
 48U3I0D3XU9pZgSedc0bUSWe018womsCYrVtGgbIH/naYkL6fcSZm41+ZRNy7mzlGj8lqyR5CIC
 yV4dbdmZCUy/q+ss8BOx0MMdHTOMtu68lAjv1aQ53wCHTI28Kpz79TrIB1yFZqJRMQ==
X-Received: by 2002:a17:90b:1c91:b0:3bb:9fbc:54ec with SMTP id
 98e67ed59e1d1-3bbbb6b5a65mr17829825a91.39.1798531775078; 
 Tue, 29 Dec 2026 00:09:35 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm38628707a91.8.2026.12.29.00.09.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 00:09:34 -0800 (PST)
Message-ID: <89943a35-27d3-4a5f-9733-210e05ffe07d@linaro.org>
Date: Tue, 29 Dec 2026 19:09:30 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] tests/bench: Add tb-hash-bench
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261223102740.80448-1-philmd@mailo.com>
 <20261223102740.80448-6-philmd@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261223102740.80448-6-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52f.google.com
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

On 12/23/26 21:27, Philippe Mathieu-Daudé wrote:
> +static QEMU_ALWAYS_INLINE void measure(hash_fn fn, double *lat, double *thr)

always-inline without inline is an error.

> +    static void measure_##n(double *lat, double *thr) \
> +    { \
> +        measure(f, lat, thr); \
> +    }

That said, QEMU_FLATTEN on the wrapper is probably better.


r~

