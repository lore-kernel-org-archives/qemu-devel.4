Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FAC606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q8jB+kwq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjkvq-0003B6-Ch; Fri, 01 Jan 2027 17:17:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjksc-0000si-4b
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:13:46 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjksZ-0001gH-Dk
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:13:45 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-3282db206d3so709799eec.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 14:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798841620; x=1799446420;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=J/I5l29nCa6tZq7X5kBm+e/M/HOXRw0NwgPUJrcSFFo=;
 b=Q8jB+kwq2+d7unFE7EXdTFWqL8CS8sE88WuMf3L5Bf2UZgHq5IeDcXKd6o4MsKbVZ7
 hg5GqYHzKJTTsNK0H/lyIa2OWdQjM5yMRAYE+pT7R3WEiw7P7gnAro90NJQ/jCVvzpK5
 DpdahEG21BdsIQhmjNyb5WP5dx7YPbvb0PkWrEjU224838iqOP8Yyha75oOPbu2E6dd2
 a/c6JNTTUmckT6HTuOtq4JAOsVmnVkoHvgVylLGufuzAP+KGvqqwB2tg+LuGczRj2UYx
 Urtl35HcvvD8Bjta7FPr7r9pmhEx1EheNCaPoKVvAgXKBels3utelPAP+p91Obxh7bD4
 A6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798841620; x=1799446420;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=J/I5l29nCa6tZq7X5kBm+e/M/HOXRw0NwgPUJrcSFFo=;
 b=ieWH3ZobpU6s0cl4D+ZbLvU0phnrCPM/3BCVA7BSOZUeC3sjUvNq2D4g2BWSfOJHj1
 gzBFlggaEeNCCsyyfhulLklZO5qVktHPX/6wph16Y+VYVNWPLji+Eh3C9B0MAmO8Aazv
 imEgw2CCG9G3hTJFhCbXOSxU/Nvoi5eH60HgNfTPnAQClgHFaxGd6Z5fEsbgpy0y1Hv9
 9laLJwKRc/ti18pfnn5htSOByqWEhzjciv2m7XYFuTL7sh5f+BbmzzQi9l1Mhmg3AzOR
 hesZs7jI9FSb77lLjWR3Qm/Yu2pC7iOmvHffDNHaFa0j1ttjVs/U9Bl98+/NbyVmfitI
 D8jA==
X-Gm-Message-State: AB4q+uG4GUVVs08/M9vP+J/mNnrorIPcOlC9BSuUZbNGFPncNAMEfNVN
 d/N00qUS3pXY+JFDO2piI/PnjbN6y49iR1CEb7Cmw5fUpt6yvth+56S0zQy0zUfnQk0=
X-Gm-Gg: AZFdTZf+uMuP8bhd+iOWRHcCgRrHoUK6pNOW+M0/geq5vDfsxDT/wiJWYCt0EZGQnZa
 odjmex6sJMdrwzsJIDmmr1qzUBsDQNVqmlx8UJ72NvwA0T4rd7qo4cK7EPMgvx8uR8AMLZHd/R8
 JvBPzmWkMOP+i9Ix8yKMs+d87gz7B0ttSRB96OGfuzGoR7xDCKXL8VRCMLox5B5Jh9l1CfsCJMC
 iDx812vSII2XrUci2GUIhctC4TDeksHERSJgKSa13dn23XcJfSY7CAodup4uLKWmkWNXj+Ag7q9
 UqefIPdvRxv5EKvMWB/58071kq2ImgmJqMw4rD+WZuLUe38Nu0+IuXpkzMCPmtQn8mAu6RT6VVH
 VdDJD67M9/UuSW7wTmMxHkrkhMDQb/HRBgRHrAPD+1R+SJIdEbfNxO7iqy7fhWL6nSm1gado2Rd
 Zbjk25fr6cGO14iyjqmyjarDyULSmknSLeeL/ukobEtROT1o4/OhZDw5lfwlwyXL27mlVLtrJVs
 X6oK00t+6o2TF/e62tYjUcvY39afClqX6kAkjalzqI0SIO89jgPFIxYxOUb8dNIqyqfVFLafl+d
 VMYIUJO3HI8MG5jFMSMZa1bjl7LvYspr1qeycBUxCneRgtemr6VXIPw0ezbFNtSHvFKvDNj1RbJ
 1Ur1dPYZk0VydqCY=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id
 5a478bee46e88-38b2791031emr54058126eec.17.1798841620359; 
 Fri, 01 Jan 2027 14:13:40 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm106306888eec.16.2027.01.01.14.13.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 14:13:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
