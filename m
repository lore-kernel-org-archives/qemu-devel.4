Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DE3606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Raz16z9M;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e5yBBniw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWWY-0005hk-5q; Tue, 29 Dec 2026 07:41:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWWV-0005gv-5k
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:41:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xiWWS-0001eG-AT
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:41:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798548107;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
 b=Raz16z9MNUoSBajdTQ2wRdZrtWCGLqFYFM0THQLi+aDgotfztfJNWb+zcHgRFOsgMnnidT
 nl8Epzrnm9NQIF3FRJzxtnfPjm1mpaRQJaKEiryN4lPwtkcueLUdcX7lrxqWYVWoyw0bxf
 KBcD/d3JlDUTyjgEw2i5RglfdfskAq8=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-339-p7CaUpD5NL-ybDhPKuAwvg-1; Tue, 29 Dec 2026 12:41:44 +0000
X-MC-Unique: p7CaUpD5NL-ybDhPKuAwvg-1
X-Mimecast-MFC-AGG-ID: p7CaUpD5NL-ybDhPKuAwvg_1798548104
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bbfd324fd9so4281775a91.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 04:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548104; cv=none;
 d=google.com; s=arc-20260327;
 b=pIEifKl60qkxrBr9qUnF8Y54P0lhqETgkhGNMOzXZih5OmTkvRkE/Ns2OukQfGbq+G
 2XmZgsSuqnZJMLqYAxoQ6WXEzz1ytrdIgSRYFra3B9kM1l43nfTOiReLigALG/9dbDLu
 PrvyswbaSbUfiWyFfixNu4bmyfvlLnzZJJJTWZ4Wob0+96NANeH5TkOFiPkdOx8MdQfl
 F50JuCjohgXmcsiBb2F/Dwpn2Uk2cSuhA+SnYtR9vUlaBl3TRQUg/Y/WZY9+Pu55CczN
 4hVjJxoXSuCkpHO4jPx+2FuPPWJgnjJ4KFYYXDNxzQQWViCnfKH88qfk0XjSs0Uork+v
 9C4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
 fh=YcC9TMo6LXvRf92PrC6URXMRWOJ39Rju8QTNwZ3bwNg=;
 b=UJa7mWWVVsXFSPTWzaqlV8CXMlXaSxcLsB+Zn4wzthTOLn1/M/kG3wC6Q7EQImmlCD
 kvHhn7guzcNfXFfzCN01E85fjg7iqn/sv4zBSbhUFSIfzrWIwj6TutaH/yE1c0TBzjxG
 j52Jv9fkZM8e7KKE/i/aZpXhPEu8dauE/HML6KWLTbyPtyFaNejmxd1brc/T/ar0ca5t
 weeae5MZlNL1YW6lXg9t1IuiMU41Sz63OO5qMYRkA4jDoatp/a7K8RbsQ+++IIS1mC5t
 qNVqpfMvXcThl6NRMmhe6qdoFVN2pXWhkXLn4WsXN8TpfeEkGF5ywQtpotiOOlg2qnFW
 FbXQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798548104; x=1799152904; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
 b=e5yBBniwfys6kNRkSX8DRiLN+sJNgMmHngN9+J7iCIT4ZIubYVc5l8ecmv6EnPt3n0
 Wcqmj+7w91ZvuUO4Nh86V1sekT7w277ncyuyYyOcO/oUH0njBXOisEPkEDAFh/pXg7IC
 Z3xvTbjyWlz+2PQvko7RChgiEBSpC3zrLTUb62wsA0ubHZzSF3YwzYxHA2AHiupjQAQG
 NTH+ojtwr3cY+0+qYzAFWX64cBnoKKkhQ/APOiDIhAcQfEmLbH0auKSbSyJ9ZTav4//a
 02J8oIrIgOIic+G7pT8yNb/i7q+dwCYHXnte2MeUv9BSrj7q0tv/nAyN6PCBbnLWi3+g
 cKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548104; x=1799152904;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
 b=skkPGSImRKj8BSmovlEvf2Hd+2IWzgaZRlXvNUdxtR3OfHFEZUgfl1DR+z81Dj33hm
 rosVtz5k2SfiMtwG/LnWxtn0Uusm6LtgcJOFbwVDn8PutrOCtgw8iI0yxi+EDWzL6rjs
 t8vjo14DuoR8I1s3JwlHHsX1B840t1vA+ZSdKbbBajG+u6KWU7NJie0U36qCjFnrnzG9
 uOa2jIPJVD6UdnY/kvPjOiK8HvkorHylPh0372Pj/Sq3PJZMF6oJVqfha3JlCJUbOAdU
 4y/AqCSz/ndpO8aKjljcgHVi4+phDs5c5L790sJEPfvdz7S1lwj5tMgq8s527uuYkezM
 OmiQ==
