Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F68606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fx7KPJEh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ods0Kmpy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWXt-0006Mm-Bu; Tue, 29 Dec 2026 07:43:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWXr-0006MY-DT
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:43:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWXp-0007MP-LE
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:43:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798548192;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9ioYIbyl7br3zxL9idWGXAQ2qxMNG2A9YQLh6i/fuJ0=;
 b=Fx7KPJEhD5oeBBIVCWq7y1/6M7yaPRG6aJJoT2ZJqHoPAtV+krPDiN/WQGndyllqUPsvDx
 rAWUqlwn+qn1mWgw2fqZRQAx/SClr85QR4pCQ7wlHw1XA8PAbHCZSnVfOgwC1KQIFvS6aP
 O/OTmCMKnkVWKTK0QqwIjpYCivRFMrE=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-257-GW5Obd-dMjmdH8uWteZaLw-1; Tue, 29 Dec 2026 12:43:10 +0000
X-MC-Unique: GW5Obd-dMjmdH8uWteZaLw-1
X-Mimecast-MFC-AGG-ID: GW5Obd-dMjmdH8uWteZaLw_1798548190
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f82255c3ecso22009465ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:43:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548190; cv=none;
 d=google.com; s=arc-20260327;
 b=ggPmGIrIXaA1Ed5MAAKlPZnd4/8HIRxNGrNJdwx4Zfk+2qo83HGsyNcUje6oveyXs0
 QRACI++z9klcLkUoe416UPDpvTqYGPinoB1ZCL9F8xpAEHUT8XvdajHOvMFEnsgutzw7
 5ANRzrrljRPyL0nLKVi3VxSyzTUSxtBGByk8jvqhietZEGjEmOgkv9jGZaMGKVbBalsu
 3no5yjgdrmRLZGi0UHFN+yqj+aLojeNsqPUs/2vOyz+jeRqd60zEKZQMfeRf2e+RKBvu
 adqidxC6nlrH7UsyD5BwTwOBP72k0sBpfcDs1zjqnHxgM0yoiaZ6CYhvaM8TS3vqlAeH
 kuJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9ioYIbyl7br3zxL9idWGXAQ2qxMNG2A9YQLh6i/fuJ0=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=g8HUtWP0xDgMRu3HI5psKVXhKpcwNu4/Ikdyipc80NemuQlE3ITdgKEaAD9E5k2zTY
 b9yXzUyIUK163vG073iR36z02x+YSFNYg332hVfAeNBaleFX3lzB+CDfw1rg3/FPJGLe
 0W12mlAe+aY3nQ4PqZysNsv6u9Q3kvgaV2FtJ+FFMCf7mInBsJd2UBzON4Dz69Ssq5oJ
 8kSTm3TrThBWUkw3h8f0Oo8WHDFAMSVfRFCoVCkrxAA/aRvlbrkFkR3vq0mQepCd9SrD
 np6NKyA5uH56mFKFEczfz7l5icrD9VeXPCHceAJ0MgM6li9eHd9+pQmKoRTi7v6JdHEc
 PN/w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798548190; x=1799152990; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9ioYIbyl7br3zxL9idWGXAQ2qxMNG2A9YQLh6i/fuJ0=;
 b=ods0KmpyUz6SJbcYRGsdSC0e2NolZBIF+gdhNR038iYxzjztD8HWRcEX2MsL19hmlQ
 9sDtj9BnVTm8gnhKsZmX0murzIDSKjGQ5ReJCvKunsXBPU+nNPKQmv6Np8xklHb+2aIq
 27H8Jp1G55Zvz92gImATNS4yaw5Qr4PsbJ14pWwd8O2M0rnguA7pXBo5+Kt/D24SQZ/r
 Iy08GMiuJP+VDh3eJU/hAWjQXHSL9jCJBcPeDwVvwKWNg2iXUpir015kiWQyl+7+ZsQt
 f4RTfpcNTZLyKzLYs1vtR7AezgXNE0Lp1c+QlywIJkCswlU+LwRgx7+X2CKTN+w1kWlp
 KLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548190; x=1799152990;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9ioYIbyl7br3zxL9idWGXAQ2qxMNG2A9YQLh6i/fuJ0=;
 b=VcmZ126dkQrdmxOI3co9pXgRmEiNj9QpY2VSGkPBTv89PfFCs6nWtXQ/qMbNspz5cH
 mgv8Z13C92jEJ2/f8IYz4WO/VXZ44PrRre9DMomQ/zclKYIPtyD4iL8n33WXMuW4cxnH
 zqFxv/d1f+y+tJnoLwkytTi7xo3d8sj9DafQurXPsQz3aJUDRC9ZmvH/SiggdW+7ETFP
 a823wZyFnVznCjBAhCTvUjg6uWjBbSsE6qlKUKOSbjw2LJ0AmeBqpwmnaZT0bDNFz0VV
 xCtffXv1RfIpb6ibucQV/TzudypuqmrVlbUqJCAkhW2l7onQe9MGzqgmCpM1uynqtEEe
 SQFA==
