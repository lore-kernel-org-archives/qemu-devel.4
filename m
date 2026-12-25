Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83051606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qt/0V0xY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh6Hk-0000zs-Lw; Fri, 25 Dec 2026 09:28:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chieokure@proton.me>)
 id 1xh6Hi-0000zT-S3
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 09:28:42 -0500
Received: from mail-24431.protonmail.ch ([109.224.244.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chieokure@proton.me>)
 id 1xh6Hg-0000U0-0D
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 09:28:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798208916; x=1798468116;
 bh=chJG4sCNpbosw/tTRaSi+431WkPH9XO2kxIvbYBYFO8=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Qt/0V0xY9IBsZeRCUCPglclIGqPms0dlLhI4eFDz3IWpT/kpDLdNPywcUlGCPqIMH
 hfZtLBpSAAEkY/rHnLmyvDWIGns5wE/MjzD2xI+NrnfMNM2G1ei7VhDYo1jrGG7GOi
 MvFsAJnf9elmeoXIX846F/lazBDVt6Csbz9/kM84kTEs9ul9LbpMWL6t7Ls115d22G
 HlXzzJ/tWZiwrGi7noCyLMw1BiVhn9ov4FPMPouGRzz1kBLf7IxXeD7h0CZ+gpIjUU
 YoziTAWKAqYmcQIalud5AmUVDtimsT2Q6s3tiQRij9RZH+eOYxQYXx9rogFKB4WCQ8
 hGII9cy7dQF4A==
Date: Fri, 25 Dec 2026 14:28:31 +0000
To: Mohamed Mediouni <mohamed@unpredictable.fr>
From: chieokure <chieokure@proton.me>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-trivial@nongnu.org" <qemu-trivial@nongnu.org>
Subject: Re: [PATCH] hw/display: advertise blob alignment to guest
Message-ID: <sP-uSNDwjBz7slXvMwGHIcaOUR4ESCQn6veb58pQ54Mwag6oIE-y5xZwsew_B4R2OIa5DkSPYxPxJvwCZOEHo9ZWW2cSPa4PHU5LV_wIP3o=@proton.me>
In-Reply-To: <69C7CBDB-AC52-4CDC-AE08-DAA3FE52989B@unpredictable.fr>
References: <ZJ2ywxPE_FQURCLZL3PdY3CIh1a1AnH21KSE9-Gl7FkNQbg59BpKmw6JuS7bQLOMa-FvzdzRSP34z-sp2c2kMO7QrhMcjGM9deG7xaqcTlw=@proton.me>
 <69C7CBDB-AC52-4CDC-AE08-DAA3FE52989B@unpredictable.fr>
Feedback-ID: 196864858:user:proton
X-Pm-Message-ID: 2987a59b34bfaf0d798dbbbbe4b9d7657c929b70
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=109.224.244.31; envelope-from=chieokure@proton.me;
 helo=mail-24431.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Friday, December 25th, 2026 at 11:04 AM, Mohamed Mediouni <mohamed@unp=
redictable.fr> wrote:
>
>
>
> > On 24. Dec 2026, at 21:02, chieokure <chieokure@proton.me> wrote:
> >
> > MAP_FIXED (used by venus) requires host-page-aligned addresses. Venus a=
lready respects this advertised value, so this patch fixes venus on >4k pag=
e size devices.
>
> Hi,
>
> You don=E2=80=99t have a signed-off-by
Apologies,
Signed-off-by: chieokure <chieokure@proton.me>
>
> But trivial patch so:
>
> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>
> >
> > diff --git a/hw/display/virtio-gpu-base.c b/hw/display/virtio-gpu-base.=
c
> > index 270fbaa..abcac33 100644
> > --- a/hw/display/virtio-gpu-base.c
> > +++ b/hw/display/virtio-gpu-base.c
> > @@ -269,6 +269,7 @@ virtio_gpu_base_get_features(VirtIODevice *vdev, ui=
nt64_t features,
> >      }
> >      if (virtio_gpu_blob_enabled(g->conf)) {
> >          features |=3D (1 << VIRTIO_GPU_F_RESOURCE_BLOB);
> > +        features |=3D (1 << VIRTIO_GPU_F_BLOB_ALIGNMENT);
> >      }
> >      if (virtio_gpu_context_init_enabled(g->conf)) {
> >          features |=3D (1 << VIRTIO_GPU_F_CONTEXT_INIT);
> > diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
> > index d248e50..ce260e8 100644
> > --- a/hw/display/virtio-gpu.c
> > +++ b/hw/display/virtio-gpu.c
> > @@ -1785,6 +1785,9 @@ void virtio_gpu_device_realize(DeviceState *qdev,=
 Error **errp)
> >  #endif
> >      }
> >  +    g->parent_obj.virtio_config.blob_alignment =3D
> > +        cpu_to_le32(qemu_real_host_page_size());
> > +
> >      if (!virtio_gpu_base_device_realize(qdev,
> >                                          virtio_gpu_handle_ctrl_cb,
> >                                          virtio_gpu_handle_cursor_cb,
>
> A different patch proposal would be
>
>
> if (qemu_real_host_page_size() > 4096) {
>     features |=3D (1 << VIRTIO_GPU_F_BLOB_ALIGNMENT);
> }
>
>
> if (qemu_real_host_page_size() > 4096) {
>     g->parent_obj.virtio_config.blob_alignment =3D
>         cpu_to_le32(qemu_real_host_page_size());
> }
>
> But this looks okay
>
>

