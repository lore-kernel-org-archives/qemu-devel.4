Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FC4606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BIepMwXS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg4ma-0001kL-He; Tue, 22 Dec 2026 13:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xg4mV-0001jn-9S
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 13:40:16 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xg4mT-0001n1-5V
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 13:40:14 -0500
Received: from example.com (ip-185-104-138-148.ptr.icomera.net
 [185.104.138.148])
 by linux.microsoft.com (Postfix) with ESMTPSA id B6DF020B7167;
 Tue, 22 Dec 2026 10:40:05 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B6DF020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797964809;
 bh=Cfoq2yOBWBl2ExIO6mEkSc1Ow0hgNoTue2BVZ7eNeMU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=BIepMwXSPvm1gNBLt2oHo0zi5BMoZKIZ/6qobfZ7lLfqiqoYREz+7I62xMYz2squG
 ky6kNUrj3cg0q5IyVpmO6wmmqiTL/q5ucyRCtYMxG3/yGT7E6oYlegkTf3S8UxvOfK
 iwpmM2eoWe7QF+N3R+BPwzi76dz7PwwccjEzwc5Y=
Date: Tue, 22 Dec 2026 19:39:53 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 qemu-devel@nongnu.org, Phil Dennis-Jordan <phil@philjordan.eu>, 
 Roman Bolshakov <rbolshakov@ddn.com>, Wei Liu <wei.liu@kernel.org>
Subject: Re: [PATCH v2] target/i386: emulate: fix translate_res_to_error_code
Message-ID: <ayrDLvVKXum0HteA@example.com>
References: <20261222074500.84259-1-mohamed.mediouni@linaro.org>
 <9e18ab32-a785-477d-9a2f-77d87c8f9989@linaro.org>
 <CANB4M1gb0fTmFZJUumUOOebAUn5NAWDecOjfuPZmNC=+BFx-Fw@mail.gmail.com>
 <ayqy-zBMYCbKHO0H@example.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayqy-zBMYCbKHO0H@example.com>
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On 22 Dec, Magnus Kulke wrote:
> On 22 Dec, Mohamed Mediouni wrote:
> > On Tue, 22 Dec 2026 at 09:08, Richard Henderson
> > <richard.henderson@linaro.org> wrote:
> > >
> > > On 12/22/26 18:45, Mohamed Mediouni wrote:
> > > > MMUTranslateResult is an enum of consecutive values, not a set
> > > > of bitmasks.
> > > > ---
> > > >   target/i386/emulate/x86_mmu.c | 4 ++--
> > > >   1 file changed, 2 insertions(+), 2 deletions(-)
> > > >
> > > > diff --git a/target/i386/emulate/x86_mmu.c b/target/i386/emulate/x86_mmu.c
> > > > index 8d4371467f..26de056aee 100644
> > > > --- a/target/i386/emulate/x86_mmu.c
> > > > +++ b/target/i386/emulate/x86_mmu.c
> > > > @@ -244,13 +244,13 @@ static int translate_res_to_error_code(MMUTranslateResult res, bool is_write, bo
> > > >       if (is_user) {
> > > >           error_code |= PG_ERROR_U_MASK;
> > > >       }
> > > > -    if (!(res & MMU_TRANSLATE_PAGE_NOT_MAPPED)) {
> > > > +    if (res != MMU_TRANSLATE_PAGE_NOT_MAPPED) {
> > > >           error_code |= PG_ERROR_P_MASK;
> > > >       }
> > > >       if (is_write) {
> > > >           error_code |= PG_ERROR_W_MASK;
> > > >       }
> > > > -    if (res & MMU_TRANSLATE_INVALID_PT_FLAGS) {
> > > > +    if (res == MMU_TRANSLATE_INVALID_PT_FLAGS) {
> > > >           error_code |= PG_ERROR_RSVD_MASK;
> > > >       }
> > > >       return error_code;
> > >
> > > switch statement on the enum?
> > > Is this really handling MMU_TRANSLATE_GPA_* correctly?
> > 
> > Hi,
> > 
> > MMU_TRANSLATE_GPA_* is only present (and returned) by
> > x86_[read/write]_mem_ex. translate_res_to_error_code will never
> > get it as input
> > 
> > That's because those are post-page table lookup errors, whereas the other
> > ones are part of the translation flow, translate_res_to_error_code being used as
> > part of the translation error flow to signal a lookup error.
> > >
> > >
> > > r~
> > 
> 
> There is also the issue that mmu_gva_to_gpa() will truncate the enum to
> a bool I think, (x86_mmu.c:225) We'll effectively only handle
> MMU_TRANSLATE_PAGE_NOT_MAPPED. This might be worth fixing in this
> context.
> 
> Also the error_code construction logic seems a bit broken, unless I
> misunderstood somehing:
> 
> - MMU_TRANSLATE_PAGE_NOT_MAPPED should not set PG_ERROR_P_MASK
> - We don't handle MMU_TRANSLATE_PRIV_VIOLATION, this one should set
>   PG_ERROR_P_MASK
> - We handle MMU_TRANSLATE_INVALID_PT_FLAGS but we do not set both
>   PG_ERROR_P_MASK/RSVD_MASK (this result is never constructed, but it
>   might be implemented eventually)
> 
> To address this we could indeed convert this to a switch statement:
> 
> (bailing out if we hit an unexpected result)
> 
> int error_code = 0;
> 
> if (is_user) {
>     error_code |= PG_ERROR_U_MASK;
> }
> if (is_write) {
>     error_code |= PG_ERROR_W_MASK;
> }
> 
> switch (res) {
> case MMU_TRANSLATE_PAGE_NOT_MAPPED:
>     break;
> case MMU_TRANSLATE_PRIV_VIOLATION:
>     error_code |= PG_ERROR_P_MASK;
>     break;
> case MMU_TRANSLATE_INVALID_PT_FLAGS:
>     error_code |= PG_ERROR_P_MASK | PG_ERROR_RSVD_MASK;
>     break;
> default:
>     g_assert_not_reached();
> }
> 
> return error_code;
> 

oh, nevermind. I misread the original code: yeah, changing it to an
equality check should also cover all cases, albeit maybe a bit harder to
read. but we still need to change the bool to the enum, I guess?

