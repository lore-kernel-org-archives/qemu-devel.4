Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81431606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZIkLUOdJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ceNn4PpB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWTz-0004kW-SQ; Tue, 29 Dec 2026 07:39:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWTy-0004kA-Au
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:39:14 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWTv-0007eq-TJ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:39:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798547950;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DxsC6aSxWvJ6VvnDbfpdud1oYWA1HQBZqqxLZzj3G6Y=;
 b=ZIkLUOdJNB7cr/rYzHsD5D/H4znJyMDo+uuAF7h+LjchJcfYqVMqzXsdS5nv5/XsB+q9r5
 uOByAyPMGuiOZpZAsKDwOoo/MecqfMwdaoViaDmGm5mcKCNFNxin5EB+InSHHrapwIxLgX
 WZPSQSZzzuorIvV50fn8L3KVhiJjHlc=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-jqEfwMscNXW3eyQK0Q3Q6g-1; Tue, 29 Dec 2026 12:39:08 +0000
X-MC-Unique: jqEfwMscNXW3eyQK0Q3Q6g-1
X-Mimecast-MFC-AGG-ID: jqEfwMscNXW3eyQK0Q3Q6g_1798547947
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bcaa0b4972so896105a91.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:39:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798547947; cv=none;
 d=google.com; s=arc-20260327;
 b=UazV0sCZlKSo6FyR+fJVgiowi+5OXOcybqahJFdVulKLM3NR5YeNKlKfkzx9I8i1vr
 fqthWU1wODK/9Km9VLxoHcqMBvthV6LWN02GpGBTJ/bKJrcmDOMNyZ8UKqTxJX4T+z1O
 vMYwjJnPA3au2MNmtpumqY8C/+sdFTECKAOtqtOAmrxUbi7YkrI329QX3hSqQESMyaCo
 KZObboV1u4dXUYZLvMgAFw1beiuvGpLV34zTtyN2+kXb4Qsh7oVmSe3jtTIyZ0ciMgLL
 JpfwLKvMqOXzSjUZtpO8Gs5hKz2WpmZ6kOnMW5JK79qnPWzkUUCrzHiBxHvIY3BMTfvj
 A0GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DxsC6aSxWvJ6VvnDbfpdud1oYWA1HQBZqqxLZzj3G6Y=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=MPTFnwefsr+eeoy45UbS71v+wC/ERyXoUrVdSJBsqfqLo4s7Ml/TVrweSGjXePxur1
 x+Iq4OdbbL0EmVGjw15Zl39A73O/h4F9zXFbc8ie0iUXFy+Ejns5OWJNqzJjZs9Z6RYM
 5F3b/80jJYE2XBMu6dqskAepLVeiOEJ38gXW/uA2C95NEL0+r6BTO+uNYXbpgMzOtwf4
 QPj19cTAeO7z4ZQuvzx+MqCCt97K7H6thptZd1r5N6KHR2fYt+qrQH19qlSsX8m234mA
 dvEX64Xdg3gfBG8WqrQ0VwfUD6IoNCkaJJ6Y1YLN6d6uNndvN9B4tEAtJ0EO6Prdi8hp
 jRPw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798547947; x=1799152747; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DxsC6aSxWvJ6VvnDbfpdud1oYWA1HQBZqqxLZzj3G6Y=;
 b=ceNn4PpBpYcotTXwcNEIJamV7W50WZDBKI00Z95wdJsp42uK3Znp0TbmB3cXpkQRww
 IeozSZa4Jn+iIL1g3aQCFJug62Hy+/TphllUI/cfRzII9PQPkKuBAS3BghxFLIlyQBD7
 wR/lzqTpOnbCS1bmktHUuG6Jy5x461mJZc3iHYvU43Qwk8u7YkZeX1Ej9GxBhsEgksy1
 375qSXmBCffyCsk/TjROMO4oLmvhyCQ7yEvakIyIZe0Sok3p6Fj181DnMU8FU9piBnUd
 Lzd3TtGgb9I8pl9qwR5ky8Ms/0otoBm3Wcu8AWfJoo+gLSlo241sTtfN2LCdyn18xu9E
 Dp9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547947; x=1799152747;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DxsC6aSxWvJ6VvnDbfpdud1oYWA1HQBZqqxLZzj3G6Y=;
 b=y5po2Ce7nQzsG7rMKTaeF9uKbm0m5nIoruXZnLvAl+YMcScjA0R3KXbQP2ng5Wh15Q
 iNSnB1MXVvDki3+k5wxAZZ2mjqtnpUOsElWLwlbHiYEXrC4NoLQ5Z6/+PVh04piXa6hl
 4jvEsitNltmEk4+mFvJllDWhN/2etZstMCNgC/kTFwkuKlnp4TmlbQlB9ui15/T/L1oQ
 hmbUI1oIC5OpZMHm3hIFEYtD5zTAL/gtlM8VPmla9lSDgiuA1T4/IRITiXIfFtRgwXtq
 4ZPLt6GRYauQdc09ZGv1e07om8r8aLwI5SEMvy8lKHalQ/fO3i19Nfm+hbcXXkdvei2I
 y+WQ==
