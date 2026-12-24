Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B63606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jE4pRH6k;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gf4aOHVn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xglgR-00010J-BK; Thu, 24 Dec 2026 11:28:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xglgN-0000zx-OW
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:28:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xglgL-0006Mt-7a
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:28:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798129724;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=98zxnYjnBbiVW/KJN8yvqaQmgPzK9xbNUFHIi7jBuyw=;
 b=jE4pRH6kjmT2rk3b0FE3fN5FwymK3MYd/BsyuG6MrAVfQ5zqVr18jGixYHe3PGHPRZj/Ow
 wUHaybbvzH1HYVGrgfAtA1HnUnTaMFK2yZB8aBRgXSvwS989GsYxCx/0XSbCrNuY0qmgL3
 ZsG434SMjKtyqpRvkM+bVCb8mZrXpFU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-118-aDXKzbrINgyeLildKT4u4Q-1; Thu, 24 Dec 2026 16:28:42 +0000
X-MC-Unique: aDXKzbrINgyeLildKT4u4Q-1
X-Mimecast-MFC-AGG-ID: aDXKzbrINgyeLildKT4u4Q_1798129721
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a17741243eso17502105e9.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 08:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798129721; x=1798734521; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=98zxnYjnBbiVW/KJN8yvqaQmgPzK9xbNUFHIi7jBuyw=;
 b=Gf4aOHVnsoyOsm63yPuEBMseIQYZunXzgC04+n2/BPgTAdXbYrMatkuvhMaEWl6rgn
 1mJzvKj3p9jMCZwiSlA0iZhM8642C51a6ssJu6/pTAi4O/4F9YyvOi0/CPXMJcdl2NlD
 jxArR3qI6R64hy/6eaEMNXLLliWdE6vHAVrdBrZXwlkgxwl0Ib08LvgzOgWISeVAub/o
 y6ejYgyGzGWH3wkJWZzuNeUiO6kGI/U9D8rPV6Fvv/FNbFizcLFSoAqPXFted0nadfmw
 k6V8WCs36IyYaYL+vkDiZQlT684U2gyPdddAJYFbEuZfqSZVP6PPGqFjw9+mg7+Dyc+0
 o6Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798129721; x=1798734521;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=98zxnYjnBbiVW/KJN8yvqaQmgPzK9xbNUFHIi7jBuyw=;
 b=Uczl/L6GCBNUixasHI1GLAewRA7VF4p1QnLGBMYDS0sHnTYYqjvFDvpIxe10vnJLIh
 /ffjtqOxxEhF85sWJuUSqxHLFIj/gRfQJh80GAyH8bw1MB8z/0fKEirmSXuAGWdLR/nc
 6ufUpHPORI7XhQQyd3B6fLZ1+kiR3O6XkPepk4ePCw7BQaRcDzVvvvXjUxtrn1GnD/WP
 6NZeFOInixISr0w7Bt0lsLvTYbF2pko+KBun/IKoRysOJpBXtW8sGzIfAdiK64B2Lpap
 V3FIoeTXqt2tfhiFndTu/7RRu9FMSLaMrLwFdmYLSLlAQhKtMWM1UXKOR3bcZxFYBjKA
 MOHA==
X-Gm-Message-State: AB4q+uFeC217hbDh16h9aI+QbCezm4NVfjDsYBd+JGCsfEX2JCFGREs8
 DkVbWhysyUT4TRmlQwpuJYKnUKPuE4xn9e+NXZWZEpq3FeHpEkKeMegizSTBT33ioZYoOU0Bb1K
 ooegUgH3++BF9W6PZXKkYFL3BkrzaYVPSYKogf5IVFsyXGZHMN4cqtUzM
