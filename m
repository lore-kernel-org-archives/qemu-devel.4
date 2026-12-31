Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15836606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XST7rEVh;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VfGys/gE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjDJO-0006AH-Lm; Thu, 31 Dec 2026 05:23:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eperezma@redhat.com>)
 id 1xjDJN-0006A5-0V
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 05:23:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eperezma@redhat.com>)
 id 1xjDJJ-000586-0J
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 05:23:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798712583;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V0y2aGGdGQFtYRZfoTu4obJgeYnAX6vw7ONGzrDeg0I=;
 b=XST7rEVhTEdh2BHhyy7vAWemB05UTdZS2yTW9pIPytB/URWcGBUFWyC8mTIm5OoA84xoQ3
 Tw2bU0XpuidtmP84aoIvhX2GRCDMXDKxe5Gw69s0U3+0Jtm9BKFjnD1Qz0SjBOM9BviLHc
 ZY/a8HUO5z80HaLC62HCja8PyrnX9zw=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-50-Yz7o_NQIMNyOMKgfxrPnHQ-1; Thu, 31 Dec 2026 10:21:44 +0000
X-MC-Unique: Yz7o_NQIMNyOMKgfxrPnHQ-1
X-Mimecast-MFC-AGG-ID: Yz7o_NQIMNyOMKgfxrPnHQ_1798712504
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b8e513e3ffso119114457b3.3
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 02:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798712504; cv=none;
 d=google.com; s=arc-20260327;
 b=leqEHcc2RkYX+Q/IhobDx5uVvN+d9N5QCn1kHOu24pFLF7hOAPQWK5KJBAN99GJ2zX
 CNL7GjXLzu4SPej1GBP0nmnnG4It/IGd7WUdsu5olaZKIOVL+g69kHweZwU1yr1gJYPB
 xGf1w0wLbcs0ADa7oGG6RCZRPNMFONmTdzVqf5nu+3+vFoCzKs4r/PP54kOWxSzLD/DL
 zGdjLehydY6fKEu3I6GdYib/z6Y30yGVjaItcb+eVBiW+KfzhIvfqH9trhV7304RO3E1
 3SC7q4l4P8y5873SuuH0dzuVfMXQo2P5mXtayF56030Gu8AFUaIwcWyvNp5HXgiExrFp
 9utQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=V0y2aGGdGQFtYRZfoTu4obJgeYnAX6vw7ONGzrDeg0I=;
 fh=6ZSoRR2VQfHpK7MerHJJAdenQ6hzMz8ILFxxLUQm6bM=;
 b=mkQAqDAulXFwPtcAubSjP7YDIyaIezGl5Gnn2r4seb2+1amBYJoU80rYEdnC9/wDKO
 S6JolIhbOpBOOP3FAMuVa3FIVryhkXWMwycKWGFEnCCTHLjSBvb5C6aW8Ubh+f2dFmOG
 GUVB3gtALSVKz5rqF5K18QX4ffzUnJQZqTjyCAH3TBnINuGGbgpbHE1ftPxJuDBdRorh
 e+UsSl2ZDHDx/LdgiXGB495kEYE/rgDQGRqYPfgoQ0LFAQFXoOKl0SM1E2Btx1Vm6DyG
 0zlmd/gLvChm/vlkJN8EFbra9XrRUZ++V7T1sev8X4WLKGC3hyMha9Ur55GThnwBSltP
 8vwg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798712504; x=1799317304; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V0y2aGGdGQFtYRZfoTu4obJgeYnAX6vw7ONGzrDeg0I=;
 b=VfGys/gEJ7BBR0AjiF963IjRiZ5y+S01+2tj6MNx3LRqM5/aDuC/VN2ZXqqWpZt5RW
 Fk5wQYPqGmM+/iYxE+vwdnLDE6I6rwzwyNLRwJaHT+RguTfhBIHvgJK1hd+hfJumT/CQ
 satMOsa+hMO8jDEJ5Ewx77z2qCIjivIVlY/dkmpCoV2INjpjhoP5GHDQLYj4o/xQhjXm
 q6LWXvJFscIEvm80GVufKPZAVdwoQax/xmY1z//1JEgWwkfqo8uwQm99XW5v+/1hE5ES
 nrwNCIsbYPEa96uxDmLP7ucx+uhjRa+++0L/RBInJWOKWpoOisoNOuE4Pr4gKXI8Dyia
 V/Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798712504; x=1799317304;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V0y2aGGdGQFtYRZfoTu4obJgeYnAX6vw7ONGzrDeg0I=;
 b=zxq2SXk5uVLAZ7KcG2YxMhhI7awmyLXiSq8SnYi6yz4NjEJZXR1UPYBT9egFZ2i1hT
 oKZ5MzuCY7hpBi4Hzv18alIURBJbVsn5p7fFlZC0qYuhbrGuBMyxbDQ2N2g0lYEeIA7d
 mpfKl+l6wCW34P2w3/6VWxGZ22bcOH474n7UEK5NfMBf35bejOc0E1dj12s+0Rfhc4Tq
 9hA6TvDuyU3CUZt7P4QPoM1yDpuo8FKiWPIO5vfTDcdEOeFJDBkwBg6oTXA0Qpld4qQf
 NwntZ39my1UP1mGygfytnSsExT2LM7/XLS+881mXjNSS5QoPJetckXXgj5apEQIg9yVF
 QFVg==