X-Gm-Message-State: AB4q+uGf/pTpH4tjGunztERjvohU8EmjARazEpAULM+oqk4lmd/04I71
 bemwSqKA5tPs7TmRoKSwsY4gMPd4kktbvWN75mCFL4vjmWRkJChkEvnvy8jo2h7WFG+P9smfq2V
 Nwr7+s7UDJuX7INgaCT4mFhXWk8HXCtvyx+u0sxXD0qd6lf+8zGP8wQELttdGRS8//pym31oDSF
 8yh6oJZGel2IfYn0sPA9bApjR+PqHE+vo=
X-Gm-Gg: AZFdTZeXeCuh8DrSJAAsKqAeT0ADQLfOALtiB39w6GoC9ah/qonGKpKl9Hq2k7je4np
 kwhGW6h23OI209RwYnN4kf4gjj0LWPDk+xDND93MwYCh/UQY6HuFS7IHGaztVip/QGSVGsmR2zo
 TVjrnRNX4DYtstoFVHqUJEoiSBHmFl9/2BPu46gTnK89lflksUUocz4MV6jUZtBK+O+P973slUE
 1urVNOW9rH7QZs0CkJoxsMIFMgf+oO/rEgu1JZte0LYwMxwpkSrWm9cUv60t0lBo76mgG+pHdnH
 5MigkmCOFFO7
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id
 98e67ed59e1d1-3bbc4060688mr16353470a91.46.1798547947260; 
 Tue, 29 Dec 2026 04:39:07 -0800 (PST)
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id
 98e67ed59e1d1-3bbc4060688mr16353450a91.46.1798547946666; Tue, 29 Dec 2026
 04:39:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-7-a95201970bb0@redhat.com>
 <330ffcca-8e7b-44ca-bc5f-862217a4f15e@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <330ffcca-8e7b-44ca-bc5f-862217a4f15e@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:38:53 +0400
X-Gm-Features: Aa3M54rWipvE7ZZYZlUfB8QszuuxKrpqXGfOebHaWzqBHyKW8pgS92u_5E9uOY4
Message-ID: <CAMxuvawYFQ49zO0CvZTE0FQthq5SyopCNcL+mBDfgDhqVj_2rQ@mail.gmail.com>
Subject: Re: [PATCH v8 07/22] contrib/vhost-user-gpu: recover the control
 queue after a stop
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
X-Spam-Status: No, score=-22.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > When the device stops, a command waiting for a frontend reply is left
> > popped from the ring and never completed. On the next start, the wait i=
s
> > still registered, so the control queue stays blocked and
> > set_gpu_protocol_features() trips on assert(g->wait_in =3D=3D 0). The b=
ackend
> > also keeps the previous GPU socket and refuses the one the frontend sen=
ds
> > on start, so the guest loses its display.
> >
> > Complete the pending command when the control queue stops. libvhost-use=
r
> > calls queue_set_started() before the reply to GET_VRING_BASE, so the ri=
ng
> > is still owned by the backend and the used ring is updated before the
> > frontend reads it. The completion is explicit since the queue is alread=
y
> > marked as stopped at this point.
> >
> > The frontend may keep its end of the socket across a queue-only restart=
,
> > and the reply can still arrive later. Keep watching the socket and
> > discard the reply to the abandoned command, which would otherwise be
> > taken for the reply to the next command. Remember the expected request
> > and size, and register all waits through vg_wait_start(). Waits without
> > a pending command, such as GET_PROTOCOL_FEATURES, are not tied to the
> > control queue and keep their callback.
>
> The callback incorrectly handles that case: protocol_features_cb() calls
> vg_ctrl_resume() before updating g->use_modifiers. This breaks in the
> following sequence:
>
> 1. Negotiate EDID and DMABUF2.
> 2. Stop and restart with a new socket.
> 3. Queue SET_SCANOUT before negotiation completes.
> 4. Negotiate EDID alone.
>
> The backend then sends DMABUF_SCANOUT2 even though the new frontend does
> not advertise support for it.

