Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED557606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RaO8QKWZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=uEw0ZSuC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWVE-0005GL-EA; Tue, 29 Dec 2026 07:40:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWVC-0005FR-R6
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:40:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWVB-0008Cl-7S
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:40:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798548028;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
 b=RaO8QKWZT5u4JhgdC0kLu23M5pRQpnGJfO4fe54GkIIvXMvOSizr0HulCd19ZoVBZFig0L
 q5ur960lc8VFvXQeb3txd9R2UAAJAOKG2H5vpMAkntVih4sZfrsj7TuxKWKBOLDNlr7Ec9
 lBTc1LYJlKqHI8k80wFTIabTfvIcwSc=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-201-y0grao7CO6-pXsd8eOuVWQ-1; Tue, 29 Dec 2026 12:40:26 +0000
X-MC-Unique: y0grao7CO6-pXsd8eOuVWQ-1
X-Mimecast-MFC-AGG-ID: y0grao7CO6-pXsd8eOuVWQ_1798548026
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8eab13d75efso3626056b3a.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:40:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548025; cv=none;
 d=google.com; s=arc-20260327;
 b=BQu9tE8S60Qr1ywLuqXgA1+ToZuTcx7vP+SQiGS3t3EymbFztmD9wzQYiy/ORGtp9L
 XIdxDSr7vFQm7Fd/0vS0IICdIKsT311YQZJoKE34YBMoe2NlIbMAR2j45MhQBRiAYxJZ
 0r36hIy7wfgWvOcBAMu06YcUtkyIH2GjxPDRf9lYh29CnbYU1m/5bISfmI1ayTPWk7eW
 KjC9ysppNSTLxmJRN/dhy0L5Fy0PTB0NzUCTZ1xh3bDMWU7ksZ98AerUBxwA2BftN1Lo
 W4oO09unyaQsytZ4DMPALZeFRccCILyy+CCoPRs4UR2o7bM9Lqu21jWO4wxrIk2afWON
 cirQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
 fh=YcC9TMo6LXvRf92PrC6URXMRWOJ39Rju8QTNwZ3bwNg=;
 b=Z0eW5uZellzbGmP55SxLKvLMvNvMaaJei4Vgaqt44zxTqQyVzrYJ3P+nyHOx/u/Biq
 b89SAoJpURgpF+V9mtoFmj3Za36LQd8Q9btopQ7p7sZsyGOv8WQ+Cjv00yvIf/dhS7EO
 iCfTqvDchS2arGaSuK80rCKei9AVjUHkYCvUmm9SKjisH4DZ6yAKQIp+vvSp7plV/+LM
 SSJKTlSX9xXARWyA2/zD0s0RXcvkWpT76Udbm72YSBmFguOPXBSDCdxfnYxNMB+iHf9j
 p48Ec+XHYfkRRR2ZKD8VGwQy8UJMO5/PIrgpA3xkoFXxalzUzJKIJ1/v7aherTbi3+ef
 C+zQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798548025; x=1799152825; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
 b=uEw0ZSuCfZL8gh3OsjTUwE06q3zDuLt0xtdmhTfJGIqmAfuMTVID30dn1RpSvS8yah
 UjAEWwGjpbns3JwoOb/FMiecVRbrqRphqp3Ypa+NexJGBi0GXzC6uLsIyZp7R9dbWq2T
 qOSalKXRQNi+p1rVdGmmMawfDmqLu5J5GYHcx8xtrLMmtH/n4MLLIGEeW5fuz/uH+mzH
 oqTz3LusDdne2JzR9Zvo2wB+mr4a472YFurLmGlGhVDVlCj0acoVjC/l1sPr+xGwfM3Z
 FnN1nSVB6dLMoqxSLDIysnjXU/9CJSUdzGXXl2KDfc+IFJ7NYK5eVgI79sU8nMnCMfJB
 hUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548025; x=1799152825;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iZbrHPNQ9OmfEHjzOXoaUgb3F8/aoZNoJRr3uI2ieTg=;
 b=uO+HmA1evg25ap1W+dEFvqdgDncvu5+drI9bM6zt2rbawnmK3JLOkV9GSHWNv5qAWE
 Q8auoJf4dLgMo5Djb5tu2fQa3RexkpjM2YbEEn3TM5S+jHXhLQD62L2uHjmCGB9LqggT
 070J/dRYVdp3cBrl8hWkE+Qo9h75nT6TvqhQ4uLRHjnj6AnEFYKISbjlYRlEhjn2+Nrs
 GbR9CkaK2QP8ReUtq89kclzeycJZ+LQgU99kn578Oyqyk8Cq5Jd+1JeWDu4N0OZUJ9aA
 xj0uxmWY2bd563tmiHAGO8qVoBoiDIq8y/UvjJM7yBGcdWA7haJoZYk0Dunc607zlIqV
 Halg==