X-Forwarded-Encrypted: i=1;
 AL+hErFIo3R9nnvsGedlDdvu32TsutRdC0v6vCluq4xG1MMAuSwgTQPmllJk3puktcEw0FXSlDQglpeIcTD8@nongnu.org
X-Gm-Message-State: AB4q+uHPMUd1qr6esmoWKKDMCVt3CK5UUyw4zEasqrOnsz8KzSgn5kwZ
 yUDaXeioQDySI6Lc83UNnQbhNOaR7etYRMfyN3GV5sFAcTDIkba2hU4SZ0rLmLWJGwHYoFdG4EC
 sQaEMH5pOrZeYWyA2LfiDLbMmRq7WP0dzTq/9gjBUOMEx+WQB2BbVO7ba7hq2eC/IKk/7FQgjMx
 74xhdYMoNujIQnI7BYo07ERqD30bBb1ws=
X-Gm-Gg: AZFdTZc7xp7mwgV6Clg8P7Iq0wennhhzCSdpa4MYlcWQ/dv54D2Kd6q41HOPDON7QCv
 C6aDylESCNQTHWFLKnCNu3kJTzJcgcfPjjn3jqnkd1535LkuAV0vbp66uU4qMJ5D4AnfJQ9V0IM
 3iEKR70txGg3cA1o5L0Nmdp/825ElK+oMaEHIs8z3r2JhSBq442+zH5kVeU9HejgoBjdwiRvosU
 8LZ3QTfXnsTp3XSekxq4Ty2SV2TYOH9YDdu1MDlaHwQlvb8dUNHeZa3BsfoJizBka+E/w==
X-Received: by 2002:a05:690e:1486:b0:682:33b3:73ab with SMTP id
 956f58d0204a3-68233b39dd3mr5254346d50.29.1798712503692; 
 Thu, 31 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:a05:690e:1486:b0:682:33b3:73ab with SMTP id
 956f58d0204a3-68233b39dd3mr5254333d50.29.1798712502934; Thu, 31 Dec 2026
 02:21:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017192232.1545578-1-kdutta@redhat.com>
 <20261017192232.1545578-3-kdutta@redhat.com>
 <20261028092722-mutt-send-email-mst@kernel.org>
 <CALseRdcyeoY9NkB4Fny57N0RPojGGQtY6cVrQfurkTEQqV28eA@mail.gmail.com>
