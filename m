Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CFF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fLMlVTWB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IqO6Xa/E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWTG-00045H-BL; Tue, 29 Dec 2026 07:38:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWT9-00044R-CF
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:38:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWT7-0003ZV-7u
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:38:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798547899;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ygbtERwqzgX8PxARZVZ3cN73xB8It0JRlQGEfGA8fnk=;
 b=fLMlVTWBp19DRq0PaOLF/wBhzuoeGEGcRv8UbeBscAuZ2UkPu1r888f1zBrhVn4lSZiUB1
 lC68rbSP+56HveERvqcJy1V3prE+sbmgQU2tqiyCd6aSUEo9MSn+uu8ZKFJqGlvsWbOVB0
 m7eLkwnV7rpCNjjUlrum3VojDfna9Tw=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-352-etbwHk9vNC6DiLWnri5Heg-1; Tue, 29 Dec 2026 12:38:17 +0000
X-MC-Unique: etbwHk9vNC6DiLWnri5Heg-1
X-Mimecast-MFC-AGG-ID: etbwHk9vNC6DiLWnri5Heg_1798547896
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso5072649a91.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:38:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798547896; cv=none;
 d=google.com; s=arc-20260327;
 b=eoZvLJi0Em/oAqN5+SmWCNu2Pj2p313MVRv/+F8aP6/iq16v9YH0bQntEUooUrcuN7
 1SVJUh9dPkvoh4JCfcAOw0oTDChTxdZQao1SRVO1HlEz0hNI5Lcdb9+2pe2L2uwCzUjf
 sQpNut306aKobSDijq2T+lH57hUaoD8R2lsJ0bMsMCprUEcftDskgfyq4mbavgbMfsB/
 gPQStJgAf7ltmSTpv7LCyNXbRfrejFNO40OGzYj/F020K1K2muVEO6ltW87hKvTO/maJ
 HuOpjBl9VKkF9QY9QJU/CAUkUnijWFrzePB+4ciYFuC8zWGEtxn6gV0KwHNcFtuuqB0i
 Ah+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ygbtERwqzgX8PxARZVZ3cN73xB8It0JRlQGEfGA8fnk=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=m09jo0DRqce0xpY/G0X/ON4WHIr9uwx64xXtRSSQVG7xA45EMNGJFWccg8OrgFxvxJ
 pNG662Bktcp6IvmZmbMOb/qMwAKAErM2mja+vM9Mj3Nuc6afKWIyZktvqeKsPVcGCTmi
 2nX+LwuMTEKliOPBJEbuhNxid/Iiw3WlyxazISSXisSf5B4RCdhW+89OVKLs0kT85m8p
 TrcXGCigmey717W6PEqvKUHgMs+d42B2UibMpxXtFxfTiRKbZ+Qe2nPXevVs/BAQEZ1G
 SLNpVqODG0Lpp3zhomBHnk8dKwkv9Qphf1o5gMgOvT0KI46MQJHikZ5o4XRb0Jsveatx
 QWpQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798547896; x=1799152696; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ygbtERwqzgX8PxARZVZ3cN73xB8It0JRlQGEfGA8fnk=;
 b=IqO6Xa/EIr942YqEOvNjuPxAL6UamAhci2WVkR+JpdS8NPNLlbSSDFAYt+oAZ54Kmk
 2v4sBPb89eZEQ0s6EmedDNxSa3UjK7aruPrXCKJizjSMfbL+y73i/AveJGUm7mVR7YAd
 VS2mx73q4tkDoi9X3ZfRAGrCjav4XOO6TccsVQYWWIumwH7XQM6zWWf9pNdzdCYxWwwj
 pcGN0PO8ORCPg4WyE1zk3v6LSOb+ge1r03w9uFXl6tu3u0+PcrDuNqt7TP6pfIvpa8vg
 CLLRQDONQDCxruV5jjXQ0Q/Npx55W3fMbqLV9ytvIEEX3nBdWmuSKNqw/83hfs7I1Pd9
 8Vtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547896; x=1799152696;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ygbtERwqzgX8PxARZVZ3cN73xB8It0JRlQGEfGA8fnk=;
 b=I1Zgca132zpCUF20LHSeX0VKbcY1uS9s9oKpg8CrtDYvq9CnRYBLCKGgfzEwLm905n
 1RhSzxV1UNp/q3nUOpcTZj0tvL5nxpS3W8WbbkPIgz1BnE1zdup62LesA4l5saI9lmIB
 rZ9E2I9ESGdNQURJbWnYTWBWSBLwHvtg496Z43+1Tb0RDjMECXnLfUs7KY54HqU2pzvY
 MeEBhKL/eIPtDpfOoytUFpE6C6JwTTA7khcPcLZbmqMku5gSH0MQirZ8nh2gXwl3a/Z8
 Lyu4bdbqc6SHwBQey5DK35+fFAB92rvx4/DxOCPZ3U15Qk6msTZnQsWSO0w5wvRHM3Tj
 ntig==
