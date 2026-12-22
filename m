Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68479606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GZH6hX8I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfv77-0007qz-II; Tue, 22 Dec 2026 03:20:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfv75-0007qk-Em
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:20:51 -0500
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfv73-0005ti-RN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:20:51 -0500
Received: by mail-oa1-x29.google.com with SMTP id
 586e51a60fabf-483d290f398so261661fac.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 00:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797927648; cv=none;
 d=google.com; s=arc-20260327;
 b=V6otY0z/nLABogfpSZrDqhTAtpBnPyUVM+meqgxZouYErRnjyntJlID2QiYiiv1Xcv
 OJM+bPeCQYluykcnqzULPPLyQ/x1a5nxR3VF4G8AjTp9I6SGrcP9zWlviyf8U/DxY/kc
 s6gyyD4Ok1ganLSM4dbJA1HukbjHqE5YeDSsRkMzluBUMVZXxf/J0qzBcKx097sRXZrl
 rIf1ij7m4PR/vSyjSSP9K1aZKXtWy30xke3EIkf4Pqdg71v7N83V5RTll9DAFTrtJXZP
 Jj6qvmnh4hdGVomi61JzSdOq9W49+9tYGNCUrTVZnXkJ/iFtrHk0+BNEzOWyTpYja9Z7
 XPyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ht+5jJ85KxRV8ujDjtLa5vGrZXA3ZJiuLpsqaXttu8c=;
 fh=lbuCKjemnRFly3K0DJi0xpG3JZSLMo5nA9JHoonM7aM=;
 b=ChY+GB27UWaDcOlZpZsQJ1sPaMiYKO5y3vy1Ngat+qZQJQmwsH40ghDpDCOovVN8Bu
 glNtjOp+KA02Pt7GatjcfVEPaGnO1V6USB5rqjP59qB8NlwUVsMumOC3EdoaogdFQKEO
 do6UcA5oTh+LDCKuLyZkl+ZukNbwCowZol0JUUohPDDsDNRgDbICtLd2o20xjLClFoC9
 pSlbBCkgGPPe+UNc5l1E0/ZiI0FbbTYFj+DbxvZ/wLBrO6ZNPVIky7ED+hRqWWqjl9N7
 vFj6dBHSNG2QMORSMQOLPhv1sl2wFP79E2WnjEqMLskiQ4g4HO+sHhxdao6hYcFSDZoo
 RiLA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797927648; x=1798532448; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ht+5jJ85KxRV8ujDjtLa5vGrZXA3ZJiuLpsqaXttu8c=;
 b=GZH6hX8I0dEQcN7U4qU5669DFfMNtqHVHSOvQIQUlguJfmuOzRxQs2783oX39eNkiC
 HELp032VC/8HbS5uO+ZSIgNHQ6ZYwvlJWhTtMOAVAuhgQYMTuK6U6Kx+nPtmFVUHO4lH
 dUHZrrFqzMNhduTH/iV/yT1SiVuwo3jxbXgSiteRrZie9U5sqBf8RzLTs5/A0DpPCtHp
 de9YCKmekau+0NWAhBxrSjxbwyQi6BAATM4A2Tm5/M1BD09nkx/ZaL4L7DkWZschOrTG
 0O/iCpQr52aBgAWyp8dOn2Fuv9sJm23ePftHe93zY4Jo5xEW0OtVPIQGKBLFs1UyLWP/
 tigA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797927648; x=1798532448;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ht+5jJ85KxRV8ujDjtLa5vGrZXA3ZJiuLpsqaXttu8c=;
 b=qG+BpEnxBg0vh3uIOx07d/c+tOiP8xAQMdQ0MbUQgxbyBqo2YctKXDqxCIIi7ddRcd
 QmV6hu3M9Gu6LhODyK7pU4IPp73S4UzVaJRJWr2ys2TDxWFdJ/rHnCgeb5maO88lLtVp
 rk5XmovfRxjQ2wKiFxPStjoh0FmhTgKq8aNO0DSzfaKVBezY8QCPsxJULOjhLRGjUbgz
 kXoEiIozgDUI14TJBExrY3eCN0/ClwpqepzVE4c2AlfJb7bCvTESV2xwvv7CgTElObA0
 RiTd0Ciecvj2SZ0avpsQ0Z5u0TLEeb1eaLpbYaJa/UP0KjSd4YbmW9ekzlbTfX43JmuG
 jNpQ==
X-Gm-Message-State: AB4q+uHITtS+Y37HT1AtGIwAwXbWU4n+MTyoFGhuraJhD8t/peBoNF7p
 x1hrhEVx6uW2e0Yj9nt5cmv5oMqdS2AsRlyCuzLNPxpacMpSn5lCvf314jrgkCyxEqhhiiXylYX
 8swsyG/NTZSYSaLw8s5BY9dN4GPnMGmMYZfdQiAdbDg==
