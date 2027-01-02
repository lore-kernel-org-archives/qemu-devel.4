Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5EF606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E34OogEt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvy4-0002LA-LH; Sat, 02 Jan 2027 05:04:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvy3-0002Kr-Hy
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 05:04:07 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvy1-0003UO-Ff
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 05:04:07 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1cd844d8719so2255078c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798884243; x=1799489043;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HPW0DzkQAt2zSX59kAK78HK/tNoAbgHE4DhSdGm2Uhw=;
 b=E34OogEte0oVsclJyiUoY7QbGnNbLo+IExzKd+UWLMaS4jPUT5Umt4JWEuM8Frk6LW
 wgLL4R/OoLQNZkv/lhJmIe2dK8cCj8KDOZyHZaxenB9RIMvrxJsARYBbQJNeqlhhVbBI
 q+TxKPL0cwXTLwMqldf4QdhHGexTsOZbsDv8np6AvVMg2WWjhqUXbbRmcnDY8+r5bqdo
 cOM7FVr3AC6lGpFsX3n6KsAAKMFRtwFXZKMkGqQSRWMP510POGk/lKeYECooFjciC0aJ
 q5GhBSjU8sx8ZB1lQu/+HrD54LrRa+H2dOVkHI0hwuQQbY5iZ57SQn9VzoFzPdjVTVYY
 IV3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798884243; x=1799489043;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HPW0DzkQAt2zSX59kAK78HK/tNoAbgHE4DhSdGm2Uhw=;
 b=xK+eNpkSJIHKkptUQKKU6qnj7dTnOXfhwAbtBXfd4K8epJqHcLE7YLTgq8TbP2ENrv
 lspVEdQ3NOH2kQxIKaLwAHLEQq2Vdb8Q7QVCc9Ke2JSXXvUMNIJEZExLhkjolpA9R9t5
 SFhyIGlR3wJK04bORZyonj/xA7fN17wJ/pRfqTjd2/1S5A2lrbW5gwN/02sFNzRQUSji
 +dKFQM5/g+D9qESwip32+G97siXxiXuZSCqbyuoY4//Rq4wHLEzWyDvknlz8ld1MsMD6
 M5ivT+zw34yQM/UHzlfkdyMsgP83Vq10vlyWuujoGeHX/Jd1E6UIxy+FUHNsCneASBSC
 hm8w==
X-Gm-Message-State: AB4q+uGHmAO3atAXfd3MtiOrmrmQR9ROWdwbLqdM3m8TrfyiPvuG1Utd
 vQsVQyaJG0gxcY8jmeC8kPGKbQ9+pzqJJAnNyi1iowLVGgwnwllKJdBDQT3TKzDkXUj8Lmxek4u
 i4cK0wWo=
X-Gm-Gg: AZFdTZccXYgtFetPjDpvAV9YnGVHDyTrBL8BEJGtNfnpNBN7rAdyxhBSDgQBKYBBUBO
 RwjHmrIG98ZsnfiRlun2LuNNMWUkWf/HuG43o5VZ6KxPuiA4sEIKI2VD2ur2eL9/74L8GRy8BtO
 aEtgKWZA58ZKBIUgjN7Byjga8jmIZvwYnyOBh4S98+d9+rDPcn046vUZDIxHkHhosR0odB3Fmiq
 V+YunohwKaB9KvcYdR5jfvjR46uOTn9HEyYw+0e1zrlppr7KB7YtE1B/1CXO7uJa6hagSDlQRia
 JZTsgu8EevVDHg0i0uqw8ug0GxbyIlw5fbXkuS/ehylggAEvlbjffv9caQWwea0MZAT8Z2a5o2D
 nctLQ+Zc4MPsRITsdBQEKFXNXv7wHKjOAB4P3F8MD8KlisfbaIjBpf9UNeAxfdAEF3RlolrUIM0
 hHU5DrcAIuTrzJw8hFJ6q/TIhI5nxvlhLdD3nvohhOjVSbTsYduF96E1VqDM7ClosUn4tc/UJDL
 zBAdG6sU9VaEidhCrkP5ls290uQxZCRBKcG1JIZ1j0Q5wE2ifiZrNW1pIApOYt0NEvZuE/nzmMw
 +rDBc8EBBiYBj0UAEJAxe8qkmktbw8FDzCp623ytAN2n/rK4WfbrpfwkdQ3wzI1HUJSU
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id
 a92af1059eb24-1c9b7bc7f14mr59127426c88.27.1798884243244; 
 Sat, 02 Jan 2027 02:04:03 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132591479c88.10.2027.01.02.02.04.01
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 02 Jan 2027 02:04:02 -0800 (PST)
Message-ID: <2a624016-908f-478e-97ef-8805135a372e@linaro.com>
Date: Sat, 2 Jan 2027 20:45:26 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: resend a signal that reaches a thread without
 a CPU
To: qemu-devel@nongnu.org
References: <20261220053439.101407-1-takano32@gmail.com>
From: Richard Henderson <richard.henderson@linaro.com>
Content-Language: en-US
In-Reply-To: <20261220053439.101407-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1232.google.com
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 16:34, TAKANO Mitsuhiro wrote:
> QEMU's helper threads, such as the RCU thread, leave SIGILL and SIGFPE
> unblocked.  When a guest blocks one of them and sends it to itself
> with kill(), the host may deliver it to such a helper thread.
> host_signal_handler() then calls get_task_state() on a NULL thread_cpu
> and QEMU crashes.
> 
> When a signal that was sent by a process reaches a thread with no CPU,
> block it in that thread and send it to the process again, so that the
> host delivers it to a guest thread or keeps it pending.  The original
> siginfo (si_code, sender pid and uid, si_value) is lost, because QEMU
> sends the signal again itself.
> 
> AI-used-for: code, tests
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Better to block the signals up front in the helper threads.
Then there's no need to re-send anything.


r~