In-Reply-To: <CALseRdcyeoY9NkB4Fny57N0RPojGGQtY6cVrQfurkTEQqV28eA@mail.gmail.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Thu, 31 Dec 2026 11:21:04 +0100
X-Gm-Features: Aa3M54rzXMS8Zn5Ly57l2e3SM1iKyF2jveGLzQ1K-hYf2Ysbh6C7RQSnI0Y2nl8
Message-ID: <CAJaqyWdavB-Te1iSLeMeOx_kvSr_P5LDcu9uuKPNipUYr2W0+g@mail.gmail.com>
Subject: Re: [PATCH v11 2/3] [PATCH 2/3] virtio-net: Add VIRTIO_NET_F_NOTF_COAL
 support
To: Koushik Dutta <kdutta@redhat.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Jason Wang <jasowang@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Stefano Garzarella <sgarzare@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@mailo.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eperezma@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:11=E2=80=AFPM Koushik Dutta <kdutta@redhat.com> w=
rote:
>
> On Wed, Oct 28, 2026 at 7:05=E2=80=AFPM Michael S. Tsirkin <mst@redhat.co=
m> wrote:
> >
> > On Sun, Oct 18, 2026 at 12:52:31AM +0530, Koushik Dutta wrote:
> > > Implement notification coalescing to reduce interrupt overhead.
> > > Guests configure time-based (microseconds) or count-based (packets)
> > > coalescing via ethtool -C. Coalescing state is migrated via VMState
> > > for live migration support.
> > >
> > >   Note: Coalescing is disabled when tx=3Dtimer is configured, as time=
r
> > >   mode already provides packet batching.
> > >
> > >   Performance impact: 20% reduction in CPU overhead, 30% fewer interr=
upts
> > >   under moderate coalescing settings.
> > >
> > > Signed-off-by: Koushik Dutta <kdutta@redhat.com>
> > > ---
> > >  hw/net/virtio-net.c            | 199 +++++++++++++++++++++++++++++++=
+-
> > >  include/hw/virtio/virtio-net.h |  10 ++
> > >  net/passt.c                    |   1 +
> > >  net/tap.c                      |   1 +
> > >  net/vhost-user.c               |   1 +
> > >  net/vhost-vdpa.c               |   1 +
> > >  6 files changed, 209 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/hw/net/virtio-net.c b/hw/net/virtio-net.c
> > > index 5ca011f890..610cc2b580 100644
> > > --- a/hw/net/virtio-net.c
> > > +++ b/hw/net/virtio-net.c
> > > @@ -158,6 +158,16 @@ static void flush_or_purge_queued_packets(NetCli=
entState *nc)
> > >   * - we could suppress RX interrupt if we were so inclined.
> > >   */
> > >
> > > +static void virtio_net_rx_notify(void *opaque)
> > > +{
> > > +    VirtIONetQueue *q =3D opaque;
> > > +    VirtIONet *n =3D q->n;
> > > +    VirtIODevice *vdev =3D VIRTIO_DEVICE(n);
> > > +
> > > +    q->rx_coal.pkt_cnt =3D 0;
> > > +    virtio_notify(vdev, q->rx_vq);
> > > +}
> > > +
> > >  static void virtio_net_get_config(VirtIODevice *vdev, uint8_t *confi=
g)
> > >  {
> > >      VirtIONet *n =3D VIRTIO_NET(vdev);
> > > @@ -1003,6 +1013,90 @@ static void virtio_net_set_features(VirtIODevi=
ce *vdev,
> > >      }
> > >  }
> > >
> > > +static void virtio_net_tx_notification_timer(void *opaque)
> > > +{
> > > +    VirtIONetQueue *q =3D opaque;
> > > +    VirtIONet *n =3D q->n;
> > > +    VirtIODevice *vdev =3D VIRTIO_DEVICE(n);
> > > +
> > > +    q->tx_coal.pkt_cnt =3D 0;
> > > +    virtio_notify(vdev, q->tx_vq);
> > > +}
> > > +
> > > +static bool virtio_net_tx_should_notify(VirtIONetQueue *q)
> > > +{
> > > +    if (!q->tx_coal.timer) {
> > > +        return true;
> > > +    }
> > > +
> > > +    q->tx_coal.pkt_cnt++;
> > > +
> > > +    if (q->tx_coal.packets > 0 && q->tx_coal.pkt_cnt >=3D q->tx_coal=
.packets) {
> > > +        q->tx_coal.pkt_cnt =3D 0;
> > > +        timer_del(q->tx_coal.timer);
> > > +        return true;
> > > +    }
> > > +
> > > +    if (!timer_pending(q->tx_coal.timer)) {
> > > +        timer_mod(q->tx_coal.timer,
> > > +                  qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +
> > > +                  q->tx_coal.usecs * 1000);
> > > +    }
> > > +
> > > +    return false;
> > > +}
> > > +
> > > +static int virtio_net_handle_coal(VirtIONet *n, uint8_t cmd,
> > > +                                  struct iovec *iov, unsigned int io=
v_cnt)
> > > +{
> > > +    struct virtio_net_ctrl_coal coal;
> > > +    VirtIONetQueue *q;
> > > +    size_t s;
> > > +    int i;
> > > +
> > > +    if (n->tx_timer_activate) {
> > > +        return VIRTIO_NET_ERR;
> > > +    }
> > > +
> > > +    s =3D iov_to_buf(iov, iov_cnt, 0, &coal, sizeof(coal));
> > > +    if (s !=3D sizeof(coal)) {
> > > +        return VIRTIO_NET_ERR;
> > > +    }
> > > +
> > > +    if (cmd =3D=3D VIRTIO_NET_CTRL_NOTF_COAL_RX_SET) {
> > > +        for (i =3D 0; i < n->max_queue_pairs; i++) {
> > > +            q =3D &n->vqs[i];
> > > +            q->rx_coal.usecs =3D le32_to_cpu(coal.max_usecs);
> > > +            q->rx_coal.packets =3D le32_to_cpu(coal.max_packets);
> > > +            q->rx_coal.pkt_cnt =3D 0;
> > > +            if (q->rx_coal.usecs > 0) {
> > > +                g_clear_pointer(&q->rx_coal.timer, timer_free);
> > > +                q->rx_coal.timer =3D timer_new_ns(QEMU_CLOCK_VIRTUAL=
,
> > > +                                                virtio_net_rx_notify=
,
> > > +                                                q);
> > > +            } else {
> > > +                g_clear_pointer(&q->rx_coal.timer, timer_free);
> > > +            }
> > > +        }
> > > +    } else if (cmd =3D=3D VIRTIO_NET_CTRL_NOTF_COAL_TX_SET) {
> > > +        for (i =3D 0; i < n->max_queue_pairs; i++) {
> > > +            q =3D &n->vqs[i];
> > > +            q->tx_coal.usecs =3D le32_to_cpu(coal.max_usecs);
> > > +            q->tx_coal.packets =3D le32_to_cpu(coal.max_packets);
> > > +            q->tx_coal.pkt_cnt =3D 0;
> > > +            if (q->tx_coal.usecs > 0) {
> > > +                g_clear_pointer(&q->tx_coal.timer, timer_free);
> > > +                q->tx_coal.timer =3D timer_new_ns(QEMU_CLOCK_VIRTUAL=
,
> > > +                                                virtio_net_tx_notifi=
cation_timer,
> > > +                                                q);
> > > +            } else {
> > > +                g_clear_pointer(&q->tx_coal.timer, timer_free);
> > > +            }
> > > +        }
> > > +    }
> > > +    return VIRTIO_NET_OK;
> > > +}
> > > +
> > >  static int virtio_net_handle_rx_mode(VirtIONet *n, uint8_t cmd,
> > >                                       struct iovec *iov, unsigned int=
 iov_cnt)