X-Gm-Message-State: AB4q+uGZXaVThMM1YEGqD3/YWldHHr7iXwVRzQUL7CJghD25UmbCbHhK
 MsU/PMAEqRhrH+iqvn97ThQ0nI1WhyIYoRXXEC5MIcy5xfNWXnSPcd0g7W2TY431tqDAdQ81kcw
 G393xUBuLcn1Fgi5ToDab9xpKeKOjfcsFGKeGSB/4DyGEULjtzLCLn036H9OeAdPQ93m1U/X3zn
 UXnJQ+T/TwYamHP2cLYi2lBt+upD2iAAA=
X-Gm-Gg: AZFdTZckXK0m92dhQt5RcLOK2DynCgOj9gzSrmR8yYsuSAv/O8CCJoksQhcPi1lGZL3
 h6OoSVC0hgYwQdhFyGquFR8D+ac/WjsgK/nwbThfUDg5Cjzg2hfDVRS2xJgZNwKoFTnrPUR3tP9
 UlK/c5sdfmr7O2ZzQS80i5li5E3UltGeBrYrBP5wzDKqXGLTtr/kmzeDL6TkDqn4Mvf8/rQZNde
 RkeTAbyIEUO+DcVwtVRO68sGPgpVWFxqIMxYyUdTUqInmrwO16REYirg+YGxLs69Y6cPduHhhg8
 lBmmGaOnoD2Y
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id
 98e67ed59e1d1-3bbbb7bffaamr17682400a91.34.1798547895732; 
 Tue, 29 Dec 2026 04:38:15 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id
 98e67ed59e1d1-3bbbb7bffaamr17682385a91.34.1798547895165; Tue, 29 Dec 2026
 04:38:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-4-a95201970bb0@redhat.com>
 <40207d9d-1425-408a-b724-8846d0c2ff98@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <40207d9d-1425-408a-b724-8846d0c2ff98@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:38:03 +0400
X-Gm-Features: Aa3M54qn-CqpCzaX3cpeR2TBinN2yQwrIuIh93rNQ_yxjOzHix-fFUexLl33Brc
Message-ID: <CAMxuvayYoHi+qXDFWWroLs9HHmQgmVD2jJYDa-Etv6vCc0iiog@mail.gmail.com>
Subject: Re: [PATCH v8 04/22] contrib/vhost-user-gpu: handle short reads and
 writes on the frontend socket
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

hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > The GPU socket is a stream socket, so read() and sendmsg() may transfer
> > less than requested. vg_sock_fd_read() and vg_sock_fd_write() only
> > warned about it and returned the partial count, which the callers do
> > not check, leaving the stream out of sync.
> >
> > A read returning 0 when the frontend closed its end was not reported as
> > an error either, so vg_recv_msg() went on to parse uninitialized data.
> >
> > Loop until the whole buffer is transferred, and report EOF as an error.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> However, I found a pre-existing issue while reviewing this, so let me
> note it below:
>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 55 ++++++++++++++++++++++++=
++-------
> >   1 file changed, 44 insertions(+), 11 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index 19d6e4eed48e..bdaa21721b42 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -93,17 +93,28 @@ vg_cmd_to_string(int cmd)
> >       }
> >   }
> >
> > -static int
> > +static ssize_t
> >   vg_sock_fd_read(int sock, void *buf, ssize_t buflen)
> >   {
> > -    int ret;
> > +    ssize_t ret, total =3D 0;
> >
> > -    do {
> > -        ret =3D read(sock, buf, buflen);
> > -    } while (ret < 0 && (errno =3D=3D EINTR || errno =3D=3D EAGAIN));
> > +    while (total < buflen) {
> > +        do {
> > +            ret =3D read(sock, (char *)buf + total, buflen - total);
> > +        } while (ret < 0 && (errno =3D=3D EINTR || errno =3D=3D EAGAIN=
));
>
> This is written as if the GPU socket were non-blocking (using a GLib
> source and handling EAGAIN), which makes sense in theory since the
> frontend could otherwise block the backend on the GPU socket while
> waiting for vhost virtqueue commands, causing a deadlock.
>
> In practice, however, vhost-user-gpu never sets the socket non-blocking,
> and QEMU passes a blocking one. Even if it were non-blocking, spinning
> on EAGAIN would waste CPU without resolving the deadlock.
>
> This patch interacts with that flaw: if the frontend passes a
> non-blocking socket with only partial data available, read() returns the
> initial chunk and the loop can end up polling on EAGAIN for the rest.
> That isn't a fault of this patch, though, which is why I kept my
> Reviewed-by above.

ok, I left this unchanged

>
> Regards,
> Akihiko Odaki
>
> >
> > -    g_warn_if_fail(ret =3D=3D buflen);
> > -    return ret;
> > +        if (ret < 0) {
> > +            g_debug("%s: read: %s", G_STRFUNC, g_strerror(errno));
> > +            return -1;
> > +        }
> > +        if (ret =3D=3D 0) {
> > +            g_debug("%s: frontend closed the connection", G_STRFUNC);
> > +            return -1;
> > +        }
> > +        total +=3D ret;
> > +    }
> > +
> > +    return total;
> >   }
> >
> >   static void
> > @@ -139,10 +150,10 @@ vg_wait_ok(VuGpu *g)
> >                                  source_wait_cb, g);
> >   }
> >
> > -static int
> > +static ssize_t
> >   vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
> >   {
> > -    ssize_t ret;
> > +    ssize_t ret, total;
> >       struct iovec iov =3D {
> >           .iov_base =3D (void *)buf,
> >           .iov_len =3D buflen,
> > @@ -173,8 +184,30 @@ vg_sock_fd_write(int sock, const void *buf, ssize_=
t buflen, int fd)
> >           ret =3D sendmsg(sock, &msg, MSG_NOSIGNAL);
> >       } while (ret =3D=3D -1 && (errno =3D=3D EINTR || errno =3D=3D EAG=
AIN));
> >
> > -    g_warn_if_fail(ret =3D=3D buflen);
> > -    return ret;
> > +    if (ret < 0) {
> > +        g_debug("%s: sendmsg: %s", G_STRFUNC, g_strerror(errno));
> > +        return -1;
> > +    }
> > +
> > +    /*
> > +     * The fd goes with the first byte, send the rest without ancillar=
y
> > +     * data.
> > +     */
> > +    total =3D ret;
> > +    while (total < buflen) {
> > +        do {
> > +            ret =3D send(sock, (char *)buf + total, buflen - total,
> > +                       MSG_NOSIGNAL);
> > +        } while (ret =3D=3D -1 && (errno =3D=3D EINTR || errno =3D=3D =
EAGAIN));
> > +
> > +        if (ret < 0) {
> > +            g_debug("%s: send: %s", G_STRFUNC, g_strerror(errno));
> > +            return -1;
> > +        }
> > +        total +=3D ret;
> > +    }
> > +
> > +    return total;
> >   }
> >
> >   void
> >
>

