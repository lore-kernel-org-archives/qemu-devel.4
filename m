Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A984606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NM9Cdg32;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qIBZz7l5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgKxd-00026g-Tz; Wed, 23 Dec 2026 06:56:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgKxc-00023Q-9X
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:56:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgKxa-0005Ms-BK
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:56:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798027004;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=n25lAK71Tx08/vnOYyuoYqm0I+3w8R+oxky+UikG7Vs=;
 b=NM9Cdg32QOZLLUagHz0EsyCJgjXaedLYmtaOIuXAjfObAQxH/OG/rSv5zjderLGztklfv2
 7jyRRNzR7P7+sJiOP6uRGWvD1U/OyV86Gs0R7phVlyYYTJ9df7QZGKNeMJaY3Ii6wMeBm4
 FuyziTdvpuObeXuCT1KT29ULSchzUIY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-169-xEwoCp5kM1KlaVWGxPok4A-1; Wed, 23 Dec 2026 11:56:42 +0000
X-MC-Unique: xEwoCp5kM1KlaVWGxPok4A-1
X-Mimecast-MFC-AGG-ID: xEwoCp5kM1KlaVWGxPok4A_1798027001
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so13243715e9.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 03:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798027001; x=1798631801; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n25lAK71Tx08/vnOYyuoYqm0I+3w8R+oxky+UikG7Vs=;
 b=qIBZz7l5vkBZhpt9bs+Oeo2HhHE4Le8WdC1eGrJ2sPw0TAxdoGd2MrKyHlYGQ43EOr
 l8hBB2BHmoaJdFjttzCav5V83e29e9273M1jmWE+NdOKckNlaM8DdcP5CltwG2yflbmO
 jjqie1oOFUbJb3aY2TwZzt7aco4441YGS7X2G4BRh+69nLJaGpTjPpV5CVj7H47X3BUG
 pksHHAXmYAGhs4MhXD7BuQvgyuhY97wI+kBKk/Mc+By/dDYbHRRqYpYbE6bn79tYKj/P
 cnRYFLQaV25hkHQskqhBgpjfmNYWqXnpBiLzh7/ng/cw4hqH39IpCQS5Ojtslc/CdWhY
 j+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798027001; x=1798631801;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n25lAK71Tx08/vnOYyuoYqm0I+3w8R+oxky+UikG7Vs=;
 b=zCnfD8i7oyag3T0PoW8b7MI1YOgqgJ/NbWJRk7GP04pMp1vg0STuvAf3TPuzuQWZqA
 IUyWtvvp7Nrq99gTykvdqYxDI+y+2TgHYkQBlu5RzeRPaDOjqNXuStTWlIghRzaat3B2
 WsSdNoANujaWJCBfKv15mJ3t8LCQxO3Tl1gUF8/hgg0BaffkEHiMp7Tzg9PGLiHIPNrC
 q1GRh5YDqdHojlB6bNynUh+66YE+cmbB1LTrQxqbKkOSIkzszjgWPcwHN6SNLVTGwBWQ
 XO+41sJghDpQOgXztc8RzypV92kF815PLC5EsO6gv7ajTti9m7Yjdxa9JTgjuLEYSyC/
 m0jA==
X-Forwarded-Encrypted: i=1;
 AL+hErGFW2/XlTwvkD35aoeK7sRXsmDrDkpyeqleDBBio3wwTA4Sb8zSOb2+q1qYqZ3fZJ8wdbHs/OlP1L2X@nongnu.org
X-Gm-Message-State: AB4q+uEbLwatZZVTjCfR+9bH7QttydLgTG7w1q9JOZdMjbYmNyuMro1x
 T5GR1QKeVFhiPyeFcenxwfooppaMSmjlG1/G8Z2ws+RO1M7nKUXNmtVxkGYdEQSR0RwSp0iJ5h5
 PBdynvcVS7yRisHw8pQ6syscq6YbBRmUqp5GKQ2UY9D8BfnP/e3raV2OU
