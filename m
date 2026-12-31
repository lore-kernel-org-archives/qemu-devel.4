Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8232606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H1XLcJlt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=favFR9iA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNAa-0008BZ-Vb; Thu, 31 Dec 2026 15:54:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNAZ-0008BL-Dc
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 15:54:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNAX-0001Uu-Tb
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 15:54:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798750480;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=i4CGomHYciSkskfDHcKJ86tEVZhxR6B9Fud36D/GMIM=;
 b=H1XLcJltZBiNo4vhiJrlDyjEKOZdllEZIQO6GXTtgX8k+ZLuUraoIy/batxPGo1IOWilyD
 J8ZwZeNrpYGOKMqXY0FcyIVkzRbf8taYITzZryvwUUPfpaF0Qblf7WSDnGWPiFV0NK2487
 3jPcXmSI6NnoBHd5uP3TT+dtMoRrDzg=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-NFKK1YXiMi-XmKl3n87Fhw-1; Thu, 31 Dec 2026 20:54:38 +0000
X-MC-Unique: NFKK1YXiMi-XmKl3n87Fhw-1
X-Mimecast-MFC-AGG-ID: NFKK1YXiMi-XmKl3n87Fhw_1798750478
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94d50bd21f9so1560463985a.1
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 12:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798750478; x=1799355278; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i4CGomHYciSkskfDHcKJ86tEVZhxR6B9Fud36D/GMIM=;
 b=favFR9iARan/VT7Z8mQ64lOJuUGtBVFfpzqkdybY9iYefGVOFUJBGQEQhfCC4+YWdU
 Lz70YYAbRiKqsEBXlJ1bAcbz+qVC7bIQLXHGLayo7z/ywU5A4vJ5vvH7BOIOzaquAovO
 NNOk/YVMvSPxy+KbVGfLfz3LyNwnDklIwFctK79f2o7lkRdnBnY/8uCzq7OVdWouxOd1
 CppbEM3ewbso19eUzA5BLqA9pydYY/M9eOzBdAv9P+W5gJlJeDqo6zzukoQxjZ08mGGE
 4wfzpI4OV+05N+/Wz0PbIzhdBKtbfYEoNnlhGSA9Y3MUfd1X9sfr5HXBZhxp76A+o9dx
 swaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798750478; x=1799355278;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i4CGomHYciSkskfDHcKJ86tEVZhxR6B9Fud36D/GMIM=;
 b=R6KY7EIoHWqwUBDBgzMZUD9THJgjvrH0fCcVnhmK5MWmnEmulk2zmdFc8jbGB/J8m2
 FxHmi1SrKJWydcSZFhfv3+4Jw7QoY8hrLKSfgPglaZ/hjSME7R3LEHBOt8vvtOI8no9e
 R2hvtVhYx194O9WIx7cXXRcdLJQ2kv8PYZedIIpAMyq+IIKuavSG2iCvUqyi51Hmzh4z
 zsEacpYPf/HXtmQvL64V5pY9g6NwzZPVX940lhYeFMFSXF00y/1chO+7BfVOGo4v/E6s
 Gl7M/Ha4ErUNYq7DayN9aK3fbx6dZc7q+CdQQjVTYL2UNc39nqMQdRXEbozKrXCIrUCE
 Qayw==
X-Forwarded-Encrypted: i=1;
 AL+hErHqsnKFDqmhzlXNgvDotbxvzp/mFrU+Oenb9/7+f8wTouKpfS8uww/TUIVQ8Fft9HDt+33axo/DRMxw@nongnu.org
X-Gm-Message-State: AB4q+uHvPDQ+gHbxZlwrPy50zthVlioic+dV6uphvJXwT55fTR1Ten5P
 4fOksndwmW/JjnENyC+GlEU7YRIAcD/5/Nsg4AgXaBLSlxjo5Q+Xr3O5YQVmIdy5QTKe8JaMkdm
 DSm0hfuDbYMCw/qa+PXSottIjFbHmrqHYmBezunDWcOp4YbUR3BDBK4KO
X-Gm-Gg: AZFdTZdBLdcTi8iKRUvLVtOCOl9MKVs4WpsJdbtRWFGLTLOCzeeywSsxgut7/WBCFXN
 sZVo6phIP4q8oUj0U9ZkzQUwzzqa2dV7QiLMXZ36W/RM+/c5zUkZUY8uHC3JwkESrhvHX7amkfe
 3yg3YvRFHeAmnVm8QVndS9iJTgoyP9GqqNgIMQ2OgrQbIKSgRN+VDR99XZCz+J5gLPcRBnPHYhr
 tesaFQzlKwPC+ej8wX8COiw75zj5b11Fm+T8KI9+Z5TSQKaKVbTxsPcGRfzc9JR7xKBsQMQgCBQ
 WDsHyJcmD84i9cFHk08gQKg/A6EuzV4AnjEulrx7MOgkCvdXXgTqLGGXz0v8PbJEsDIhFE3FJ/T
 4NKIKPDggyeo+GOyTaKMMwqQ5yw1v8Wwe1D+dD8ZPuA/nxwCmk6JUR80=
X-Received: by 2002:a05:620a:31a1:b0:939:6de9:4cff with SMTP id
 af79cd13be357-9562c7c84e6mr5714264285a.45.1798750477803; 
 Thu, 31 Dec 2026 12:54:37 -0800 (PST)
X-Received: by 2002:a05:620a:31a1:b0:939:6de9:4cff with SMTP id
 af79cd13be357-9562c7c84e6mr5714261085a.45.1798750477263; 
 Thu, 31 Dec 2026 12:54:37 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249900e86esm274404736d6.12.2026.12.31.12.54.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:54:36 -0800 (PST)
Date: Thu, 31 Dec 2026 15:54:35 -0500
From: Peter Xu <peterx@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org,
 Juraj Marcin <jmarcin@redhat.com>, Gavin Shan <gshan@redhat.com>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH for-12.0 v2 8/9] arm/machine: Move all VMSTATE_VALIDATE()
 usages into post_load
Message-ID: <azbBC1hvrKvrJ8Nk@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126231631.3392756-1-peterx@redhat.com>
 <20261126231631.3392756-9-peterx@redhat.com>
 <87pkvqqtlm.fsf@suse.de>
 <CAFEAcA_By1BDLuZKaSVyKKwefe2KBaTf_4+tHMu_AORxOpWp7A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAFEAcA_By1BDLuZKaSVyKKwefe2KBaTf_4+tHMu_AORxOpWp7A@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:50:49PM +0000, Peter Maydell wrote:
> > > +    /*
> > > +     * Check MPU_RNR in-bounds. If no MPU, we still migrate these fields
> > > +     * but number of regions == 0 and MPU_RNR is RAZ/WI so also 0
> > > +     */
> > > +    valid = env->pmsav7.rnr[M_REG_NS] < cpu->pmsav7_dregion ||
> > > +        (cpu->pmsav7_dregion == 0 && env->pmsav7.rnr[M_REG_NS] == 0);
> > > +    if (!valid) {
> 
> I'm not really a fan of this use of an intermediate bool, especially
> with a generic name like "valid" and that we reuse later. Either
> the condition is simple enough to do inline in the if(), or else
> it's complicated enough to factor out into a function. I would
> just put the condition in the if().

Will do.

-- 
Peter Xu

