Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1B2606A684
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hXQpaH63;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IestreQ1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWSl-00041e-8J; Tue, 29 Dec 2026 07:37:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWSj-00041R-OQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:37:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWSg-0001OA-C4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:37:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798547873;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cTsyfNNKLBurCLP6PasrYouw8fnElUT3NFB0BZ7RREo=;
 b=hXQpaH63sgKAiUr0SXcAzk+8O7NQHcdvVEtfyxszgnOuoOcZ8T9OWBVNyPMEOAIz+6/QOV
 k2bpxCpshuLJpTeBXrLxBcTc63c10JAsr95zNdI+tcTzg9Cx4l9nyvjwpcAAnDjaTcEplU
 fr00+3a9lWmDVf1+nROTXiwpVLDl4Nc=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-110-CxCnyQKqP8alyyp7TY-Y1g-1; Tue, 29 Dec 2026 12:37:50 +0000
X-MC-Unique: CxCnyQKqP8alyyp7TY-Y1g-1
X-Mimecast-MFC-AGG-ID: CxCnyQKqP8alyyp7TY-Y1g_1798547869
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bb93a6b92eso7812074a91.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:37:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798547869; cv=none;
 d=google.com; s=arc-20260327;
 b=bCVzCuBKFv+qO5x79xV0CMRT5Th0ewU0qAueLJtSLwO08tyqqABCprXdsy9X8zmN6b
 vwo6+0aFVwqe7xHBfZ7Qgyai6YHwfuS/4/iNV7PATzU7bhkjg52ZR2wx3OXXT3j34Hja
 EKd22TP8lCtWbvyRiTSY8gpwy+mwTvPfNWcn7pIJKQtNd9FtBnFt1X4NjZgaa1pTB+Va
 ZwibCfd+UqJ1fMa7xj5wjA4JnnJg7FTou1MSbhhOg4gJEJNVBVnLaIBb9oueNmxNzneD
 M4WR9POXqqsW6UAeCnP40yAmdJmAknTcael7YusENzBuUrARv2L+d34W1ep+HyNVOcDc
 yMGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cTsyfNNKLBurCLP6PasrYouw8fnElUT3NFB0BZ7RREo=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=V7WKgXooOTwusQWwcBw9qbMjYLTjT4MWvqnycEx3DSREhy+Sa5DS+gmkSfAUIva/lv
 7r1d0jNPiFUX+iJAunk6877mG7KPCihm2Ffx4a+qk/ZjtoQKBwBi6TgM3HL3UuvdKVkr
 5eRqTkJW8PNBNNULefI1pH4/Qtbih2ajAEb1CrL+GHP+izHH8M9kwH/mNrnGMMcQ3Ah8
 3upbv2x7g8+eJeDZLSDP1AZijWusq8rgfllzq3NEKC/E1yF2Wuq6kclRjs2Mi2TwDEdN
 ftt5tyI1uBG3RJ/YuHhaJ5fjJX7PvSHUK2fkxVeOeDKsuCVy+UOOivegxHt3L/B+TIHL
 H1Kg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798547869; x=1799152669; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cTsyfNNKLBurCLP6PasrYouw8fnElUT3NFB0BZ7RREo=;
 b=IestreQ1+DkQqPIcDrVXKJjzeId4YLGYIhU8+ETTcI+kGUjpQqSk7d3LKMogmi8LsY
 ZAAsaLMFTXmGLBBwuKJ67gKV5H3cwrrMaoeC4qIizxK7HLlw/ZQkcQOvBBSDuQFDLf2U
 FUr7HzKCewqRQSF5rzaA6jWc1SMziBY94vUm2mMeoTbQ4zS0D3orFZbWZ+F4B9uhlAEi
 l0HdnohEMaavFiVHiOdLa5aRSjfer8PU5TsANtwX6I6Dzoxhp9dO7XVqPj2SRBXs8Z23
 gpE5CMmpawCCr7jtXYyFOTEm58ON6AOsHSxiNXm/kTrzHctgJq2pcuR4COP73CWSTPjU
 3WPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547869; x=1799152669;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cTsyfNNKLBurCLP6PasrYouw8fnElUT3NFB0BZ7RREo=;
 b=FMFeo8YwW9YoD8wqzQhhs+8eonpnsTNbMI6YlwqvezLM1HppHPLgMPoHUSSllNOQTP
 HCjoUBT2SOWrU/Yd7keUtZ6j5+t3lDG9mqEPoW5UBLGbrL+JZ3txUKpAM2/QRpLJkJPM
 0A2JXCivVW9CjUsZAb2GSnxNI1hMKShzScQiu0ECJqY4pPAG2O+bAYNossiPpDnH3+y2
 tBXhHDfBuach3pAncT4mtBW0tla17DN16M02kqedhCJPpAar6r/nzjWu6EVY1lzG6RVd
 EhIQjyVVYdiS2emW7cv5vmME0M1X8+ptrX1jKC846AE01GeH/p9+d34mgchvUZ6Vss0c
 x9hw==