> > >  {
> > > @@ -1582,6 +1676,8 @@ size_t virtio_net_handle_ctrl_iov(VirtIODevice =
*vdev,
> > >          status =3D virtio_net_handle_mq(n, ctrl.cmd, iov, out_num);
> > >      } else if (ctrl.class =3D=3D VIRTIO_NET_CTRL_GUEST_OFFLOADS) {
> > >          status =3D virtio_net_handle_offloads(n, ctrl.cmd, iov, out_=
num);
> > > +    } else if (ctrl.class =3D=3D VIRTIO_NET_CTRL_NOTF_COAL) {
> > > +        status =3D virtio_net_handle_coal(n, ctrl.cmd, iov, out_num)=
;
> > >      }
> > >
> > >      s =3D iov_from_buf(in_sg, in_num, 0, &status, sizeof(status));
> > > @@ -2056,7 +2152,23 @@ static ssize_t virtio_net_receive_rcu(NetClien=
tState *nc, const uint8_t *buf,
> > >      }
> > >
> > >      virtqueue_flush(q->rx_vq, i);
> > > -    virtio_notify(vdev, q->rx_vq);
> > > +
> > > +    /* rx coalescing */
> > > +    q->rx_coal.pkt_cnt +=3D i;
> > > +    if (q->rx_coal.usecs =3D=3D 0 || q->rx_coal.pkt_cnt >=3D q->rx_c=
oal.packets) {
> > > +        if (q->rx_coal.timer) {
> > > +            timer_del(q->rx_coal.timer);
> > > +        }
> > > +        virtio_net_rx_notify(q);
> > > +    } else {
> > > +        if (q->rx_coal.timer) {
> > > +            if (!timer_pending(q->rx_coal.timer)) {
> > > +                timer_mod(q->rx_coal.timer,
> > > +                          qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +
> > > +                          q->rx_coal.usecs * 1000); /* Converted to =
ns */
> > > +            }
> > > +        }
> > > +    }
> > >
> > >      return size;
> > >
> > > @@ -2739,7 +2851,9 @@ static void virtio_net_tx_complete(NetClientSta=
te *nc, ssize_t len)
> > >      int ret;
> > >
> > >      virtqueue_push(q->tx_vq, q->async_tx.elem, 0);
> > > -    virtio_notify(vdev, q->tx_vq);
> > > +    if (virtio_net_tx_should_notify(q)) {
> > > +        virtio_notify(vdev, q->tx_vq);
> > > +    }
> > >
> > >      g_free(q->async_tx.elem);
> > >      q->async_tx.elem =3D NULL;
> > > @@ -2851,7 +2965,10 @@ static int32_t virtio_net_flush_tx(VirtIONetQu=
eue *q)
> > >
> > >  drop:
> > >          virtqueue_push(q->tx_vq, elem, 0);
> > > -        virtio_notify(vdev, q->tx_vq);
> > > +        if (virtio_net_tx_should_notify(q)) {
> > > +            virtio_notify(vdev, q->tx_vq);
> > > +        }
> > > +
> > >          g_free(elem);
> > >
> > >          if (++num_packets >=3D n->tx_burst) {
> > > @@ -3054,6 +3171,12 @@ static void virtio_net_add_queue(VirtIONet *n,=
 int index)
> > >                              &DEVICE(vdev)->mem_reentrancy_guard);
> > >
> > >      n->vqs[index].tx_waiting =3D 0;
> > > +    n->vqs[index].rx_coal.pkt_cnt =3D 0;
> > > +    n->vqs[index].tx_coal.pkt_cnt =3D 0;
> > > +    n->vqs[index].rx_coal.usecs =3D 0;
> > > +    n->vqs[index].tx_coal.usecs =3D 0;
> > > +    n->vqs[index].rx_coal.packets =3D 0;
> > > +    n->vqs[index].tx_coal.packets =3D 0;
> > >      n->vqs[index].n =3D n;
> > >  }
> > >
> > > @@ -3066,6 +3189,10 @@ static void virtio_net_del_queue(VirtIONet *n,=
 int index)