ok, in v9 I added a patch "update use_modifiers before resuming"

>
> >
> > Accept the socket sent on start, and resume the control queue.
> >
> > Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> > Reported-by: Dmitry R <rdmitry@taktcycles.com>
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> In any case, I don't see any regression with this patch, so:
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> Regards,
> Akihiko Odaki
>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 108 +++++++++++++++++++++++=
+++------
> >   contrib/vhost-user-gpu/virgl.c          |   2 +-
> >   contrib/vhost-user-gpu/vugpu.h          |   5 +-
> >   3 files changed, 94 insertions(+), 21 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index 7772510ea973..9052215d206d 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -150,6 +150,71 @@ vg_wait_cancel(VuGpu *g, bool complete)
> >       g_clear_pointer(&g->pending_cmd, free);
> >   }
> >
> > +/*
> > + * The control queue stopped while a reply is still expected. Complete
> > + * the pending command, but keep watching the socket to consume the
> > + * reply: on a queue-only restart the frontend keeps the same socket a=
nd
> > + * the stale reply would otherwise be taken for the next command reply=
.
> > + */
> > +static gboolean
> > +discard_reply_cb(gint fd, GIOCondition condition, gpointer user_data)
> > +{
> > +    VuGpu *g =3D user_data;
> > +    g_autofree gpointer payload =3D g_malloc(MAX(g->wait_size, 1));
> > +
> > +    if (!vg_recv_msg(g, g->wait_req, g->wait_size, payload)) {
> > +        vg_ctrl_resume(g);
> > +        return G_SOURCE_REMOVE;
> > +    }
> > +
> > +    vg_wait_cancel(g, false);
> > +    vg_ctrl_resume(g);
> > +
> > +    return G_SOURCE_REMOVE;
> > +}
> > +
> > +/*
> > + * Waits without a pending command (protocol features, dmabuf update)
> > + * don't depend on the control queue and are left to their callback.
> > + */
> > +static void
> > +vg_wait_abandon(VuGpu *g, bool complete)
> > +{
> > +    if (!g->pending_cmd) {
> > +        return;
> > +    }
> > +
> > +    if (complete) {
> > +        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR=
_UNSPEC);
> > +    }
> > +    g_clear_pointer(&g->pending_cmd, free);
> > +
> > +    if (!g->wait_in) {
> > +        return;
> > +    }
> > +
> > +    g_clear_handle_id(&g->wait_in, g_source_remove);
> > +    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > +                               discard_reply_cb, g);
> > +}
> > +
> > +static bool
> > +vg_wait_start(VuGpu *g, uint32_t req, uint32_t size,
> > +              GUnixFDSourceFunc callback)
> > +{
> > +    assert(g->wait_in =3D=3D 0);
> > +
> > +    if (g->sock_fd < 0) {
> > +        return false;
> > +    }
> > +
> > +    g->wait_req =3D req;
> > +    g->wait_size =3D size;
> > +    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > +                               callback, g);
> > +    return true;
> > +}
> > +
> >   /*
> >    * Close the socket on failure. The ring may be unmapped or owned by =
the
> >    * frontend while the control queue is stopped, only complete the pen=
ding
> > @@ -185,17 +250,9 @@ source_wait_cb(gint fd, GIOCondition condition, gp=
ointer user_data)
> >   }
> >
> >   bool
> > -vg_wait_ok(VuGpu *g)
> > +vg_wait_update_ok(VuGpu *g)
> >   {
> > -    assert(g->wait_in =3D=3D 0);
> > -
> > -    if (g->sock_fd < 0) {
> > -        return false;
> > -    }
> > -
> > -    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               source_wait_cb, g);
> > -    return true;
> > +    return vg_wait_start(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, source_wa=
it_cb);
> >   }
> >
> >   static ssize_t
> > @@ -388,8 +445,9 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ct=
rl_command *cmd)
> >           return;
> >       }
> >       vg->pending_cmd =3D cmd;
> > -    vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               get_display_info_cb, vg);
> > +    vg_wait_start(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
> > +                  sizeof(struct virtio_gpu_resp_display_info),
> > +                  get_display_info_cb);
> >       cmd->state =3D VG_CMD_STATE_PENDING;
> >   }
> >
> > @@ -438,8 +496,8 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_comma=
nd *cmd)
> >           return;
> >       }
> >       vg->pending_cmd =3D cmd;
> > -    vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               get_edid_cb, vg);
> > +    vg_wait_start(vg, VHOST_USER_GPU_GET_EDID,
> > +                  sizeof(struct virtio_gpu_resp_edid), get_edid_cb);
> >       cmd->state =3D VG_CMD_STATE_PENDING;
> >   }
> >
> > @@ -911,7 +969,7 @@ vg_resource_flush(VuGpu *g,
> >                       .height =3D height,
> >                   }
> >               };
> > -            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> > +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_update_ok(g)) {
> >                   pixman_region_fini(&region);
> >                   pixman_region_fini(&finalregion);
> >                   cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > @@ -1174,6 +1232,7 @@ vg_panic(VuDev *dev, const char *msg)
> >   static void
> >   vg_queue_set_started(VuDev *dev, int qidx, bool started)
> >   {
> > +    VuGpu *g =3D container_of(dev, VuGpu, dev.parent);
> >       VuVirtq *vq =3D vu_get_queue(dev, qidx);
> >
> >       g_debug("queue started %d:%d\n", qidx, started);
> > @@ -1181,6 +1240,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool =
started)
> >       switch (qidx) {
> >       case 0:
> >           vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL=
);
> > +        if (!started) {
> > +            /*
> > +             * Called before the GET_VRING_BASE reply: the ring is
> > +             * still ours, and the frontend reads the used index once
> > +             * it gets the reply. Complete the pending command now,
> > +             * but keep watching for its reply if the frontend keeps
> > +             * the socket across a queue-only restart.
> > +             */
> > +            vg_wait_abandon(g, true);
> > +        }
> >           break;
> >       case 1:
> >           vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NU=
LL);
> > @@ -1240,9 +1309,8 @@ set_gpu_protocol_features(VuGpu *g)
> >       if (!vg_send_msg(g, &msg, -1)) {
> >           return;
> >       }
> > -    assert(g->wait_in =3D=3D 0);
> > -    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               protocol_features_cb, g);
> > +    vg_wait_start(g, VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
> > +                  sizeof(uint64_t), protocol_features_cb);
> >   }
> >
> >   static int
> > @@ -1253,9 +1321,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, in=
t *do_reply)
> >       switch (msg->request) {
> >       case VHOST_USER_GPU_SET_SOCKET: {
> >           g_return_val_if_fail(msg->fd_num =3D=3D 1, 1);
> > -        g_return_val_if_fail(g->sock_fd =3D=3D -1, 1);
> > +        /* the frontend sends a new socket on each device start */
> > +        vg_sock_fd_close(g);
> >           g->sock_fd =3D msg->fds[0];
> >           set_gpu_protocol_features(g);
> > +        vg_ctrl_resume(g);
> >           return 1;
> >       }
> >       default:
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 919a43cb72f7..a9a07773a30c 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -486,7 +486,7 @@ virgl_cmd_resource_flush(VuGpu *g,
> >               .payload.update.width =3D rf.r.width,
> >               .payload.update.height =3D rf.r.height
> >           };
> > -        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> > +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_update_ok(g)) {
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> >               return;
> >           }
> > diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vu=
gpu.h
> > index bfca1e0484ca..e8aae1d12aff 100644
> > --- a/contrib/vhost-user-gpu/vugpu.h
> > +++ b/contrib/vhost-user-gpu/vugpu.h
> > @@ -137,6 +137,9 @@ typedef struct VuGpu {
> >       int drm_rnode_fd;
> >       GSource *renderer_source;
> >       guint wait_in;
> > +    /* reply expected on wait_in */
> > +    uint32_t wait_req;
> > +    uint32_t wait_size;
> >
> >       bool virgl;
> >       bool virgl_inited;
> > @@ -205,7 +208,7 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iov=
ec *iov, uint32_t count);
> >   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command=
 *cmd);
> >   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
> >
> > -bool    vg_wait_ok(VuGpu *g);
> > +bool    vg_wait_update_ok(VuGpu *g);
> >
> >   bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> >
> >
>