X-Gm-Message-State: AB4q+uERcnO3IjNdN3FktGvNU/5VEbwcOztWQnGJM1RwmhcIzcGOwTxq
 zuecxu2b0sLqUAY7Q61TEcYwB5GzmYAykv1O9Y0xeisQvpubVEkgl+tHgWxh49pD4SDJ3UrzmA6
 8gGbj/769uPC0QqI8J+7cnJKm2J4G+9/CQztf31aYoF4BVfP0dkO5Iv1nN4KI+ZnCvre4XBq6Pp
 bjJhVEtUUbDwGgcPlu8uuQw8ErunA6nrQ=
X-Gm-Gg: AZFdTZf2YWj7aJ3F24hFDKxm0uHGmhNf5q6jocRfd6lKqCofzBXZSMcociwmF3SmM1k
 UztIpF/aE9CUANq1zAig6UgrxLSenxjoCS335cz0TbNriGjfctb7l69aiJnDoeoAYDAMNL75POy
 5sfiy/eThhQWIS/XimBY5lc6vHpD8VrOvq2jVsesQdeHy6Pwy6kXWKElgkPWsh8BxJDttRr0s7Z
 q/3GPwyWO2gDoyaY2l9LNtMrXwUzRtovTSXnMe8ijSXGZUK1xLGn5BO2exx2TpOIPf2ltI+sQV+
 TAy8p88ANiD7
X-Received: by 2002:a17:90b:4a92:b0:3bb:e6df:b7c with SMTP id
 98e67ed59e1d1-3bbe6df0cefmr15609400a91.24.1798547869177; 
 Tue, 29 Dec 2026 04:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:4a92:b0:3bb:e6df:b7c with SMTP id
 98e67ed59e1d1-3bbe6df0cefmr15609387a91.24.1798547868613; Tue, 29 Dec 2026
 04:37:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-5-a95201970bb0@redhat.com>
 <1b9f6b9f-7ea0-40eb-ad35-a648d56f6a28@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <1b9f6b9f-7ea0-40eb-ad35-a648d56f6a28@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:37:36 +0400