> > >      qemu_purge_queued_packets(nc);
> > >
> > >      virtio_del_queue(vdev, index * 2);
> > > +
> > > +    g_clear_pointer(&q->rx_coal.timer, timer_free);
> > > +    g_clear_pointer(&q->tx_coal.timer, timer_free);
> > > +
> > >      if (q->tx_timer) {
> > >          timer_free(q->tx_timer);
> > >          q->tx_timer =3D NULL;
> > > @@ -3156,6 +3283,13 @@ static void virtio_net_get_features(VirtIODevi=
ce *vdev, uint64_t *features,
> > >      virtio_features_or(features, features, n->host_features_ex);
> > >
> > >      virtio_add_feature_ex(features, VIRTIO_NET_F_MAC);
> > > +    if (n->tx_timer_activate) {
> > > +        virtio_clear_feature_ex(features, VIRTIO_NET_F_NOTF_COAL);
> > > +    } else {
> > > +        if (!virtio_has_feature(*features, VIRTIO_NET_F_NOTF_COAL)) =
{
> > > +            *features &=3D ~(1ULL << VIRTIO_NET_F_NOTF_COAL);
> > > +        }
> > > +    }
> > >
> > >      if (n->peers_wait_incoming) {
> > >          /*
> > > @@ -3336,6 +3470,21 @@ static int virtio_net_post_load_device(void *o=
paque, int version_id)
> > >          return -EINVAL;
> > >      }
> > >
> > > +    for (i =3D 0; i < n->max_queue_pairs; i++) {
> > > +        VirtIONetQueue *q =3D &n->vqs[i];
> > > +        if (q->rx_coal.usecs > 0 && !q->rx_coal.timer) {
> > > +            q->rx_coal.timer =3D timer_new_ns(QEMU_CLOCK_VIRTUAL,
> > > +                                            virtio_net_rx_notify,
> > > +                                            q);
> > > +        }
> > > +
> > > +        if (q->tx_coal.usecs > 0 && !q->tx_coal.timer) {
> > > +            q->tx_coal.timer =3D timer_new_ns(QEMU_CLOCK_VIRTUAL,
> > > +                                            virtio_net_tx_notificati=
on_timer,
> > > +                                            q);
> > > +        }
> > > +    }
> > > +
> > >      return 0;
> > >  }
> > >
> > > @@ -3355,13 +3504,49 @@ static int virtio_net_post_load_virtio(VirtIO=
Device *vdev)
> > >      return 0;
> > >  }
> > >
> > > +static const VMStateDescription vmstate_virtio_net_coal =3D {
> > > +    .name =3D "virtio-net-coal",
> > > +    .version_id =3D 1,
> > > +    .minimum_version_id =3D 1,
> > > +    .fields =3D (const VMStateField[]) {
> > > +        VMSTATE_UINT32(usecs, VirtIONetCoal),
> > > +        VMSTATE_UINT32(packets, VirtIONetCoal),
> > > +        VMSTATE_UINT32(pkt_cnt, VirtIONetCoal),
> > > +        VMSTATE_END_OF_LIST()
> > > +    },
> > > +};
> > > +
> > > +static bool virtio_net_queue_notf_coal_needed(void *opaque)
> > > +{
> > > +    VirtIONetQueue *q =3D opaque;
> > > +    return q->rx_coal.usecs > 0 || q->tx_coal.usecs > 0;
> > > +}
> > > +
> > > +static const VMStateDescription vmstate_virtio_net_queue_notf_coal =
=3D {
> > > +    .name =3D "virtio-net-queue-tx_waiting/notf-coal",
> > > +    .version_id =3D 1,
> > > +    .minimum_version_id =3D 1,
> > > +    .needed =3D virtio_net_queue_notf_coal_needed,
> > > +    .fields =3D (const VMStateField[]) {
> > > +        VMSTATE_STRUCT(rx_coal, VirtIONetQueue, 0,
> > > +                       vmstate_virtio_net_coal, VirtIONetCoal),
> > > +        VMSTATE_STRUCT(tx_coal, VirtIONetQueue, 0,
> > > +                       vmstate_virtio_net_coal, VirtIONetCoal),
> > > +        VMSTATE_END_OF_LIST()
> > > +    },
> > > +};
> > > +
> > >  /* tx_waiting field of a VirtIONetQueue */
> > >  static const VMStateDescription vmstate_virtio_net_queue_tx_waiting =
=3D {
> > >      .name =3D "virtio-net-queue-tx_waiting",
> > >      .fields =3D (const VMStateField[]) {
> > >          VMSTATE_UINT32(tx_waiting, VirtIONetQueue),
> > >          VMSTATE_END_OF_LIST()
> > > -   },
> > > +    },
> > > +    .subsections =3D (const VMStateDescription * const []) {
> > > +        &vmstate_virtio_net_queue_notf_coal,
> > > +        NULL
> > > +    }
> > >  };
> > >
> > >  static bool max_queue_pairs_gt_1(void *opaque, int version_id)
> > > @@ -4117,6 +4302,10 @@ static void virtio_net_device_realize(DeviceSt=
ate *dev, Error **errp)
> > >
> > >      if (n->net_conf.tx && strcmp(n->net_conf.tx, "timer") =3D=3D 0) =
{
> > >          n->tx_timer_activate =3D true;
> > > +        if (n->host_features & (1ULL << VIRTIO_NET_F_NOTF_COAL)) {
> > > +            warn_report("virtio-net: 'vq_notf_coal' is incompatible =
with 'tx=3Dtimer',"
> > > +                        "disabling notification coalescing");
> > > +        }
> > >      }
> > >
> > >      n->net_conf.tx_queue_size =3D MIN(virtio_net_max_tx_queue_size(n=
),
> > > @@ -4413,6 +4602,8 @@ static const Property virtio_net_properties[] =
=3D {
> > >                        VIRTIO_NET_F_GUEST_USO6, true),
> > >      DEFINE_PROP_BIT64("host_uso", VirtIONet, host_features,
> > >                        VIRTIO_NET_F_HOST_USO, true),
> > > +    DEFINE_PROP_BIT64("vq_notf_coal", VirtIONet, host_features,
> > > +                      VIRTIO_NET_F_NOTF_COAL, false),
> > >      DEFINE_PROP_ON_OFF_AUTO_BIT64("hash-ipv4", VirtIONet,
> > >                                    rss_data.specified_hash_types,
> > >                                    VIRTIO_NET_HASH_REPORT_IPv4 - 1,
> > > diff --git a/include/hw/virtio/virtio-net.h b/include/hw/virtio/virti=
o-net.h
> > > index 2e7bc29967..c7bb61b3e5 100644
> > > --- a/include/hw/virtio/virtio-net.h
> > > +++ b/include/hw/virtio/virtio-net.h
> > > @@ -155,6 +155,14 @@ typedef struct VirtioNetRssData {
> > >      uint16_t default_queue;
> > >  } VirtioNetRssData;
> > >
> > > +/* Interrupt notification coalescing parameters */
> > > +typedef struct VirtIONetCoal {
> > > +    uint32_t usecs;    /* Timeout in microseconds */
> > > +    uint32_t packets;  /* Packet count threshold */
> > > +    uint32_t pkt_cnt;  /* Current packet count since last notificati=
on */
> > > +    QEMUTimer *timer;  /* Coalescing timer */
> > > +} VirtIONetCoal;
> > > +
> > >  typedef struct VirtIONetQueue {
> > >      VirtQueue *rx_vq;
> > >      VirtQueue *tx_vq;
> > > @@ -165,6 +173,8 @@ typedef struct VirtIONetQueue {
> > >          VirtQueueElement *elem;
> > >      } async_tx;
> > >      struct VirtIONet *n;
> > > +    VirtIONetCoal rx_coal;
> > > +    VirtIONetCoal tx_coal;
> > >  } VirtIONetQueue;
> > >
> > >  struct VirtIONet {
> > > diff --git a/net/passt.c b/net/passt.c
> > > index e65198960e..5ce25d0463 100644
> > > --- a/net/passt.c
> > > +++ b/net/passt.c
> > > @@ -52,6 +52,7 @@ static const int user_feature_bits[] =3D {
> > >      VIRTIO_NET_F_GUEST_USO4,
> > >      VIRTIO_NET_F_GUEST_USO6,
> > >      VIRTIO_NET_F_HOST_USO,
> > > +    VIRTIO_NET_F_NOTF_COAL,
> > >
> > >      /* This bit implies RARP isn't sent by QEMU out of band */
> > >      VIRTIO_NET_F_GUEST_ANNOUNCE,
> > > diff --git a/net/tap.c b/net/tap.c
> > > index d71e3dd117..59286e141d 100644
> > > --- a/net/tap.c
> > > +++ b/net/tap.c
> > > @@ -69,6 +69,7 @@ static const int kernel_feature_bits[] =3D {
> > >      VIRTIO_F_NOTIFICATION_DATA,
> > >      VIRTIO_NET_F_RSC_EXT,
> > >      VIRTIO_NET_F_HASH_REPORT,
> > > +    VIRTIO_NET_F_NOTF_COAL,
> > >      VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO,
> > >      VIRTIO_NET_F_HOST_UDP_TUNNEL_GSO,
> > >      VHOST_INVALID_FEATURE_BIT
> > > diff --git a/net/vhost-user.c b/net/vhost-user.c
> > > index b849de92da..4674ebb5b5 100644
> > > --- a/net/vhost-user.c
> > > +++ b/net/vhost-user.c
> > > @@ -54,6 +54,7 @@ static const int user_feature_bits[] =3D {
> > >      VIRTIO_NET_F_GUEST_USO4,
> > >      VIRTIO_NET_F_GUEST_USO6,
> > >      VIRTIO_NET_F_HOST_USO,
> > > +    VIRTIO_NET_F_NOTF_COAL,
> > >
> > >      /* This bit implies RARP isn't sent by QEMU out of band */
> > >      VIRTIO_NET_F_GUEST_ANNOUNCE,
> > > diff --git a/net/vhost-vdpa.c b/net/vhost-vdpa.c
> > > index 1052361a4a..ebd77135da 100644
> > > --- a/net/vhost-vdpa.c
> > > +++ b/net/vhost-vdpa.c
> > > @@ -71,6 +71,7 @@ static const int vdpa_feature_bits[] =3D {
> > >      VIRTIO_NET_F_CTRL_RX,
> > >      VIRTIO_NET_F_CTRL_RX_EXTRA,
> > >      VIRTIO_NET_F_CTRL_VLAN,
> > > +    VIRTIO_NET_F_NOTF_COAL,
> > >      VIRTIO_NET_F_CTRL_VQ,
> > >      VIRTIO_NET_F_GSO,
> > >      VIRTIO_NET_F_GUEST_CSUM,
> >
> > which of these backends actually implement the feature?
> > We do not pass-through all bits not because we
> > like code duplication but because we never know
> > what configuration will be required from backend.
> >
> >
> > > --
> > > 2.53.0
> >
>
> We ran a local test showing the consequence of removing the feature
> bit from the vhost-user array: the guest will see the feature bit from
> vhost-user devices even if they don=E2=80=99t support it, causing a visib=
le
> error when the guest tries to use it.
> @Michael Tsirkin  How do you want to proceed
>

Hi Koushik,

After talking with MST, the issue can be solved as follows. QEMU
already drops some features if the backend does not support them, like
in [1]. Let's add a new NetClientInfo callback as has_vnet_hdr that
checks if the backend supports coalescing:
* Return false for vhost-kernel and vhost-user because they lack a
mechanism to configure backend dataplane coalescing.
* Check the backend features for vhost-vdpa.
* Return true for the emulated device.

And Offer the feature to the guest conditionally based on that.

What do you think?

[1] https://gitlab.com/qemu-project/qemu/-/blob/master/hw/net/virtio-net.c?=
ref_type=3Dheads#L3163