X-Gm-Message-State: AB4q+uHjSel/tpiYNoQ4HPhnELVr+mlCKgAAL9OXySMz2rjAAYY69XkH
 fReoV7/jTfJWsDpoWP/icxDrCQzXIUgQpiLksVqq9vBhEYQuBu6Fbu+zgfhYynD6+lbznzZ1sY8
 qqzuumynpj/8Req5MKyhDQxKORRS+b/r3bkHCo5PXv3oqG1rRRQBYFp9YeYLfaYsCyP+8ELXz6C
 QdoGnpLPd8cA6t4qPXpuTYTfPcRrXN3y4=
X-Gm-Gg: AZFdTZe4DKjLK1qJiRbGneyLLekNk+0/2fecjYlI07S3y7qiQCzu/xBoMVQCVHFpr5c
 LEPyvcp8Wyal8gFaxcB+FB16l+5iNrTER0hUNSpFE+JcNBlOMP3i/d2RwQVygDp9B/MXc+ASOzT
 1ZLY6R9D1VB/IIysTmuuDmOZylJ6edrOFoKGYjWRQUfQoNUGhr6cjEmQwztnOUBQPtK6e1QyKN6
 SdT5POeJzh99cmYDrTmz3V0eyCgGPUpH+UXbK8vgKSmmuskDxTTD2f89RVxhF07T6zQ+s6gBdfK
 gg8VIcAR0RSZ
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id
 98e67ed59e1d1-3bc210545c4mr11940057a91.38.1798548025424; 
 Tue, 29 Dec 2026 04:40:25 -0800 (PST)
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id
 98e67ed59e1d1-3bc210545c4mr11940033a91.38.1798548024897; Tue, 29 Dec 2026
 04:40:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
 <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:40:12 +0400
X-Gm-Features: Aa3M54pX3vizGxZs5VAF4rpvZSZMinwFwq4VqZ1PerDz5NzgmXRNZMrLgcXuF6A
Message-ID: <CAMxuvaygXJpR01u7PJgwHMTCvxgt+zZY8E_QxRzY6VKdTbYdpw@mail.gmail.com>
Subject: Re: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket
 lifetime
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 vhost-user@lists.linux.dev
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

hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
> > more than once, nor what happens to outstanding replies when the device
> > stops. QEMU sends a new socket on each device start, and a front-end
> > may also keep the socket across a restart, so the back-end has to
> > replace the socket and discard stale replies.
> >
> > Document both cases.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
> >   1 file changed, 18 insertions(+)
> >
> > diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-=
gpu.rst
> > index 6e65a1b78741..0c9aafb1b46e 100644
> > --- a/docs/interop/vhost-user-gpu.rst
> > +++ b/docs/interop/vhost-user-gpu.rst
> > @@ -187,6 +187,24 @@ New messages and communication changes are negotia=
ted thanks to the
> >   Communication
> >   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > +Socket lifetime
> > +---------------
> > +
> > +The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
> > +for example on each device start. The back-end must then stop using th=
e
> > +previous socket, including any reply it was waiting for.
> > +
> > +A new socket resets the protocol state: no protocol feature is
> > +enabled, and the scanouts, DMABUFs and cursor set on the previous
> > +socket are dropped. The back-end must negotiate the protocol features
> > +and set the scanouts again on the new socket before updating them.
>
> This requires dropping scanouts, DMA-BUFs and cursor state on socket
> replacement, then setting scanouts again before updating them.
>
> Neither implementation does this:
> - The frontend retains its display state across stop.
> - The backend replaces the socket and negotiates features without
>    replaying scanouts.
>
> I think it is simpler to limit the scope to the pure protocol and to
> leave the frontend and backend state manipulated with the protocol intact=
.

v9 drops scanout, dmabuf & cursor state requirement. The doc now only
says that protocol features must be renegotiated on the new socket.

>
> Regards,
> Akihiko Odaki
>
> > +
> > +When the device is stopped, the front-end may close its end of the
> > +socket or keep it for the next start. If it keeps it, replies to
> > +requests sent before the stop may still arrive after it. The back-end
> > +must consume and discard them, so they are not taken for the replies t=
o
> > +later requests.
> > +
> >   Message types
> >   -------------
> >
> >
>