X-Google-Original-From: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <42c2e45e-91de-4847-9c1e-3ac91226ec28@linaro.org>
Date: Sat, 2 Jan 2027 09:13:35 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/i386: Preserve flags when SETcc, PUSHF or CFCMOVcc
 faults
To: Paolo Bonzini <pbonzini@redhat.com>,
 Quintin Kong <quintin.kong@foxmail.com>
Cc: qemu-devel@nongnu.org
References: <tencent_5D82738FE0F97939CD496FF9AA85665C0706@qq.com>
 <20270101150248.2262717-1-pbonzini@redhat.com>
Content-Language: en-US
In-Reply-To: <20270101150248.2262717-1-pbonzini@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 17:17:02 -0500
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 02:02, Paolo Bonzini wrote:
> On Sat, 26 Dec 2026 00:57:12 -0500, Quintin Kong wrote:
>> SETcc, PUSHF and CFCMOVcc can compute the flags before accessing
>> memory. If the memory access then causes a page fault, QEMU restores
>> the old CC_OP, although CC_SRC has already been updated.
>>
>> This leaves the flags in an inconsistent state, so the instruction can
>> produce a wrong result when it is restarted.
>>
>> This issue arises in both system mode and user mode. In user mode, a
>> SIGSEGV handler repairs the page and continues. In system mode, the
>> guest kernel handles the fault, so the first write to a new page with
>> SETcc can trigger the issue. The program just continues with a wrong
>> result.
>>
>> We can record the updated CC_OP before the memory access, so that QEMU
>> restores the correct flag state on a fault.
>>
>> AI-used-for: code, tests
>> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
> 
> This works, but I am undecided before changing just these instructions
> or changing the actual functions responsible for updating the cc_op,
> namely gen_compute_eflags() and assume_cc_op().
> 
> I need to take a closer look; the patch would be something like this:
> 
> diff --git a/target/i386/tcg/translate.c b/target/i386/tcg/translate.c
> index 8b17d012610..69a5182642e 100644
> --- a/target/i386/tcg/translate.c
> +++ b/target/i386/tcg/translate.c
> @@ -377,6 +377,7 @@ static void set_cc_op(DisasContext *s, CCOp op)
>   static void assume_cc_op(DisasContext *s, CCOp op)
>   {
>       set_cc_op_1(s, op, false);
> +    tcg_set_insn_start_param(s->base.insn_start, 1, op);
>   }
>   
>   static void gen_update_cc_op(DisasContext *s)
> @@ -866,11 +867,15 @@ static void gen_mov_eflags(DisasContext *s, TCGv reg)
>       gen_helper_cc_compute_all(reg, dst, src1, src2, cc_op);
>   }
>   
> -/* compute all eflags to cc_src */
> +/*
> + * Compute all eflags to cc_src.  The instruction must not
> + * fault prior to calling this function.
> + */
>   static void gen_compute_eflags(DisasContext *s)
>   {
>       gen_mov_eflags(s, cpu_cc_src);
>       set_cc_op(s, CC_OP_EFLAGS);
> +    tcg_set_insn_start_param(s->base.insn_start, 1, CC_OP_EFLAGS);
>   }
This is fraught with peril.

Your best bet is to ensure zero changes happen to cc_op_* until after 
all conditional exceptions are recognized.  Then you don't need to 
fiddle about with the value of cc_op that was stored in i386_tr_insn_start.

Indeed, we already have one incorrect usage of tcg_set_insn_start_param: 
in do_gen_rep, we set start_param to CC_OP_DYNAMIC.  If this were ever 
to trigger, we should abort.  CC_OP_DYNAMIC is for use only within the 
translator, whereas start_param is installing it into env->cc_op upon 
exception unwind.

The functions you're suggesting to edit are used very frequently, often 
at the end of the instruction.  I cannot imagine that you could then say 
that the value is appropriate for restarting the instruction.  I think 
this would require quite a lot of auditing.


r~