X-Gm-Gg: AZFdTZdkrysu2pOwYV9a0ZCgGQ9mrmSatziEwOCGjXWHfn8DkPcYGW4IJZPisZ3LkGB
 ybMt1dhKO9jA4sO82rTFYtLQ8tjTlbDtPnFd6M8LG7NNLPYGSqwRFIEfvdaS+q5L9pnMkrmKEVs
 Nxzv8YR/eViB9Hw3rgf67H5mWmaCf0Eq0ZPBZRrHUwQXNv0zJErxHhd/Np4SZT5ew2mn2cwBbw/
 QefncIuFk+K8HIxbDXk6RsINcJLbroPmf/AhhZ96I2f4b6Zru6eO0i3Ux5dEtH3GA1dYX0dfwpS
 AXAnBXIQxlInpueonX+pviMzwqnEG55rxRF7s5T4UXsxl6e/F/HGWixjM5kYU4l3zUTsj0QBuwo
 tvLOnlfe/q+lbUNFeyfkYU8ZusWnN/uqeQf06w0Pw9yVrUdy6TzB6MJcmZXCykc31KBwgGHX7JJ
 ogqsL4UMr6ZOY4f+19hZDjQlZ9HiGHprc3hsZigDcybDeLP/bATZ+q/+SZV/8e+XTEEdvABKstI
 zT6eH2t6yzS1YtO4vCkvHe08sUoU0p0gGdewiRQCgY=
X-Received: by 2002:a05:6871:8798:b0:491:86d7:4ccf with SMTP id
 586e51a60fabf-51a76d1feb9mr940741fac.15.1797927648191; Tue, 22 Dec 2026
 00:20:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222074500.84259-1-mohamed.mediouni@linaro.org>
 <9e18ab32-a785-477d-9a2f-77d87c8f9989@linaro.org>
In-Reply-To: <9e18ab32-a785-477d-9a2f-77d87c8f9989@linaro.org>
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Date: Tue, 22 Dec 2026 09:20:37 +0100
X-Gm-Features: Aa3M54rRhSpfaADQJF8nje3W2mIjU9ZSq3zcHxS8bnwW4FNWlYr-xFXq1h-NRU8
Message-ID: <CANB4M1gb0fTmFZJUumUOOebAUn5NAWDecOjfuPZmNC=+BFx-Fw@mail.gmail.com>
Subject: Re: [PATCH v2] target/i386: emulate: fix translate_res_to_error_code
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Phil Dennis-Jordan <phil@philjordan.eu>, 
 Roman Bolshakov <rbolshakov@ddn.com>, Wei Liu <wei.liu@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:4860:4864:20::29;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-oa1-x29.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 09:08, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/22/26 18:45, Mohamed Mediouni wrote:
> > MMUTranslateResult is an enum of consecutive values, not a set
> > of bitmasks.
> > ---
> >   target/i386/emulate/x86_mmu.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/target/i386/emulate/x86_mmu.c b/target/i386/emulate/x86_mmu.c
> > index 8d4371467f..26de056aee 100644
> > --- a/target/i386/emulate/x86_mmu.c
> > +++ b/target/i386/emulate/x86_mmu.c
> > @@ -244,13 +244,13 @@ static int translate_res_to_error_code(MMUTranslateResult res, bool is_write, bo
> >       if (is_user) {
> >           error_code |= PG_ERROR_U_MASK;
> >       }
> > -    if (!(res & MMU_TRANSLATE_PAGE_NOT_MAPPED)) {
> > +    if (res != MMU_TRANSLATE_PAGE_NOT_MAPPED) {
> >           error_code |= PG_ERROR_P_MASK;
> >       }
> >       if (is_write) {
> >           error_code |= PG_ERROR_W_MASK;
> >       }
> > -    if (res & MMU_TRANSLATE_INVALID_PT_FLAGS) {
> > +    if (res == MMU_TRANSLATE_INVALID_PT_FLAGS) {
> >           error_code |= PG_ERROR_RSVD_MASK;
> >       }
> >       return error_code;
>
> switch statement on the enum?
> Is this really handling MMU_TRANSLATE_GPA_* correctly?

Hi,

MMU_TRANSLATE_GPA_* is only present (and returned) by
x86_[read/write]_mem_ex. translate_res_to_error_code will never
get it as input

That's because those are post-page table lookup errors, whereas the other
ones are part of the translation flow, translate_res_to_error_code being used as
part of the translation error flow to signal a lookup error.
>
>
> r~

