Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E540606A687
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DBrhZk4g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj55r-0002Qn-8f; Wed, 30 Dec 2026 20:36:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xj55p-0002QR-Bp
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 20:36:37 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xj55n-0003Bs-Ki
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 20:36:37 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38a456f1491so4060921eec.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798680994; x=1799285794; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xy7VJrt+HxK9qYa5P1Kz1r4BM5MZJQ9Qfzzm304/TOk=;
 b=DBrhZk4gAFdwdyTiEDwGFkV7wftPtPKgbbOpWOKMYzwv2QNxmIDtsZ3yCIFEnG+R2Z
 efSohInrt9xERg5zuEg0j3EMwycSh7iGSNkGbjUIkPBPu4sIpjnhWYBe0djJzIP1OyVB
 IAnFK0eQU65n9Ar8k38HnHOUakilw8+8TMp/qfOWD6jRYRR0DmVSuEtQLW5h04MENyOn
 sIX7uzgc0aSMjJc6OKcZ4zwNtB4OjwurlEwD78tRMESCgH8TcoUYHX2fKNa+n9oFOBSt
 058Rdby5Id8k5Oe9UeAWbVN4/lR8PfZeLrQk1JwnkJyahRKSYgwZQSxUROqIRCrGanrC
 1vUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798680994; x=1799285794;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xy7VJrt+HxK9qYa5P1Kz1r4BM5MZJQ9Qfzzm304/TOk=;
 b=MYtxgINE5ifqUJtuQdenlwk4t2B13Dobtt2p1KqSdwMVUjZjvS/UOHwWuuNlqPjlIV
 ryJ+LeSdGDQ6r3l0opUhkdPJzzNQS9PO4xb6xB7UFSC8TzWCdeiAxsfPdRXFFDS7iZY4
 4Xn8onaWtkn1Zpf932aQ+t5mtjjS+CP9aXS/W4zkTdINmn0txWyP4pwgVKWWvchxUq+4
 Hd7ldahqLlN5mAJBGogRHh3H85tIrcDk50ts7ChWgGZmQUA42DhkeMrsDsgOzsjqPLFa
 XDr/icF/zBapUMTC4DC6eaF0zP8ghXEzQi/XFwv/5zSqz+3kGywexqXWBe3H/vvT5/u7
 qiMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE75pKfBc+Dqtoln6qe/Oqqlrq3v3XoBLpNrvFFzkTanCrl4dfabwgJX+fnlSvfQ6HLYwqe78HWoCbJ@nongnu.org
X-Gm-Message-State: AB4q+uF5n70NiYCZubYzHXNdDCbI0oreqnMBJma/blP4UdQlVwLBoy2x
 74eOF7wZWv9bZw2Pkt74kRWLrZ2C2r4gM352XmHSB5PW/k5pw2RdJ+jQrzYxJWZEEFc=
X-Gm-Gg: AZFdTZcAKUkzLqngJT9AUZfR/IWq77ZMUsanV+H4j+Ns6DoSVdJP1R2JkI8VEf9UsEY
 lT8OJdmceZIhRzgc4xQpUNYCCFPrrEIZ/TXzZQ70gef+FX0QvwWzw9J5orqH62FZ/pfkcDFo+tO
 v9SeVguMjjOyp8XSE39p3XCQClP9xCPXgMIuzdwiHO5rtr0N4vS4ql9uet61tMBjavbzUeyhB7C
 aSlGQcb5+BMbvSyB0+2Zfo6u15WjxPceSFpwBUh3/ia5+aeejMO8Q2haNScN9JVgDrdBIHM2jIU
 mGncf8sAmZ2R4ymh/GZ5ZF5Bajp28X3Na9ERns7bPQ4omJnth5IrL15Y5XUNSVZ7rLWQwLaOuKs
 MxzHoUn6/uYbiydQkUuKEey66C0fC0Kcyhmkk95IhPME06Qh8cDU5NoBzLEPaQDojIws6tZ80oj
 mCPGk4t/XIT2kSiI2chfc6VMmqXtw0vzZWRVLhmFN1RlJeaiJiU4c6cZmwVI5aGytgMxeZBbsqf
 Njihw4jRQhj/C3iZVo+LIo70aZ0mbk090bR2UyhOz7+kSmYEBd7OrALI5IoHpQvyp3haTvIljV7
 8gTSneSYBbOBkppO+kCtS3Ptf5OjI5sGixttH/grQEMEdOGjET0skfL796brD7ng8Sb/Ag==
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id
 5a478bee46e88-38d472d5fe9mr19774670eec.6.1798680993650; 
 Wed, 30 Dec 2026 17:36:33 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24cecsm47713416eec.10.2026.12.30.17.36.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 17:36:33 -0800 (PST)
Message-ID: <1eded850-a397-4c77-9d9e-280c309ec722@linaro.org>
Date: Thu, 31 Dec 2026 12:36:28 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/tcg: Always call cpu_exec_exit() in
 cpu_exec_step_atomic()
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org
Cc: pbonzini@redhat.com
References: <tencent_E7DE8BD510CDAF8E20673FC1A9F36D1A9C07@qq.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <tencent_E7DE8BD510CDAF8E20673FC1A9F36D1A9C07@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

On 12/31/26 08:34, Quintin Kong wrote:
> When a program has more than one thread and a misaligned atomic
> instruction causes a page fault, QEMU loses the arithmetic flags. After a
> signal handler repairs the page and the instruction runs again, the
> program continues with the wrong flags. On a real x86 processor, the
> flags are preserved.
> 
> The reason is that cpu_exec_step_atomic() skips cpu_exec_exit(), which
> writes the flags back, when the instruction faults. Call it in both
> cases, and add a test. Move cpu_exec_enter() to the start of the
> function, so that the two calls are always paired.
> 
> AI-used-for: code(partial), test
> Signed-off-by: Quintin Kong<quintin.kong@foxmail.com>

Ideally, x86 should be cleaned up to not require this writeback.
This should be fairly trivial -- use the proper accessors for eflags 
rather than assume env->eflags is up-to-date.

That said, hw/ppc/spapr.c has a board-level callback that is not as 
easily avoided.  If it weren't for that, we could completely eliminate 
the target-specific enter/exit callbacks in question.

Therefore,
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>


r~