X-Gm-Message-State: AB4q+uHktxAbQcx/ymYnQFeOytQyQjBGl+bzU6mGOPE0EyJbwBwou9zJ
 X0LO1Bu1CzIF0/aWYRYMy1KtJDiDaUXxIbvF4LmAQgzJiLo7M2BizvTELdnJSDokdv6xKlDGWe2
 aodlDORdObgxB785hLmo2k5rYDPx/pV0OrPEn4Ubic3vxWfJoNDMohX6xQVrHu2klM9Q7QT0Ppi
 W0rNKt+T73OXadQCU7g7IgvbaFGAwg3Wg=
X-Gm-Gg: AZFdTZfCoGPbr0yGlAfeqWv+5QZkTQQTt610quYcHgOsS4lO5mauy1yax7490+h7Qb6
 h71CZXqq9EUkZPCF5nHk55C5Lj9yngJibM4Elnw4ex1LOWjALxdUg2AZg1AyDYpzyVomE3RZgIJ
 JpeUvU0bQZveld0yBt8DYSTH9I6vb+6NXbkmCADrnv6YW+JNnrDYWfEOMRtXaEynKxVtA19239k
 5BxO6W2qTvj2KKHjOi50w/l3TT4Yt6nT+402UK/qNypXCrslxgzi4f5RqEAQIDJFcdBqsK15kX1
 20b6nHpg7jCJ
X-Received: by 2002:a17:902:d585:b0:2f7:6c31:278a with SMTP id
 d9443c01a7336-2f77233b2e2mr179511815ad.28.1798548189773; 
 Tue, 29 Dec 2026 04:43:09 -0800 (PST)
X-Received: by 2002:a17:902:d585:b0:2f7:6c31:278a with SMTP id
 d9443c01a7336-2f77233b2e2mr179511615ad.28.1798548189301; Tue, 29 Dec 2026
 04:43:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-14-a95201970bb0@redhat.com>
 <66f1ab45-eec1-4112-b9ba-dcf5afadb81f@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <66f1ab45-eec1-4112-b9ba-dcf5afadb81f@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:42:55 +0400
X-Gm-Features: Aa3M54rqmaJ8hz4xUTR5JPqCu-C6TK3Z9f5oaiQVPeZDNAnyzXe4fXod0DwVJ4Y
Message-ID: <CAMxuvaznjdkz=CFw8MznoO0CpKYe_k2gw9itogrJtb4UxrOqTw@mail.gmail.com>
Subject: Re: [PATCH v8 14/22] hw/display/vhost-user-gpu: keep the display
 socket while running
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > vhost_user_gpu_set_status() creates a new display socket each time the
> > status is written with DRIVER_OK set and the VM running, including when
> > the device is already started. qemu_chr_fe_init() then overwrites
> > vhost_chr without releasing the previous chardev, which leaks along wit=
h
> > its socket, and the fd handler stays installed on the previous fd while
> > vhost_user_gpu_chr_read() reads from the new chardev.
> >
> > Only create the socket when the device has none.
> > vhost_user_backend_start() already returns early when started.
> >
> > Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> One non-blocking note below:
>
> > ---
> >   hw/display/vhost-user-gpu.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> > index a079e75ae4fa..e4ea959726f4 100644
> > --- a/hw/display/vhost-user-gpu.c
> > +++ b/hw/display/vhost-user-gpu.c
> > @@ -566,7 +566,7 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8=
_t val)
> >       Error *err =3D NULL;
> >
> >       if (val & VIRTIO_CONFIG_S_DRIVER_OK && vdev->vm_running) {
> > -        if (!vhost_user_gpu_do_set_socket(g, &err)) {
> > +        if (g->vhost_gpu_fd =3D=3D -1 && !vhost_user_gpu_do_set_socket=
(g, &err)) {
>
> On EOF, tcp_chr_sync_read() closes g->vhost_chr, but vhost_gpu_fd is
> left unchanged. A subsequent DRIVER_OK write therefore skips socket
> creation.
>
> More broadly, it might make more sense to use
> qio_channel_socket_new_fd() with coroutines to avoid tracking the socket
> across two separate variables (vhost_chr and vhost_gpu_fd), though that
> is a separate topic.

v9 adds "hw/display/vhost-user-gpu: handle display socket EOF", which
clears vhost_gpu_fd on the chardev close event and releases the closed
chardev before setting up a new socket. I left the larger
QIO-channel/coroutine rework out of this series.

>
> Regards,
> Akihiko Odaki
>
> >               error_report_err(err);
> >               return 0;
> >           }
> >
>