X-Gm-Message-State: AB4q+uFVrObALO4P4v7buyCiVh8C+SLFDs3P/x69HFNnaHkSzllWBK4d
 2uctKz/sGZgcT8qrbFxPj2qc1C2fQtgmrEbTPDqJrWsYvLI8HRDc5E06mCyuz5k/QeES3gTsJZb
 vq2vHV3SA5NyMbEFFawBTre34yPa7w4WF47KZloOs+VfzFs1v9zEyZx8+2SdCxAhvuZxuErjb0d
 ZiYjoALWOdK7i1YBXHYIyrZvT6Skg2X/A=
X-Gm-Gg: AZFdTZdcR4wCqeohgCiX1yBnnPwOPt4UNIzQtdh7WPg3HwJ7khzRHVnPPq5i8s0CPG8
 IO9ma7q/3udSLX1yZkTD7Jf1zHSW+RiF9b9Bze/++ky2D90UMr2Ivy4+nrOlNTIybKamcnzBWbb
 qtu2r+Kdu9jloD3M0jtQ1jIZti3nDot6JkHW/EemNXw11wvhgb0T1BieP4dI9+clHfxlx8Ie+We
 sM/xhd8Y+CLsxJG5xNtOiCvRlLQ6r/O6Dbs8v4kcduDjCp5TXdeer49R/lH3h4rbKzEDyLpEKLG
 Nmj0GzO+yVZU
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3bbbb7b6fe1mr19410053a91.61.1798548103563; 
 Tue, 29 Dec 2026 04:41:43 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3bbbb7b6fe1mr19410034a91.61.1798548103080; Tue, 29 Dec 2026
 04:41:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-12-a95201970bb0@redhat.com>
 <12a12bc4-7b5f-4d8d-b0a2-5d0019562de5@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <12a12bc4-7b5f-4d8d-b0a2-5d0019562de5@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:41:31 +0400
X-Gm-Features: Aa3M54qkIK3PaE79RsOP33R6ENQel1nf5H0p_aJrDLOgi_uQh1PP2KO8a4c7Pvg
Message-ID: <CAMxuvaz3twoMPqSdRsXZPX5Vy7tzPhFPeH5wQd_4FGJ0xLDBXQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/22] docs/interop/vhost-user-gpu: document replies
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
> > The protocol does not say that a request with a reply payload must
> > always get a reply. QEMU did not reply to GET_EDID with an invalid
> > scanout id, and the back-end, waiting for it, stalled its control
> > queue.
> >
> > Require a reply to every such request, in request order, and report
> > errors in the reply payload, using the virtio-gpu response header type
> > where there is one.
>
> vhost_user_gpu_chr_read() omits replies for undersized GET_EDID and
> DMABUF_UPDATE messages, though that may be worth treating as a bug.
>

good catch, added "hw/display/vhost-user-gpu: reply to undersized
requests" patch in v9

> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> Regards,
> Akihiko Odaki
>
> > ---
> >   docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
> >   1 file changed, 13 insertions(+)
> >
> > diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-=
gpu.rst
> > index 0c9aafb1b46e..ef8d1c004e1e 100644
> > --- a/docs/interop/vhost-user-gpu.rst
> > +++ b/docs/interop/vhost-user-gpu.rst
> > @@ -205,6 +205,19 @@ requests sent before the stop may still arrive aft=
er it. The back-end
> >   must consume and discard them, so they are not taken for the replies =
to
> >   later requests.
> >
> > +Replies
> > +-------
> > +
> > +The front-end must reply to every request that has a reply payload,
> > +even when the request is invalid, since the back-end may wait for it.
> > +The reply has the same request type, the reply flag set, and the reply
> > +payload documented for the request. Replies are sent in the order of
> > +the requests.
> > +
> > +Errors are reported in the reply payload when it allows it. For a
> > +virtio-gpu response structure, the ``type`` field of its header is set
> > +to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
> > +
> >   Message types
> >   -------------
> >
> >
>