X-Gm-Gg: AZFdTZctIQlMyNydEqAZKtHTeSZCHhI/HRCN2FxGm7jWPIiT4SY+LkF9S8X6j6HrUsC
 55hiqrat5LUtxHFwYpms3z9abc3wrl/AI2LU3rT8BqMyHC8LQHmFt9IQ9V2KSOOQ7CM5WmFoab1
 lSvyM0Git+bXQ7lQpp1W0jzAOwK8hBxcbYwlM0D1l1TPmleZ9wXaWczV1XLfTWjaBCnYtPZHPma
 o32eVtaRR+qcBc/vdWIW/C0DXxDsCCJ32ftQbUqX+XqZ2q4WUiSqOXenEE5BZpK0c9V1GhLHlsr
 naE7OwTSlfTtSBPGuhYwgbEH44/aLqZmO4G/pK4mmuG+z62fFctkcHz9fHEnZkgrPhsupVsOphY
 x+Ewzi0X9WXyIyBppd8P6LRLP9m8Ei50tsjs03Vuze5Arxz7xW4WTZA==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id
 5b1f17b1804b1-4bdcf85bd9cmr105184385e9.2.1798027001208; 
 Wed, 23 Dec 2026 03:56:41 -0800 (PST)
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id
 5b1f17b1804b1-4bdcf85bd9cmr105183825e9.2.1798027000607; 
 Wed, 23 Dec 2026 03:56:40 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm337975165e9.14.2026.12.23.03.56.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:56:40 -0800 (PST)
Date: Wed, 23 Dec 2026 06:56:37 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@mailo.com>
Cc: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Ayrton Munoz <a.munoz3327@gmail.com>, qemu-devel@nongnu.org,
 kraxel@redhat.com
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
Message-ID: <20261223065609-mutt-send-email-mst@kernel.org>
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
 <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
 <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
 <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:03:48PM +0100, Philippe Mathieu-Daudé wrote:
> On 23/12/26 11:42, Manos Pitsidianakis wrote:
> > On Wed, Dec 23, 2026 at 5:57 AM Ayrton Munoz <a.munoz3327@gmail.com> wrote:
> > > 
> > > On Tue, Dec 22, 2026 at 2:45 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > 
> > > > On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
> > > > > Check if period_bytes is zero before checking if it divides buffer_bytes.
> > > > > This avoids undefined behavior when computing buffer_bytes % period_bytes.
> > > > > Without this a virtio-snd driver in the guest kernel can crash QEMU with
> > > > > SIGFPE on x86 hosts.
> > > > > 
> > > > > Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
> > > > > Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
> > > > > ---
> > > > >   hw/audio/virtio-snd.c | 2 +-
> > > > >   1 file changed, 1 insertion(+), 1 deletion(-)
> > > > > 
> > > > > diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> > > > > index 750f9b961e..69f2f19fe4 100644
> > > > > --- a/hw/audio/virtio-snd.c
> > > > > +++ b/hw/audio/virtio-snd.c
> > > > > @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
> > > > >           return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> > > > >       }
> > > > > 
> > > > > -    if (le32_to_cpu(params->buffer_bytes)
> > > > > +    if (params->period_bytes == 0 || le32_to_cpu(params->buffer_bytes)
> > > > 
> > > > break line after || pls
> > > > 
> > > > >           % le32_to_cpu(params->period_bytes) != 0) {
> > > > >           error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
> > > > >                        "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
> > > 
> > > Actually I just saw this was already fixed, and just hasn't landed in
> > > master. Sorry about that, I'll double-check qemu-devel logs next time.
> > > 
> > > https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465@linaro.org/
> > 
> > Yes indeed.
> > 
> > Michael, could you pick up that patch? I could send a PR myself, but
> > it's not urgent and it's only one patch anyway.
> 
> Since it missed the release, it now needs:
> 
> Cc: qemu-stable@nongnu.org
> 
> I can amend and queue if MST is OK.
> 
> 

Replied on that one. And no, it does not need to be in stable. It's not
a bugfix.