X-Gm-Features: Aa3M54qUgrG8muG4cJmH4ULoOo0ylhGsBqH8uUaGJShIjuPeN5fIuX5Ns1AurcA
Message-ID: <CAMxuvaxhX56TTfOSrPrGrYinfx81G9eDvWM3DC+03ixQyoApSQ@mail.gmail.com>
Subject: Re: [PATCH v8 05/22] contrib/vhost-user-gpu: report frontend send
 failures to the guest
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
> > vg_send_msg() closes the GPU socket when a write fails, but returns
> > nothing, so commands that depend on the frontend complete with
> > VIRTIO_GPU_RESP_OK_NODATA even though nothing reached it.
> >
> > Worse, GET_DISPLAY_INFO, GET_EDID, RESOURCE_FLUSH and the protocol
> > feature negotiation then register a reply source on the closed socket.
> > The reply never comes, so wait_in stays set and the control queue is
> > blocked for good.
> >
> > Return whether the message was sent, complete the command with
> > VIRTIO_GPU_RESP_ERR_UNSPEC when it was not, and do not wait for a reply
> > in that case. Resource unref and scanout disable are done on the backen=
d
> > side regardless, so they still complete successfully.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> But I also found on a pre-existing issue for this patch too:
>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 69 ++++++++++++++++++++++++=
---------
> >   contrib/vhost-user-gpu/virgl.c          | 14 +++++--
> >   contrib/vhost-user-gpu/vugpu.h          |  4 +-
> >   3 files changed, 64 insertions(+), 23 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index bdaa21721b42..fa451c9d532a 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -142,12 +142,18 @@ source_wait_cb(gint fd, GIOCondition condition, g=
pointer user_data)
> >       return G_SOURCE_REMOVE;
> >   }
> >
> > -void
> > +bool
> >   vg_wait_ok(VuGpu *g)
> >   {
> >       assert(g->wait_in =3D=3D 0);
> > +
> > +    if (g->sock_fd < 0) {
> > +        return false;
> > +    }
> > +
> >       g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  source_wait_cb, g);
> > +    return true;
> >   }
> >
> >   static ssize_t
> > @@ -210,13 +216,16 @@ vg_sock_fd_write(int sock, const void *buf, ssize=
_t buflen, int fd)
> >       return total;
> >   }
> >
> > -void
> > +bool
> >   vg_send_msg(VuGpu *vg, const VhostUserGpuMsg *msg, int fd)
> >   {
> >       if (vg_sock_fd_write(vg->sock_fd, msg,
> >                            VHOST_USER_GPU_HDR_SIZE + msg->size, fd) < 0=
) {
> >           vg_sock_fd_close(vg);
> > +        return false;
> >       }
> > +
> > +    return true;
> >   }
> >
> >   bool
> > @@ -330,7 +339,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_c=
trl_command *cmd)
> >
> >       assert(vg->wait_in =3D=3D 0);
> >
> > -    vg_send_msg(vg, &msg, -1);
> > +    if (!vg_send_msg(vg, &msg, -1)) {
> > +        cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        return;
> > +    }
> >       vg->pending_cmd =3D cmd;
> >       vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  get_display_info_cb, vg);
> > @@ -379,7 +391,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_comm=
and *cmd)
> >
> >       assert(vg->wait_in =3D=3D 0);
> >
> > -    vg_send_msg(vg, &msg, -1);
> > +    if (!vg_send_msg(vg, &msg, -1)) {
> > +        cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        return;
> > +    }
> >       vg->pending_cmd =3D cmd;
> >       vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  get_edid_cb, vg);
> > @@ -736,12 +751,6 @@ vg_set_scanout(VuGpu *g,
> >
> >       scanout =3D &g->scanout[ss.scanout_id];
> >
> > -    scanout->resource_id =3D ss.resource_id;
> > -    scanout->x =3D ss.r.x;
> > -    scanout->y =3D ss.r.y;
> > -    scanout->width =3D ss.r.width;
> > -    scanout->height =3D ss.r.height;
> > -
> >       struct vugbm_buffer *buffer =3D &res->buffer;
> >
> >       if (vugbm_buffer_can_get_dmabuf_fd(buffer)) {
> > @@ -762,7 +771,11 @@ vg_set_scanout(VuGpu *g,
> >           };
> >
> >           if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
> > -            vg_send_msg(g, &msg, fd);
> > +            if (!vg_send_msg(g, &msg, fd)) {
> > +                close(fd);
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +                return;
> > +            }
> >               close(fd);
> >           }
>
> The added error path corectly propagates the error, but the error of
> vugbm_buffer_get_dmabuf_fd() is not propagated.

good catch, fixed in v9

>
> Regards,
> Akihiko Odaki
>
> >       } else {
> > @@ -771,12 +784,21 @@ vg_set_scanout(VuGpu *g,
> >               .size =3D sizeof(VhostUserGpuScanout),
> >               .payload.scanout =3D (VhostUserGpuScanout) {
> >                   .scanout_id =3D ss.scanout_id,
> > -                .width =3D scanout->width,
> > -                .height =3D scanout->height
> > +                .width =3D ss.r.width,
> > +                .height =3D ss.r.height
> >               }
> >           };
> > -        vg_send_msg(g, &msg, -1);
> > +        if (!vg_send_msg(g, &msg, -1)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            return;
> > +        }
> >       }
> > +
> > +    scanout->resource_id =3D ss.resource_id;
> > +    scanout->x =3D ss.r.x;
> > +    scanout->y =3D ss.r.y;
> > +    scanout->width =3D ss.r.width;
> > +    scanout->height =3D ss.r.height;
> >   }
> >
> >   static void
> > @@ -847,8 +869,12 @@ vg_resource_flush(VuGpu *g,
> >                       .height =3D height,
> >                   }
> >               };
> > -            vg_send_msg(g, &vmsg, -1);
> > -            vg_wait_ok(g);
> > +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> > +                pixman_region_fini(&region);
> > +                pixman_region_fini(&finalregion);
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +                break;
> > +            }
> >           } else {
> >               size_t bpp =3D
> >                   PIXMAN_FORMAT_BPP(pixman_image_get_format(res->image)=
) / 8;
> > @@ -885,11 +911,16 @@ vg_resource_flush(VuGpu *g,
> >                                      0, 0, 0, 0,
> >                                      width, height);
> >               pixman_image_unref(img);
> > -            vg_send_msg(g, msg, -1);
> > +            if (!vg_send_msg(g, msg, -1)) {
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            }
> >               g_free(msg);
> >           }
> >           pixman_region_fini(&region);
> >           pixman_region_fini(&finalregion);
> > +        if (cmd->error) {
> > +            break;
> > +        }
> >       }
> >       pixman_region_fini(&flush_region);
> >   }
> > @@ -1159,7 +1190,9 @@ set_gpu_protocol_features(VuGpu *g)
> >           .request =3D VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
> >       };
> >
> > -    vg_send_msg(g, &msg, -1);
> > +    if (!vg_send_msg(g, &msg, -1)) {
> > +        return;
> > +    }
> >       assert(g->wait_in =3D=3D 0);
> >       g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  protocol_features_cb, g);
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 3242bf13586d..919a43cb72f7 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -120,6 +120,7 @@ virgl_cmd_resource_unref(VuGpu *g,
> >                   .size =3D sizeof(VhostUserGpuDMABUFScanout),
> >                   .payload.dmabuf_scanout.scanout_id =3D i,
> >               };
> > +            /* ignore potential error */
> >               vg_send_msg(g, &msg, -1);
> >               g->scanout[i].resource_id =3D 0;
> >           }
> > @@ -439,7 +440,11 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               msg.size =3D sizeof(VhostUserGpuDMABUFScanout);
> >           }
> >
> > -        vg_send_msg(g, &msg, fd);
> > +        if (!vg_send_msg(g, &msg, fd)) {
> > +            close(fd);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            return;
> > +        }
> >           close(fd);
> >       } else {
> >           VhostUserGpuMsg msg =3D {
> > @@ -448,6 +453,7 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> >           };
> >           g_debug("disable scanout");
> > +        /* ignore potential error */
> >           vg_send_msg(g, &msg, -1);
> >       }
> >       g->scanout[ss.scanout_id].resource_id =3D ss.resource_id;
> > @@ -480,8 +486,10 @@ virgl_cmd_resource_flush(VuGpu *g,
> >               .payload.update.width =3D rf.r.width,
> >               .payload.update.height =3D rf.r.height
> >           };
> > -        vg_send_msg(g, &msg, -1);
> > -        vg_wait_ok(g);
> > +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            return;
> > +        }
> >       }
> >   }
> >
> > diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vu=
gpu.h
> > index 1c2b0ed4fbe8..bfca1e0484ca 100644
> > --- a/contrib/vhost-user-gpu/vugpu.h
> > +++ b/contrib/vhost-user-gpu/vugpu.h
> > @@ -205,9 +205,9 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iov=
ec *iov, uint32_t count);
> >   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command=
 *cmd);
> >   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
> >
> > -void    vg_wait_ok(VuGpu *g);
> > +bool    vg_wait_ok(VuGpu *g);
> >
> > -void    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> > +bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> >
> >   bool    vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_si=
ze,
> >                       gpointer payload);
> >
>