X-Gm-Gg: AZFdTZdcAZW47CiElOdWD32vcumD2tO3Z2roBRR0XXW/I7UttfFGF3UPFwX7WPRF0pc
 MiTmm33dmvURSCs3bZ7ze3uZUySKi8NZ+Si9xIallNGzO+XwIoTiCvF22cPu+ILY7mKHqlJucuk
 tiDHHwvegeoQNqu/kL9jnE1ZHalA/flfcSHTTeBavip2IcB7LyNZewd/2sA4PGYR1PcvLIfWzFS
 8m6vjEvO1yBTr5y4KgUN5XcjGAQz3PdRuaJah5/rKiaP306sc0uRybpdUgVjzNBHiM4dtPDe4rp
 hxZM3vjMEV4gdP2WPj+NgJxyon1IErfhI1grGnvfWRcdvlV2NEsx6gUbSymscd6I+88lbYiYYNL
 Qh61O/rxx9GhxWZqW8fzQg1299FUyAePwOOhLTn74CWBrzIr3r56cIw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id
 5b1f17b1804b1-4bdcf8e81ecmr163437685e9.33.1798129720674; 
 Thu, 24 Dec 2026 08:28:40 -0800 (PST)
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id
 5b1f17b1804b1-4bdcf8e81ecmr163437315e9.33.1798129720199; 
 Thu, 24 Dec 2026 08:28:40 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm41499235e9.0.2026.12.24.08.28.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:28:39 -0800 (PST)
Date: Thu, 24 Dec 2026 11:28:37 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@mailo.com>
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
Message-ID: <20261224112747-mutt-send-email-mst@kernel.org>
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
 <20261223064519-mutt-send-email-mst@kernel.org>
 <CAAjaMXa_Y=uiH3UDamskb_Y2jwZOVPAMwGdXn1mXxP4+GNAJUg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAjaMXa_Y=uiH3UDamskb_Y2jwZOVPAMwGdXn1mXxP4+GNAJUg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 02:04:53PM +0200, Manos Pitsidianakis wrote:
> On Wed, Dec 23, 2026 at 1:56 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Wed, Dec 02, 2026 at 11:49:25AM +0200, Manos Pitsidianakis wrote:
> > > Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")
> >
> >
> > could you pls add context why are we bothering to fix it.
> > The work item "malicious guest" does not make sense.
> > Something like "With a buggy driver supplying 0, qemu
> > currently crashes. Not nice for people debugging drivers. Let's
> > log an error instead". - Is this what is meant?
> 
> The work item is LLM generated, so it obviously does not make sense
> 
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
> > > Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> > > ---
> > >  hw/audio/virtio-snd.c | 5 +++--
> > >  1 file changed, 3 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> > > index 750f9b961e..c39d0299b1 100644
> > > --- a/hw/audio/virtio-snd.c
> > > +++ b/hw/audio/virtio-snd.c
> > > @@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
> > >          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> > >      }
> > >
> > > -    if (le32_to_cpu(params->buffer_bytes)
> > > -        % le32_to_cpu(params->period_bytes) != 0) {
> > > +    if (params->period_bytes == 0
> > > +        || le32_to_cpu(params->buffer_bytes)
> > > +            % le32_to_cpu(params->period_bytes) != 0) {
> >
> > Please:
> >
> >     if (params->period_bytes == 0 ||
> >         (le32_to_cpu(params->buffer_bytes)  %
> >          le32_to_cpu(params->period_bytes)) != 0)
> >
> 
> I think it's fine as it is.
> 
> >
> >
> >
> >
> > >          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
> > >                       "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
> > >                       "Got buffer_bytes = %"PRIu32", period_bytes = %"PRIu32,
> >
> >
> > given this is guest triggerable, we return an error to the guest,
> > and since you are bothering
> > with cleanups - it really should be LOG_GUEST_ERROR, should it not?
> >
> 
> Maybe, but this is out of scope for this patch

What defines its scope? We can just not bother and nothing bad
will happen. If you are going for a cleanup, then clean up.

> I will send a PR as soon as I can
> 
> Thanks,
> 
> -- 
> Manos Pitsidianakis
> Emulation and Virtualization Engineer at Linaro Ltd

